import 'dart:async';
import 'package:flutter/material.dart';
import 'package:xterm/xterm.dart';
import '../services/terminal_stream_service.dart';

/// Terminal screen using WebSocket streaming from MCP server
/// This avoids Windows ConPTY issues by running PTY on the server side
class TerminalStreamScreen extends StatefulWidget {
  const TerminalStreamScreen({super.key});

  @override
  State<TerminalStreamScreen> createState() => _TerminalStreamScreenState();
}

class _TerminalStreamScreenState extends State<TerminalStreamScreen> {
  late final Terminal _terminal;
  late final TerminalStreamService _service;
  StreamSubscription? _eventSubscription;
  StreamSubscription? _connectionSubscription;

  String _status = 'Disconnected';
  TerminalConnectionState _connectionState = TerminalConnectionState.disconnected;
  int? _exitCode;

  // Configuration
  final TextEditingController _serverUrlController = TextEditingController(
    text: 'ws://localhost:3333',
  );
  final TextEditingController _workingDirController = TextEditingController(
    text: 'D:\\Users\\frhae\\gitProjects\\NetVision',
  );

  TerminalMode _selectedMode = TerminalMode.docker;

  // Presets for quick testing
  static const List<Map<String, dynamic>> _presets = [
    // Docker Sandbox (Claude works best on Linux in container)
    {
      'name': 'Docker Sandbox',
      'mode': TerminalMode.docker,
      'args': <String>[],
      'icon': Icons.cloud_outlined,
      'color': Colors.cyan,
    },
    {
      'name': 'Docker -w',
      'mode': TerminalMode.docker,
      'args': <String>['-w', '/workspace'],
      'icon': Icons.folder_outlined,
      'color': Colors.cyan,
    },
    {
      'name': 'Docker continue',
      'mode': TerminalMode.docker,
      'args': <String>['-c'],
      'icon': Icons.replay,
      'color': Colors.cyan,
    },
    // WSL options
    {
      'name': 'WSL Claude',
      'mode': TerminalMode.wsl,
      'args': <String>[],
      'icon': Icons.terminal,
      'color': Colors.green,
    },
    // Native (known issues on Windows)
    {
      'name': 'Native (Win)',
      'mode': TerminalMode.native,
      'args': <String>[],
      'icon': Icons.computer,
      'color': Colors.orange,
    },
  ];

  List<String>? _selectedArgs;

  void _log(String message) {
    final timestamp = DateTime.now().toIso8601String().substring(11, 23);
    debugPrint('[$timestamp] [TerminalStream] $message');
  }

  @override
  void initState() {
    super.initState();
    _terminal = Terminal(maxLines: 10000);
    _service = TerminalStreamService(baseUrl: _serverUrlController.text);

    // Listen to connection state changes
    _connectionSubscription = _service.connectionState.listen((state) {
      if (mounted) {
        setState(() {
          _connectionState = state;
          _status = _getStatusText(state);
        });
      }
    });

    // Listen to terminal events
    _eventSubscription = _service.events.listen(_handleEvent);
  }

  String _getStatusText(TerminalConnectionState state) {
    switch (state) {
      case TerminalConnectionState.disconnected:
        return 'Disconnected';
      case TerminalConnectionState.connecting:
        return 'Connecting...';
      case TerminalConnectionState.connected:
        final session = _service.currentSession;
        if (session != null) {
          return 'Running (PID: ${session.pid})';
        }
        return 'Connected';
      case TerminalConnectionState.error:
        return 'Error';
    }
  }

  void _handleEvent(TerminalEvent event) {
    switch (event.type) {
      case TerminalEventType.output:
        final output = event as TerminalOutputEvent;
        _terminal.write(output.data);
        break;

      case TerminalEventType.started:
        final started = event as TerminalStartedEvent;
        _log('Session started: ${started.session.id}, PID: ${started.session.pid}');
        if (mounted) {
          setState(() {
            _status = 'Running (PID: ${started.session.pid})';
            _exitCode = null;
          });
        }
        break;

      case TerminalEventType.exit:
        final exit = event as TerminalExitEvent;
        _log('Session exited with code: ${exit.exitCode}');
        if (mounted) {
          setState(() {
            _exitCode = exit.exitCode;
            _status = 'Exited (${exit.exitCode})';
          });
        }
        break;

      case TerminalEventType.error:
        final error = event as TerminalErrorEvent;
        _log('Error: ${error.error} (${error.code})');
        _terminal.write('\r\n\x1b[31m[ERROR] ${error.error}\x1b[0m\r\n');
        break;
    }
  }

  Future<void> _connect() async {
    _log('Connecting to ${_serverUrlController.text}...');
    setState(() => _status = 'Connecting...');

    try {
      // Recreate service with new URL if changed
      if (_service.baseUrl != _serverUrlController.text) {
        await _service.disconnect();
        // Note: In production, we'd want a more elegant way to handle URL changes
      }

      await _service.connect();
      _log('Connected successfully');
    } catch (e) {
      _log('Connection failed: $e');
      if (mounted) {
        setState(() => _status = 'Connection failed');
      }
    }
  }

  Future<void> _startSession() async {
    if (!_service.isConnected) {
      await _connect();
    }

    if (!_service.isConnected) {
      _log('Cannot start session: not connected');
      return;
    }

    // Clear terminal
    _terminal.eraseDisplay();

    final config = TerminalConfig(
      mode: _selectedMode,
      workingDirectory: _workingDirController.text,
      arguments: _selectedArgs,
      cols: 120,
      rows: 24,
    );

    _log('Starting session: mode=${config.mode.name}, args=${config.arguments}');
    _terminal.write('Starting ${_selectedMode.name} mode...\r\n');

    try {
      await _service.startSession(config);
    } catch (e) {
      _log('Failed to start session: $e');
      _terminal.write('\x1b[31mFailed to start: $e\x1b[0m\r\n');
    }
  }

  void _killSession() {
    _log('Killing session');
    _service.kill();
  }

  void _disconnect() {
    _log('Disconnecting');
    _service.disconnect();
  }

  void _applyPreset(Map<String, dynamic> preset) {
    setState(() {
      _selectedMode = preset['mode'] as TerminalMode;
      _selectedArgs = preset['args'] as List<String>?;
    });
  }

  @override
  void dispose() {
    _log('Disposing');
    _eventSubscription?.cancel();
    _connectionSubscription?.cancel();
    _service.dispose();
    _serverUrlController.dispose();
    _workingDirController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isConnected = _connectionState == TerminalConnectionState.connected;
    final hasSession = _service.currentSessionId != null;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Terminal (WebSocket Stream)'),
        backgroundColor: Colors.teal.shade700,
        actions: [
          // Connection indicator
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: _getStatusColor().withOpacity(0.2),
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: _getStatusColor().withOpacity(0.5)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: _getStatusColor(),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _status,
                      style: TextStyle(
                        color: _getStatusColor(),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            // Info banner
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.teal.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.teal.withOpacity(0.3)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline, color: Colors.teal, size: 20),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'PTY runs on MCP server (Node.js) - avoids Windows ConPTY issues',
                      style: TextStyle(color: Colors.teal),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Configuration panel
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.teal.withOpacity(0.05),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.teal.withOpacity(0.2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Presets
                  Row(
                    children: [
                      const Text('Presets: ',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          children: _presets.map((p) {
                            final isSelected = _selectedMode == p['mode'] &&
                                (_selectedArgs == null ||
                                    _selectedArgs!.join() ==
                                        (p['args'] as List).join());
                            return ActionChip(
                              avatar: Icon(
                                p['icon'] as IconData,
                                size: 16,
                                color: p['color'] as Color,
                              ),
                              label: Text(
                                p['name'] as String,
                                style: const TextStyle(fontSize: 12),
                              ),
                              onPressed: () => _applyPreset(p),
                              backgroundColor: isSelected
                                  ? (p['color'] as Color).withOpacity(0.3)
                                  : (p['color'] as Color).withOpacity(0.1),
                              side: isSelected
                                  ? BorderSide(color: p['color'] as Color)
                                  : BorderSide.none,
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Input fields
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: TextField(
                          controller: _serverUrlController,
                          decoration: const InputDecoration(
                            labelText: 'Server URL',
                            border: OutlineInputBorder(),
                            isDense: true,
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 12, vertical: 12),
                          ),
                          style: const TextStyle(
                              fontFamily: 'Consolas', fontSize: 13),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        flex: 3,
                        child: TextField(
                          controller: _workingDirController,
                          decoration: const InputDecoration(
                            labelText: 'Working Directory',
                            border: OutlineInputBorder(),
                            isDense: true,
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 12, vertical: 12),
                          ),
                          style: const TextStyle(
                              fontFamily: 'Consolas', fontSize: 13),
                        ),
                      ),
                      const SizedBox(width: 12),

                      // Action buttons
                      if (!isConnected)
                        ElevatedButton.icon(
                          onPressed: _connect,
                          icon: const Icon(Icons.link),
                          label: const Text('Connect'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.teal,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 12),
                          ),
                        )
                      else ...[
                        if (!hasSession)
                          ElevatedButton.icon(
                            onPressed: _startSession,
                            icon: const Icon(Icons.play_arrow),
                            label: const Text('Start'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 12),
                            ),
                          )
                        else
                          ElevatedButton.icon(
                            onPressed: _startSession,
                            icon: const Icon(Icons.refresh),
                            label: const Text('Restart'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 12),
                            ),
                          ),
                        const SizedBox(width: 8),
                        if (hasSession)
                          ElevatedButton.icon(
                            onPressed: _killSession,
                            icon: const Icon(Icons.stop),
                            label: const Text('Kill'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 12),
                            ),
                          ),
                        const SizedBox(width: 8),
                        IconButton(
                          onPressed: _disconnect,
                          icon: const Icon(Icons.link_off),
                          tooltip: 'Disconnect',
                          color: Colors.grey,
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Terminal view
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF1E1E1E),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.teal.shade700),
                ),
                clipBehavior: Clip.antiAlias,
                child: TerminalView(
                  _terminal,
                  autofocus: true,
                  hardwareKeyboardOnly: true,
                  textStyle: TerminalStyle(
                    fontSize: 14,
                    fontFamily: 'Consolas',
                  ),
                  onOutput: (data) {
                    // Send user input to server
                    _service.write(data);
                  },
                ),
              ),
            ),

            // Exit code display
            if (_exitCode != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: _exitCode == 0
                        ? Colors.green.withOpacity(0.1)
                        : Colors.red.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(
                      color: _exitCode == 0 ? Colors.green : Colors.red,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        _exitCode == 0 ? Icons.check_circle : Icons.error,
                        color: _exitCode == 0 ? Colors.green : Colors.red,
                        size: 16,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Exit code: $_exitCode${_getExitCodeDescription(_exitCode!)}',
                        style: TextStyle(
                          color: _exitCode == 0 ? Colors.green : Colors.red,
                          fontFamily: 'Consolas',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor() {
    switch (_connectionState) {
      case TerminalConnectionState.disconnected:
        return Colors.grey;
      case TerminalConnectionState.connecting:
        return Colors.orange;
      case TerminalConnectionState.connected:
        return _service.currentSessionId != null
            ? Colors.greenAccent
            : Colors.teal;
      case TerminalConnectionState.error:
        return Colors.red;
    }
  }

  String _getExitCodeDescription(int code) {
    // Known exit codes
    const knownCodes = {
      0: ' (success)',
      1: ' (general error)',
      -1: ' (crash)',
      3221226505: ' (STATUS_STACK_BUFFER_OVERRUN - ConPTY crash)',
    };
    return knownCodes[code] ?? '';
  }
}
