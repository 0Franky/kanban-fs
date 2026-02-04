import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
// import 'package:flutter_pty/flutter_pty.dart';
import 'package:xterm/xterm.dart';
import '../models/terminal_config.dart';
import 'logging_service.dart';

/// Service for managing a single terminal session with PTY support.
/// Each terminal session is independent and can run Claude interactively.
class TerminalService {
  final ScopedLogger _log = Log.scope('Terminal');

  /// Terminal emulator instance (xterm)
  late final Terminal terminal;

  /// PTY process handle
  // Pty? _pty;

  /// Current session configuration
  TerminalConfig? _config;

  /// Current session state
  TerminalSessionState? _state;

  /// Stream controller for state changes
  final _stateController = StreamController<TerminalSessionState>.broadcast();

  /// Stream controller for output data
  final _outputController = StreamController<String>.broadcast();

  /// Subscription for PTY output
  StreamSubscription<List<int>>? _outputSubscription;

  /// Process exit completer
  Completer<int>? _exitCompleter;

  /// Whether Docker is available on this system
  static bool? _dockerAvailable;

  TerminalService() {
    terminal = Terminal(maxLines: 10000);
  }

  /// Current terminal state
  TerminalSessionState? get state => _state;

  /// Stream of state changes
  Stream<TerminalSessionState> get stateStream => _stateController.stream;

  /// Stream of output data
  Stream<String> get outputStream => _outputController.stream;

  /// Whether a process is currently running
  bool get isRunning => _state?.status == TerminalStatus.running;

  /// Check if Docker is available
  static Future<bool> isDockerAvailable() async {
    if (_dockerAvailable != null) return _dockerAvailable!;

    try {
      final result = await Process.run('docker', ['--version']);
      _dockerAvailable = result.exitCode == 0;
    } catch (e) {
      _dockerAvailable = false;
    }
    return _dockerAvailable!;
  }

  /// Buffer for detecting Claude ready state
  final StringBuffer _outputBuffer = StringBuffer();

  /// Wait for Claude to be ready to receive input
  /// Detects Claude startup by looking for common startup messages
  Future<void> _waitForClaudeReady({Duration timeout = const Duration(seconds: 15)}) async {
    _log.debug('Waiting for Claude to be ready...');
    _outputBuffer.clear();

    final completer = Completer<void>();
    StreamSubscription<String>? subscription;
    Timer? timeoutTimer;

    // Strip ANSI codes for pattern matching
    String stripAnsi(String text) {
      return text.replaceAll(RegExp(r'\x1B\[[0-9;]*[a-zA-Z]'), '');
    }

    // Patterns that indicate Claude has finished startup (case insensitive)
    // Claude shows: version, welcome message, MCP info, then waits for input
    final readyPatterns = [
      'welcome',           // "Welcome back" message
      'mcp server',        // MCP servers detected
      'type /help',        // Help hint
      'claude code',       // Version info
    ];

    void checkReady(String chunk) {
      _outputBuffer.write(chunk);
      final output = stripAnsi(_outputBuffer.toString()).toLowerCase();

      // Check if any ready pattern matches
      for (final pattern in readyPatterns) {
        if (output.contains(pattern)) {
          _log.debug('Claude ready pattern detected: $pattern');
          if (!completer.isCompleted) {
            completer.complete();
          }
          return;
        }
      }
    }

    subscription = outputStream.listen(checkReady);

    // Set timeout (reduced to 15 seconds)
    timeoutTimer = Timer(timeout, () {
      _log.warning('Timeout waiting for Claude ready, proceeding anyway');
      if (!completer.isCompleted) {
        completer.complete();
      }
    });

    try {
      await completer.future;
    } finally {
      await subscription.cancel();
      timeoutTimer.cancel();
      _outputBuffer.clear();
    }

    // Additional delay to ensure Claude is truly ready to receive input
    await Future.delayed(const Duration(seconds: 2));
    _log.debug('Claude ready, sending prompt');
  }

  // /// Start a terminal session
  // Future<void> start(TerminalConfig config) async {
  //   // if (_pty != null) {
  //   //   throw StateError('Terminal already running. Call stop() first.');
  //   // }

  //   _config = config;
  //   _log.info('Starting terminal session', context: {
  //     'sessionId': config.sessionId,
  //     'sessionType': config.sessionType.name,
  //     'mode': config.mode.name,
  //     'useDocker': config.useDocker,
  //   });

  //   // Initialize state
  //   _updateState(TerminalSessionState(
  //     config: config,
  //     status: TerminalStatus.starting,
  //     startedAt: DateTime.now().toIso8601String(),
  //   ));

  //   try {
  //     // Determine executable and arguments
  //     final (executable, args) = await _buildCommand(config);

  //     _log.debug('Spawning PTY process', context: {
  //       'executable': executable,
  //       'argsCount': args.length,
  //       'workingDirectory': config.workingDirectory,
  //     });

  //     // Build environment
  //     final environment = <String, String>{
  //       'TERM': 'xterm-256color',
  //       'COLORTERM': 'truecolor',
  //       ...config.environment,
  //     };

  //     // Start PTY
  //     // _pty = Pty.start(
  //     //   executable,
  //     //   arguments: args,
  //     //   environment: environment,
  //     //   workingDirectory: config.workingDirectory,
  //     // );

  //     // Setup exit completer
  //     _exitCompleter = Completer<int>();

  //     // Handle PTY output -> Terminal display
  //     // _outputSubscription = _pty!.output.listen(
  //     //   (data) {
  //     //     final text = utf8.decode(data, allowMalformed: true);
  //     //     terminal.write(text);
  //     //     _outputController.add(text);
  //     //   },
  //     //   onDone: () {
  //     //     _handleProcessExit(0);
  //     //   },
  //     //   onError: (error) {
  //     //     _log.error('PTY output error', error: error);
  //     //     _handleProcessExit(-1, error: error.toString());
  //     //   },
  //     // );

  //     // // Handle Terminal input -> PTY stdin
  //     // terminal.onOutput = (data) {
  //     //   _pty?.write(utf8.encode(data));
  //     // };

  //     // // Handle Terminal resize -> PTY resize
  //     // terminal.onResize = (width, height, pixelWidth, pixelHeight) {
  //     //   _pty?.resize(width, height);
  //     // };

  //     // // Initial resize
  //     // _pty!.resize(config.columns, config.rows);

  //     // Update state to running
  //     _updateState(_state!.copyWith(status: TerminalStatus.running));

  //     // Send initial prompt if provided
  //     if (config.initialPrompt != null && config.initialPrompt!.isNotEmpty) {
  //       // Wait for Claude to be ready before sending input
  //       await _waitForClaudeReady();
  //       await sendInput('${config.initialPrompt!}\n');
  //     }

  //     _log.info('Terminal session started', context: {
  //       'sessionId': config.sessionId,
  //     });
  //   } catch (e, stackTrace) {
  //     _log.error('Failed to start terminal', error: e, stackTrace: stackTrace);
  //     _updateState(_state!.copyWith(
  //       status: TerminalStatus.failed,
  //       errorMessage: e.toString(),
  //       completedAt: DateTime.now().toIso8601String(),
  //     ));
  //     rethrow;
  //   }
  // }

  /// Build command and arguments based on config
  Future<(String, List<String>)> _buildCommand(TerminalConfig config) async {
    if (config.useDocker) {
      return _buildDockerCommand(config);
    } else {
      return _buildNativeCommand(config);
    }
  }

  /// Build native Claude command
  /// If initialPrompt is provided, uses --print mode for reliable execution
  Future<(String, List<String>)> _buildNativeCommand(TerminalConfig config) async {
    final claudeArgs = <String>[];

    // Add YOLO mode if specified
    if (config.mode == ExecutionMode.yoloNative ||
        config.mode == ExecutionMode.yoloSandbox) {
      claudeArgs.add('--dangerously-skip-permissions');
    }

    // Add MCP config if available
    if (config.mcpConfigPath != null) {
      claudeArgs.addAll(['--mcp-config', config.mcpConfigPath!]);
    }

    // On Windows, claude is a .cmd file that needs to be run through cmd.exe
    if (Platform.isWindows) {
      final cmdArgs = ['/c', 'claude', ...claudeArgs];
      return ('cmd.exe', cmdArgs);
    }

    return ('claude', claudeArgs);
  }

  /// Build Docker command for sandboxed execution
  Future<(String, List<String>)> _buildDockerCommand(TerminalConfig config) async {
    final args = <String>[
      'run',
      '-it',
      '--rm',
    ];

    // Add volume mounts
    for (final mount in config.volumeMounts) {
      final mountStr = mount.readOnly
          ? '${mount.hostPath}:${mount.containerPath}:ro'
          : '${mount.hostPath}:${mount.containerPath}';
      args.addAll(['-v', mountStr]);
    }

    // Default: mount working directory
    if (config.volumeMounts.isEmpty) {
      args.addAll(['-v', '${config.workingDirectory}:/workspace']);
      args.addAll(['-w', '/workspace']);
    }

    // Network mode
    switch (config.networkMode) {
      case NetworkMode.none:
        args.add('--network=none');
        break;
      case NetworkMode.host:
        args.add('--network=host');
        break;
      case NetworkMode.bridge:
        // Default, no flag needed
        break;
    }

    // Environment variables
    for (final entry in config.environment.entries) {
      args.addAll(['-e', '${entry.key}=${entry.value}']);
    }

    // Docker image
    final image = config.dockerImage ?? 'anthropic/claude-code:latest';
    args.add(image);

    // Claude arguments inside container
    if (config.mode == ExecutionMode.yoloSandbox) {
      args.add('--dangerously-skip-permissions');
    }

    if (config.mcpConfigPath != null) {
      // MCP config needs to be mounted and referenced
      args.addAll(['--mcp-config', '/mcp-config.json']);
    }

    return ('docker', args);
  }

  // /// Send input to the terminal
  // Future<void> sendInput(String input) async {
  //   if (_pty == null) {
  //     throw StateError('Terminal not running');
  //   }
  //   _pty!.write(utf8.encode(input));
  //   _log.debug('Sent input', context: {'length': input.length});
  // }

  // /// Send Ctrl+C (SIGINT) to interrupt
  // Future<void> interrupt() async {
  //   if (_pty == null) return;
  //   _pty!.write(Uint8List.fromList([0x03])); // Ctrl+C
  //   _log.info('Sent interrupt signal (Ctrl+C)');
  // }

  // /// Send Ctrl+D (EOF)
  // Future<void> sendEof() async {
  //   if (_pty == null) return;
  //   _pty!.write(Uint8List.fromList([0x04])); // Ctrl+D
  //   _log.info('Sent EOF signal (Ctrl+D)');
  // }

  // /// Resize the terminal
  // void resize(int columns, int rows) {
  //   _pty?.resize(columns, rows);
  //   terminal.resize(columns, rows);
  // }

  // /// Stop the terminal gracefully (SIGTERM)
  // Future<void> stop() async {
  //   if (_pty == null) return;

  //   _log.info('Stopping terminal session', context: {
  //     'sessionId': _config?.sessionId,
  //   });

  //   // Send SIGTERM first
  //   _pty!.kill(ProcessSignal.sigterm);

  //   // Wait a bit for graceful shutdown
  //   await Future.delayed(const Duration(seconds: 2));

  //   // If still running, force kill
  //   if (_pty != null) {
  //     await kill();
  //   }
  // }

  // /// Kill the terminal forcefully (SIGKILL)
  // Future<void> kill() async {
  //   if (_pty == null) return;

  //   _log.info('Killing terminal session', context: {
  //     'sessionId': _config?.sessionId,
  //   });

  //   _pty!.kill(ProcessSignal.sigkill);
  //   _handleProcessExit(-1, killed: true);
  // }

  // /// Handle process exit
  // void _handleProcessExit(int exitCode, {String? error, bool killed = false}) {
  //   _log.info('Process exited', context: {
  //     'sessionId': _config?.sessionId,
  //     'exitCode': exitCode,
  //     'killed': killed,
  //   });

  //   final status = killed
  //       ? TerminalStatus.killed
  //       : (exitCode == 0 ? TerminalStatus.completed : TerminalStatus.failed);

  //   _updateState(_state!.copyWith(
  //     status: status,
  //     exitCode: exitCode,
  //     errorMessage: error,
  //     completedAt: DateTime.now().toIso8601String(),
  //   ));

  //   _cleanup();

  //   if (!(_exitCompleter?.isCompleted ?? true)) {
  //     _exitCompleter?.complete(exitCode);
  //   }
  // }

  // /// Update state and notify listeners
  // void _updateState(TerminalSessionState newState) {
  //   _state = newState;
  //   _stateController.add(newState);
  // }

  // /// Cleanup resources
  // void _cleanup() {
  //   _outputSubscription?.cancel();
  //   _outputSubscription = null;
  //   _pty = null;
  // }

  /// Wait for process to exit
  Future<int> waitForExit() async {
    if (_exitCompleter == null) {
      throw StateError('Terminal not started');
    }
    return _exitCompleter!.future;
  }

  /// Dispose of resources
  void dispose() {
    _log.debug('Disposing terminal service', context: {
      'sessionId': _config?.sessionId,
    });

    // _cleanup();
    _stateController.close();
    _outputController.close();
  }
}
