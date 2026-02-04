import 'dart:async';
import 'package:flutter/material.dart';
// import 'package:pty/pty.dart';
import 'package:xterm/xterm.dart';

/// Terminal test using the 'pty' package (alternative to flutter_pty)
class TerminalPtyTestScreen extends StatefulWidget {
  const TerminalPtyTestScreen({super.key});

  @override
  State<TerminalPtyTestScreen> createState() => _TerminalPtyTestScreenState();
}

class _TerminalPtyTestScreenState extends State<TerminalPtyTestScreen> {
  Terminal? _terminal;
  // PseudoTerminal? _pty;
  StreamSubscription? _outputSub;
  bool _started = false;
  String _status = 'Not started';

  // Configurable PTY parameters
  final TextEditingController _executableController = TextEditingController(
    text: 'cmd.exe',
  );
  final TextEditingController _argumentsController = TextEditingController(
    text: '',
  );
  final TextEditingController _workingDirController = TextEditingController(
    text: 'D:\\Users\\frhae\\gitProjects\\NetVision',
  );

  // Presets for quick testing
  static const List<Map<String, String>> _presets = [
    // WSL options (Claude works better on Linux)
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
    {
      'name': 'WSL npx claude',
      'executable': 'wsl.exe',
      'arguments': '-e npx @anthropic-ai/claude-code',
      'workingDir': 'D:\\Users\\frhae\\gitProjects\\NetVision',
    },
    // Windows options (known issues with ConPTY)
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
  static const int _rows = 20;

  void _log(String message) {
    final timestamp = DateTime.now().toIso8601String().substring(11, 23);
    debugPrint('[$timestamp] [PTY] $message');
  }

  void _applyPreset(Map<String, String> preset) {
    setState(() {
      _executableController.text = preset['executable'] ?? '';
      _argumentsController.text = preset['arguments'] ?? '';
      _workingDirController.text = preset['workingDir'] ?? '';
    });
  }

  // Future<void> _startTerminal() async {
  //   // Kill existing
  //   if (_pty != null) {
  //     _log('[RESTART] Stopping existing PTY...');
  //     await _outputSub?.cancel();
  //     _pty = null;
  //     _terminal = null;
  //     await Future.delayed(const Duration(milliseconds: 100));
  //   }

  //   final executable = _executableController.text.trim();
  //   final argumentsStr = _argumentsController.text.trim();
  //   final workingDir = _workingDirController.text.trim();

  //   _log('[1] Starting with pty package');
  //   _log('[1] executable: $executable');
  //   _log('[1] arguments: $argumentsStr');
  //   _log('[1] workingDir: $workingDir');

  //   setState(() => _status = 'Starting...');

  //   try {
  //     _log('[2] Creating Terminal...');
  //     _terminal = Terminal(maxLines: 10000);
  //     _terminal!.resize(_cols, _rows);

  //     _log('[3] Creating PseudoTerminal.start()...');

  //     // Parse arguments
  //     final arguments = argumentsStr.isEmpty
  //         ? <String>[]
  //         : argumentsStr.split(' ').where((s) => s.isNotEmpty).toList();

  //     // Use pty package API - static start method
  //     _pty = PseudoTerminal.start(
  //       executable,
  //       arguments,
  //       workingDirectory: workingDir,
  //       environment: {
  //         'TERM': 'xterm-256color',
  //         'COLORTERM': 'truecolor',
  //       },
  //     );

  //     _log('[4] PseudoTerminal.start() returned');

  //     // Listen for output (Stream<String>)
  //     _log('[5] Setting up output listener...');
  //     _outputSub = _pty!.out.listen(
  //       (data) {
  //         _terminal!.write(data);
  //         final escaped = data.replaceAll('\n', '\\n').replaceAll('\r', '\\r');
  //         _log('[OUT] ${data.length} chars: ${escaped.length > 80 ? escaped.substring(0, 80) : escaped}...');
  //       },
  //       onError: (e) {
  //         _log('[OUT ERROR] $e');
  //         if (mounted) setState(() => _status = 'Error: $e');
  //       },
  //       onDone: () {
  //         _log('[OUT DONE] Stream ended');
  //         if (mounted) {
  //           setState(() {
  //             _status = 'Stream closed';
  //             _started = false;
  //           });
  //         }
  //       },
  //     );

  //     // Listen for exit
  //     _pty!.exitCode.then((code) {
  //       _log('[EXIT] Exit code: $code');
  //       if (mounted) {
  //         setState(() {
  //           _status = 'Exited ($code)';
  //           _started = false;
  //         });
  //       }
  //     });

  //     // Resize terminal
  //     _log('[6] Resizing to $_cols x $_rows...');
  //     _pty!.resize(_cols, _rows);

  //     // Handle Terminal input -> PTY
  //     _log('[7] Setting up input handler...');
  //     _terminal!.onOutput = (data) {
  //       _log('[INPUT] $data');
  //       _pty?.write(data);
  //     };

  //     setState(() {
  //       _started = true;
  //       _status = 'Running';
  //     });

  //     _log('[8] Setup complete');
  //   } catch (e, st) {
  //     _log('[ERROR] $e\n$st');
  //     setState(() => _status = 'Error: $e');
  //   }
  // }

  // void _killTerminal() {
  //   _outputSub?.cancel();
  //   _pty?.kill();
  //   _pty = null;
  //   setState(() {
  //     _status = 'Killed';
  //     _started = false;
  //   });
  // }

  // @override
  // void dispose() {
  //   _log('=== Disposing ===');
  //   _outputSub?.cancel();
  //   _executableController.dispose();
  //   _argumentsController.dispose();
  //   _workingDirController.dispose();
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('pty Package Test'),
        backgroundColor: Colors.purple.shade700,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: _started ? Colors.green.withOpacity(0.3) : Colors.grey.withOpacity(0.3),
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Info banner
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.purple.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.purple.withOpacity(0.3)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline, color: Colors.purple, size: 20),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Using pty package - Alternative PTY implementation',
                      style: TextStyle(color: Colors.purple),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Configuration Panel
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.purple.withOpacity(0.05),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.purple.withOpacity(0.2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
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
                          children: _presets.map((preset) {
                            return ActionChip(
                              label: Text(preset['name']!, style: const TextStyle(fontSize: 12)),
                              onPressed: () => _applyPreset(preset),
                              backgroundColor: Colors.purple.withOpacity(0.2),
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
                            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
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
                            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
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
                            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                          ),
                          style: const TextStyle(fontFamily: 'Consolas', fontSize: 13),
                        ),
                      ),
                      const SizedBox(width: 12),
                      // ElevatedButton.icon(
                      //   onPressed: _startTerminal,
                      //   icon: Icon(_started ? Icons.refresh : Icons.play_arrow),
                      //   label: Text(_started ? 'Restart' : 'Start'),
                      //   style: ElevatedButton.styleFrom(
                      //     backgroundColor: _started ? Colors.orange : Colors.purple,
                      //     padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      //   ),
                      // ),
                      // if (_started) ...[
                      //   const SizedBox(width: 8),
                      //   ElevatedButton.icon(
                      //     onPressed: _killTerminal,
                      //     icon: const Icon(Icons.stop),
                      //     label: const Text('Stop'),
                      //     style: ElevatedButton.styleFrom(
                      //       backgroundColor: Colors.red,
                      //       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      //     ),
                      //   ),
                  //     ],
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
                  border: Border.all(color: Colors.purple.shade700),
                ),
                clipBehavior: Clip.antiAlias,
                child: _terminal != null
                    ? TerminalView(
                        _terminal!,
                        autofocus: true,
                        hardwareKeyboardOnly: true,
                        autoResize: false,
                        textStyle: TerminalStyle(
                          fontSize: 14,
                          fontFamily: 'Consolas',
                        ),
                      )
                    : const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.terminal, size: 48, color: Colors.purple),
                            SizedBox(height: 16),
                            Text(
                              'Configure and click Start',
                              style: TextStyle(color: Colors.grey),
                            ),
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
