import 'dart:async';
import 'dart:convert';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'logging_service.dart';

/// Terminal mode for Claude CLI
enum TerminalMode { native, docker, wsl }

/// Configuration for starting a terminal session
class TerminalConfig {
  final TerminalMode mode;
  final String? executable;
  final List<String>? arguments;
  final String? workingDirectory;
  final Map<String, String>? environment;
  final int cols;
  final int rows;

  const TerminalConfig({
    required this.mode,
    this.executable,
    this.arguments,
    this.workingDirectory,
    this.environment,
    this.cols = 120,
    this.rows = 24,
  });

  Map<String, dynamic> toJson() => {
        'mode': mode.name,
        if (executable != null) 'executable': executable,
        if (arguments != null) 'arguments': arguments,
        if (workingDirectory != null) 'workingDirectory': workingDirectory,
        if (environment != null) 'environment': environment,
        'cols': cols,
        'rows': rows,
      };

  /// Preset: Docker Sandbox mode
  factory TerminalConfig.dockerSandbox({
    String? workingDirectory,
    List<String>? extraArgs,
  }) {
    return TerminalConfig(
      mode: TerminalMode.docker,
      workingDirectory: workingDirectory,
      arguments: extraArgs,
    );
  }

  /// Preset: WSL mode (run Claude in WSL)
  factory TerminalConfig.wsl({
    String? workingDirectory,
    List<String>? extraArgs,
  }) {
    return TerminalConfig(
      mode: TerminalMode.wsl,
      workingDirectory: workingDirectory,
      arguments: extraArgs,
    );
  }

  /// Preset: Native mode (run Claude directly)
  factory TerminalConfig.native({
    String? executable,
    String? workingDirectory,
    List<String>? extraArgs,
  }) {
    return TerminalConfig(
      mode: TerminalMode.native,
      executable: executable,
      workingDirectory: workingDirectory,
      arguments: extraArgs,
    );
  }
}

/// Terminal session info from the server
class TerminalSession {
  final String id;
  final int pid;
  final TerminalMode mode;
  final DateTime startedAt;
  final TerminalConfig config;

  TerminalSession({
    required this.id,
    required this.pid,
    required this.mode,
    required this.startedAt,
    required this.config,
  });

  factory TerminalSession.fromJson(Map<String, dynamic> json) {
    final configJson = json['config'] as Map<String, dynamic>;
    return TerminalSession(
      id: json['id'] as String,
      pid: json['pid'] as int,
      mode: TerminalMode.values.firstWhere(
        (m) => m.name == json['mode'],
        orElse: () => TerminalMode.native,
      ),
      startedAt: DateTime.parse(json['startedAt'] as String),
      config: TerminalConfig(
        mode: TerminalMode.values.firstWhere(
          (m) => m.name == configJson['mode'],
          orElse: () => TerminalMode.native,
        ),
        executable: configJson['executable'] as String?,
        arguments: (configJson['arguments'] as List<dynamic>?)?.cast<String>(),
        workingDirectory: configJson['workingDirectory'] as String?,
        cols: configJson['cols'] as int? ?? 120,
        rows: configJson['rows'] as int? ?? 24,
      ),
    );
  }
}

/// Terminal event types
enum TerminalEventType { output, started, exit, error }

/// Base class for terminal events
abstract class TerminalEvent {
  final TerminalEventType type;
  final String? sessionId;
  final DateTime timestamp;

  TerminalEvent({
    required this.type,
    this.sessionId,
    required this.timestamp,
  });
}

/// Terminal output event
class TerminalOutputEvent extends TerminalEvent {
  final String data;

  TerminalOutputEvent({
    required String sessionId,
    required this.data,
    required DateTime timestamp,
  }) : super(
          type: TerminalEventType.output,
          sessionId: sessionId,
          timestamp: timestamp,
        );
}

/// Terminal started event
class TerminalStartedEvent extends TerminalEvent {
  final TerminalSession session;

  TerminalStartedEvent({
    required this.session,
    required DateTime timestamp,
  }) : super(
          type: TerminalEventType.started,
          sessionId: session.id,
          timestamp: timestamp,
        );
}

/// Terminal exit event
class TerminalExitEvent extends TerminalEvent {
  final int exitCode;

  TerminalExitEvent({
    required String sessionId,
    required this.exitCode,
    required DateTime timestamp,
  }) : super(
          type: TerminalEventType.exit,
          sessionId: sessionId,
          timestamp: timestamp,
        );
}

/// Terminal error event
class TerminalErrorEvent extends TerminalEvent {
  final String error;
  final String? code;

  TerminalErrorEvent({
    String? sessionId,
    required this.error,
    this.code,
    required DateTime timestamp,
  }) : super(
          type: TerminalEventType.error,
          sessionId: sessionId,
          timestamp: timestamp,
        );
}

/// Connection state for the WebSocket
enum TerminalConnectionState { disconnected, connecting, connected, error }

/// Service for streaming terminal I/O via WebSocket to MCP server
class TerminalStreamService {
  final String baseUrl;
  final ScopedLogger _log = Log.scope('TerminalStream');

  WebSocketChannel? _channel;
  StreamSubscription? _subscription;

  final _eventController = StreamController<TerminalEvent>.broadcast();
  final _connectionController =
      StreamController<TerminalConnectionState>.broadcast();

  TerminalConnectionState _connectionState = TerminalConnectionState.disconnected;
  String? _currentSessionId;
  TerminalSession? _currentSession;

  /// Stream of terminal events (output, started, exit, error)
  Stream<TerminalEvent> get events => _eventController.stream;

  /// Stream of connection state changes
  Stream<TerminalConnectionState> get connectionState =>
      _connectionController.stream;

  /// Current connection state
  TerminalConnectionState get currentConnectionState => _connectionState;

  /// Current session ID (if connected and started)
  String? get currentSessionId => _currentSessionId;

  /// Current session info
  TerminalSession? get currentSession => _currentSession;

  /// Whether the service is connected to the server
  bool get isConnected => _connectionState == TerminalConnectionState.connected;

  TerminalStreamService({
    this.baseUrl = 'ws://localhost:3333',
  });

  /// Connect to the terminal WebSocket server
  Future<void> connect() async {
    if (_connectionState == TerminalConnectionState.connected ||
        _connectionState == TerminalConnectionState.connecting) {
      _log.debug('Already connected or connecting');
      return;
    }

    _setConnectionState(TerminalConnectionState.connecting);
    _log.info('Connecting to terminal server', context: {'url': baseUrl});

    try {
      final wsUrl = '$baseUrl/ws/terminal';
      _channel = WebSocketChannel.connect(Uri.parse(wsUrl));

      // Wait for connection
      await _channel!.ready;

      _log.info('Connected to terminal server');
      _setConnectionState(TerminalConnectionState.connected);

      // Listen for messages
      _subscription = _channel!.stream.listen(
        _handleMessage,
        onError: _handleError,
        onDone: _handleDone,
      );
    } catch (e, stackTrace) {
      _log.error('Failed to connect', error: e, stackTrace: stackTrace);
      _setConnectionState(TerminalConnectionState.error);
      _eventController.add(TerminalErrorEvent(
        error: 'Connection failed: $e',
        code: 'CONNECTION_FAILED',
        timestamp: DateTime.now(),
      ));
      rethrow;
    }
  }

  /// Disconnect from the terminal server
  Future<void> disconnect() async {
    _log.info('Disconnecting from terminal server');

    await _subscription?.cancel();
    _subscription = null;

    await _channel?.sink.close();
    _channel = null;

    _currentSessionId = null;
    _currentSession = null;
    _setConnectionState(TerminalConnectionState.disconnected);
  }

  /// Start a new terminal session
  Future<void> startSession(TerminalConfig config) async {
    if (!isConnected) {
      throw TerminalServiceException('Not connected to server');
    }

    _log.info('Starting terminal session', context: {'mode': config.mode.name});

    _sendMessage({
      'type': 'start',
      'config': config.toJson(),
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  /// Send input to the current terminal session
  void write(String data) {
    if (!isConnected || _currentSessionId == null) {
      _log.warn('Cannot write: not connected or no session');
      return;
    }

    _sendMessage({
      'type': 'input',
      'sessionId': _currentSessionId,
      'data': data,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  /// Resize the current terminal session
  void resize(int cols, int rows) {
    if (!isConnected || _currentSessionId == null) {
      _log.warn('Cannot resize: not connected or no session');
      return;
    }

    _log.debug('Resizing terminal', context: {'cols': cols, 'rows': rows});

    _sendMessage({
      'type': 'resize',
      'sessionId': _currentSessionId,
      'cols': cols,
      'rows': rows,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  /// Kill the current terminal session
  void kill() {
    if (!isConnected || _currentSessionId == null) {
      _log.warn('Cannot kill: not connected or no session');
      return;
    }

    _log.info('Killing terminal session', context: {'sessionId': _currentSessionId});

    _sendMessage({
      'type': 'kill',
      'sessionId': _currentSessionId,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  /// Send a message to the server
  void _sendMessage(Map<String, dynamic> message) {
    if (_channel == null) return;
    _channel!.sink.add(jsonEncode(message));
  }

  /// Handle incoming WebSocket message
  void _handleMessage(dynamic data) {
    try {
      final message = jsonDecode(data.toString()) as Map<String, dynamic>;
      final type = message['type'] as String;
      final timestamp = DateTime.parse(
        message['timestamp'] as String? ?? DateTime.now().toIso8601String(),
      );

      switch (type) {
        case 'output':
          _eventController.add(TerminalOutputEvent(
            sessionId: message['sessionId'] as String,
            data: message['data'] as String,
            timestamp: timestamp,
          ));
          break;

        case 'started':
          final session = TerminalSession.fromJson(
            message['session'] as Map<String, dynamic>,
          );
          _currentSessionId = session.id;
          _currentSession = session;
          _log.info('Session started', context: {
            'sessionId': session.id,
            'pid': session.pid,
          });
          _eventController.add(TerminalStartedEvent(
            session: session,
            timestamp: timestamp,
          ));
          break;

        case 'exit':
          final exitCode = message['exitCode'] as int;
          final sessionId = message['sessionId'] as String;
          _log.info('Session exited', context: {
            'sessionId': sessionId,
            'exitCode': exitCode,
          });
          _eventController.add(TerminalExitEvent(
            sessionId: sessionId,
            exitCode: exitCode,
            timestamp: timestamp,
          ));
          if (_currentSessionId == sessionId) {
            _currentSessionId = null;
            _currentSession = null;
          }
          break;

        case 'error':
          _log.error('Server error', context: {
            'error': message['error'],
            'code': message['code'],
          });
          _eventController.add(TerminalErrorEvent(
            sessionId: message['sessionId'] as String?,
            error: message['error'] as String,
            code: message['code'] as String?,
            timestamp: timestamp,
          ));
          break;

        default:
          _log.warn('Unknown message type', context: {'type': type});
      }
    } catch (e, stackTrace) {
      _log.error('Failed to parse message', error: e, stackTrace: stackTrace);
    }
  }

  /// Handle WebSocket error
  void _handleError(dynamic error) {
    _log.error('WebSocket error', error: error);
    _setConnectionState(TerminalConnectionState.error);
    _eventController.add(TerminalErrorEvent(
      error: 'WebSocket error: $error',
      code: 'WEBSOCKET_ERROR',
      timestamp: DateTime.now(),
    ));
  }

  /// Handle WebSocket close
  void _handleDone() {
    _log.info('WebSocket connection closed');
    _currentSessionId = null;
    _currentSession = null;
    _setConnectionState(TerminalConnectionState.disconnected);
  }

  /// Set connection state and notify listeners
  void _setConnectionState(TerminalConnectionState state) {
    _connectionState = state;
    _connectionController.add(state);
  }

  /// Dispose the service
  void dispose() {
    _log.debug('Disposing terminal stream service');
    disconnect();
    _eventController.close();
    _connectionController.close();
  }
}

/// Exception for terminal service errors
class TerminalServiceException implements Exception {
  final String message;

  TerminalServiceException(this.message);

  @override
  String toString() => 'TerminalServiceException: $message';
}
