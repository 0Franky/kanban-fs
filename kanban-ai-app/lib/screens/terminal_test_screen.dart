import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_pty/flutter_pty.dart';
import 'package:xterm/xterm.dart';

/// Terminal test with configurable PTY parameters using flutter_pty
class TerminalTestScreen extends StatefulWidget {
  const TerminalTestScreen({super.key});

  @override
  State<TerminalTestScreen> createState() => _TerminalTestScreenState();
}

class _TerminalTestScreenState extends State<TerminalTestScreen> {
  Terminal? _terminal;
  Pty? _pty;
  bool _started = false;
  String _status = 'Not started';

  final TextEditingController _executableController = TextEditingController(
    text: 'wsl.exe',
  );
  final TextEditingController _argumentsController = TextEditingController(
    text: '',
  );
  final TextEditingController _workingDirController = TextEditingController(
    text: 'D:\\Users\\frhae\\gitProjects\\NetVision',
  );

  // Presets - Docker/WSL first (Claude works on Linux)
  static const List<Map<String, String>> _presets = [
    // Docker Sandbox (official - Claude works on Linux in container)
    {
      'name': 'Sandbox claude',
      'executable': 'docker',
      'arguments': 'sandbox run claude',
      'workingDir': 'D:\\Users\\frhae\\gitProjects\\NetVision',
    },
    {
      'name': 'Sandbox -w',
      'executable': 'docker',
      'arguments': 'sandbox run -w D:\\Users\\frhae\\gitProjects\\NetVision claude',
      'workingDir': 'D:\\Users\\frhae\\gitProjects\\NetVision',
    },
    {
      'name': 'Sandbox continue',
      'executable': 'docker',
      'arguments': 'sandbox run claude -c',
      'workingDir': 'D:\\Users\\frhae\\gitProjects\\NetVision',
    },
    {
      'name': 'Docker bash',
      'executable': 'docker',
      'arguments': 'run -it --rm ubuntu bash',
      'workingDir': 'D:\\Users\\frhae\\gitProjects\\NetVision',
    },
    // WSL options
    {
      'name': 'WSL bash',
      'executable': 'wsl.exe',
      'arguments': '',
      'workingDir': 'D:\\Users\\frhae\\gitProjects\\NetVision',
    },
    {
      'name': 'WSL claude',
      'executable': 'wsl.exe',
      'arguments': '-e claude',
      'workingDir': 'D:\\Users\\frhae\\gitProjects\\NetVision',
    },
    // Windows options
    {
      'name': 'cmd.exe',
      'executable': 'cmd.exe',
      'arguments': '',
      'workingDir': 'D:\\Users\\frhae\\gitProjects\\NetVision',
    },
    {
      'name': 'claude.exe',
      'executable': 'C:\\Users\\frhae\\.local\\bin\\claude.exe',
      'arguments': '',
      'workingDir': 'D:\\Users\\frhae\\gitProjects\\NetVision',
    },
  ];

  static const int _cols = 120;
  static const int _rows = 24;

  void _log(String message) {
    final timestamp = DateTime.now().toIso8601String().substring(11, 23);
    debugPrint('[$timestamp] $message');
  }

  void _applyPreset(Map<String, String> preset) {
    setState(() {
      _executableController.text = preset['executable'] ?? '';
      _argumentsController.text = preset['arguments'] ?? '';
      _workingDirController.text = preset['workingDir'] ?? '';
    });
  }

  Future<void> _startTerminal() async {
    // Kill existing
    if (_pty != null) {
      _log('[RESTART] Killing existing PTY...');
      _pty!.kill();
      _pty = null;
      _terminal = null;
      await Future.delayed(const Duration(milliseconds: 100));
    }

    final executable = _executableController.text.trim();
    final argumentsStr = _argumentsController.text.trim();
    final workingDir = _workingDirController.text.trim();

    final arguments = argumentsStr.isEmpty
        ? <String>[]
        : argumentsStr.split(' ').where((s) => s.isNotEmpty).toList();

    _log('[1] Starting flutter_pty');
    _log('[1] executable: $executable');
    _log('[1] arguments: $arguments');
    _log('[1] workingDir: $workingDir');

    setState(() => _status = 'Starting...');

    try {
      _log('[2] Creating Terminal...');
      _terminal = Terminal(maxLines: 10000);
      _terminal!.resize(_cols, _rows);

      _log('[3] Starting Pty.start()...');
      _pty = Pty.start(
        executable,
        arguments: arguments,
        workingDirectory: workingDir,
        columns: _cols,
        rows: _rows,
      );
      _log('[4] Pty.start() returned, pid=${_pty!.pid}');

      // Exit listener
      _pty!.exitCode.then((code) {
        _log('[PTY EXIT] Exit code: $code');
        if (mounted) {
          setState(() {
            _status = 'Exited ($code)';
            _started = false;
          });
        }
      });

      // Output listener
      _log('[5] Setting up output listener...');
      _pty!.output.listen(
        (data) {
          final text = utf8.decode(data, allowMalformed: true);
          _terminal!.write(text);
          final escaped = text.replaceAll('\n', '\\n').replaceAll('\r', '\\r');
          _log('[OUT] ${text.length} chars: ${escaped.length > 80 ? escaped.substring(0, 80) : escaped}...');
        },
        onDone: () {
          _log('[OUT DONE]');
          if (mounted) setState(() => _status = 'Stream closed');
        },
        onError: (e) {
          _log('[OUT ERROR] $e');
          if (mounted) setState(() => _status = 'Error: $e');
        },
      );

      // Input handler
      _log('[6] Setting up input handler...');
      _terminal!.onOutput = (data) {
        _log('[INPUT] $data');
        _pty?.write(const Utf8Encoder().convert(data));
      };

      _pty!.resize(_cols, _rows);

      setState(() {
        _started = true;
        _status = 'Running (PID: ${_pty!.pid})';
      });

      _log('[7] Setup complete');
    } catch (e, st) {
      _log('[ERROR] $e\n$st');
      setState(() => _status = 'Error: $e');
    }
  }

  void _killTerminal() {
    _pty?.kill();
    setState(() {
      _status = 'Killed';
      _started = false;
    });
  }

  @override
  void dispose() {
    _log('=== Disposing ===');
    _pty?.kill();
    _executableController.dispose();
    _argumentsController.dispose();
    _workingDirController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('flutter_pty Terminal Test'),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: _started ? Colors.green.withOpacity(0.2) : Colors.grey.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  _status,
                  style: TextStyle(
                    color: _started ? Colors.greenAccent : Colors.white70,
                    fontWeight: FontWeight.w500,
                  ),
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
            // Config panel
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue.withOpacity(0.3)),
              ),
              child: Column(
                children: [
                  // Presets
                  Row(
                    children: [
                      const Text('Presets: ', style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          children: _presets.map((p) {
                            final isDocker = p['executable']!.contains('docker');
                            final isWsl = p['executable']!.contains('wsl');
                            Color chipColor;
                            if (isDocker) {
                              chipColor = Colors.cyan.withOpacity(0.3);
                            } else if (isWsl) {
                              chipColor = Colors.green.withOpacity(0.3);
                            } else {
                              chipColor = Colors.blue.withOpacity(0.2);
                            }
                            return ActionChip(
                              label: Text(p['name']!, style: const TextStyle(fontSize: 12)),
                              onPressed: () => _applyPreset(p),
                              backgroundColor: chipColor,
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
                          controller: _executableController,
                          decoration: const InputDecoration(
                            labelText: 'Executable',
                            border: OutlineInputBorder(),
                            isDense: true,
                          ),
                          style: const TextStyle(fontFamily: 'Consolas', fontSize: 13),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        flex: 2,
                        child: TextField(
                          controller: _argumentsController,
                          decoration: const InputDecoration(
                            labelText: 'Arguments',
                            border: OutlineInputBorder(),
                            isDense: true,
                          ),
                          style: const TextStyle(fontFamily: 'Consolas', fontSize: 13),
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
                          ),
                          style: const TextStyle(fontFamily: 'Consolas', fontSize: 13),
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton.icon(
                        onPressed: _startTerminal,
                        icon: Icon(_started ? Icons.refresh : Icons.play_arrow),
                        label: Text(_started ? 'Restart' : 'Start'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _started ? Colors.orange : Colors.green,
                        ),
                      ),
                      if (_started) ...[
                        const SizedBox(width: 8),
                        ElevatedButton.icon(
                          onPressed: _killTerminal,
                          icon: const Icon(Icons.stop),
                          label: const Text('Kill'),
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // Terminal
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF1E1E1E),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade700),
                ),
                clipBehavior: Clip.antiAlias,
                child: _terminal != null
                    ? TerminalView(
                        _terminal!,
                        autofocus: true,
                        hardwareKeyboardOnly: true,
                        textStyle: TerminalStyle(
                          fontSize: 14,
                          fontFamily: 'Consolas',
                        ),
                      )
                    : const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.terminal, size: 48, color: Colors.grey),
                            SizedBox(height: 16),
                            Text('Click Start to launch terminal',
                                style: TextStyle(color: Colors.grey)),
                          ],
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
