import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Alternative terminal test using dart:io Process instead of flutter_pty
/// This uses stdin/stdout pipes instead of PTY (no full terminal emulation)
class TerminalProcessTestScreen extends StatefulWidget {
  const TerminalProcessTestScreen({super.key});

  @override
  State<TerminalProcessTestScreen> createState() =>
      _TerminalProcessTestScreenState();
}

class _TerminalProcessTestScreenState extends State<TerminalProcessTestScreen> {
  Process? _process;
  bool _started = false;
  String _status = 'Not started';
  final List<String> _outputLines = [];
  final TextEditingController _inputController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final FocusNode _inputFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startProcess();
    });
  }

  void _log(String message) {
    final timestamp = DateTime.now().toIso8601String().substring(11, 23);
    debugPrint('[$timestamp] $message');
  }

  void _addOutput(String text) {
    setState(() {
      // Split by newlines and add each line
      final lines = text.split('\n');
      for (final line in lines) {
        if (line.isNotEmpty) {
          _outputLines.add(line);
        }
      }
      // Keep only last 1000 lines
      if (_outputLines.length > 1000) {
        _outputLines.removeRange(0, _outputLines.length - 1000);
      }
    });
    // Scroll to bottom
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 100),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _startProcess() async {
    _log('[1] _startProcess called');
    setState(() {
      _status = 'Starting...';
      _outputLines.clear();
    });

    try {
      _log('[2] Starting claude.exe via Process.start...');
      _addOutput('=== Starting Claude Code CLI via Process.start ===');
      _addOutput('Working directory: D:\\Users\\frhae\\gitProjects\\NetVision');
      _addOutput('');

      // Start claude.exe with flags to try to work without TTY
      // Options to test:
      // 1. --dangerously-skip-permissions (skip prompts)
      // 2. Run in shell mode (runInShell: true)
      _process = await Process.start(
        'C:\\Users\\frhae\\.local\\bin\\claude.exe',
        ['--dangerously-skip-permissions'], // Try with this flag
        workingDirectory: 'D:\\Users\\frhae\\gitProjects\\NetVision',
        mode: ProcessStartMode.normal,
        runInShell: true, // Try running in shell
        environment: {
          'FORCE_COLOR': '1', // Try to force color output
          'TERM': 'xterm-256color', // Fake terminal type
        },
      );

      _log('[3] Process started, pid=${_process!.pid}');
      _addOutput('[Process started with PID: ${_process!.pid}]');

      // Listen to stdout
      _process!.stdout.transform(utf8.decoder).listen(
        (data) {
          _log('[STDOUT] ${data.length} chars');
          _addOutput(data);
        },
        onError: (e) {
          _log('[STDOUT ERROR] $e');
          _addOutput('[STDOUT ERROR: $e]');
        },
        onDone: () {
          _log('[STDOUT DONE]');
        },
      );

      // Listen to stderr
      _process!.stderr.transform(utf8.decoder).listen(
        (data) {
          _log('[STDERR] ${data.length} chars');
          _addOutput('[STDERR] $data');
        },
        onError: (e) {
          _log('[STDERR ERROR] $e');
        },
        onDone: () {
          _log('[STDERR DONE]');
        },
      );

      // Listen for exit
      _process!.exitCode.then((code) {
        _log('[EXIT] Exit code: $code');
        _addOutput('\n[Process exited with code: $code]');
        setState(() {
          _status = 'Exited ($code)';
          _started = false;
        });
      });

      setState(() {
        _started = true;
        _status = 'Running (PID: ${_process!.pid})';
      });

      _log('[4] Setup complete');
    } catch (e, st) {
      _log('[ERROR] $e\n$st');
      _addOutput('[ERROR] $e');
      setState(() {
        _status = 'Error: $e';
      });
    }
  }

  void _sendInput(String text) {
    if (_process == null || !_started) return;

    _log('[INPUT] Sending: $text');
    _addOutput('> $text');

    // Write to stdin
    _process!.stdin.writeln(text);
    _process!.stdin.flush();

    _inputController.clear();
    _inputFocusNode.requestFocus();
  }

  void _killProcess() {
    _process?.kill();
    setState(() {
      _status = 'Killed';
      _started = false;
    });
  }

  @override
  void dispose() {
    _process?.kill();
    _inputController.dispose();
    _scrollController.dispose();
    _inputFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Process Test (dart:io)'),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Center(
              child: Text(_status, style: const TextStyle(color: Colors.white70)),
            ),
          ),
          if (!_started)
            ElevatedButton.icon(
              onPressed: _startProcess,
              icon: const Icon(Icons.play_arrow),
              label: const Text('Start'),
            ),
          if (_started)
            ElevatedButton.icon(
              onPressed: _killProcess,
              icon: const Icon(Icons.stop),
              label: const Text('Kill'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            ),
          const SizedBox(width: 16),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Info box
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.orange.withOpacity(0.3)),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Alternative: dart:io Process.start',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text('Uses stdin/stdout pipes instead of PTY'),
                  Text('No terminal emulation (no colors, no cursor control)'),
                  Text('But might work where flutter_pty crashes'),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Output area
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF1E1E1E),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade700),
                ),
                child: ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.all(12),
                  itemCount: _outputLines.length,
                  itemBuilder: (context, index) {
                    final line = _outputLines[index];
                    Color textColor = Colors.white;
                    if (line.startsWith('[STDERR]')) {
                      textColor = Colors.red;
                    } else if (line.startsWith('[') && line.contains(']')) {
                      textColor = Colors.yellow;
                    } else if (line.startsWith('>')) {
                      textColor = Colors.cyan;
                    }
                    return Text(
                      line,
                      style: TextStyle(
                        fontFamily: 'Consolas',
                        fontSize: 13,
                        color: textColor,
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Input field
            Row(
              children: [
                const Text(
                  '> ',
                  style: TextStyle(
                    fontFamily: 'Consolas',
                    fontSize: 14,
                    color: Colors.green,
                  ),
                ),
                Expanded(
                  child: TextField(
                    controller: _inputController,
                    focusNode: _inputFocusNode,
                    enabled: _started,
                    style: const TextStyle(
                      fontFamily: 'Consolas',
                      fontSize: 14,
                    ),
                    decoration: const InputDecoration(
                      hintText: 'Type message and press Enter...',
                      border: OutlineInputBorder(),
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                    onSubmitted: _sendInput,
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _started
                      ? () => _sendInput(_inputController.text)
                      : null,
                  child: const Text('Send'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
