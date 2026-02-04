import 'dart:async';
import 'dart:convert';
import 'dart:io';

/// Alternative to PTY-based terminal for Claude CLI.
/// Uses Process.start with stdin/stdout streams for interactive communication.
///
/// This avoids flutter_pty which crashes in debug mode on Windows.
class ClaudeProcessService {
  Process? _process;
  final _outputController = StreamController<String>.broadcast();
  final _errorController = StreamController<String>.broadcast();
  bool _isRunning = false;

  Stream<String> get outputStream => _outputController.stream;
  Stream<String> get errorStream => _errorController.stream;
  bool get isRunning => _isRunning;
  int? get pid => _process?.pid;

  /// Start Claude in interactive mode using --resume for session continuity
  Future<bool> start({
    required String workingDirectory,
    String? sessionId,
    Map<String, String>? environment,
  }) async {
    if (_isRunning) {
      return false;
    }

    try {
      final args = <String>[];

      // Use --resume if we have a session ID for continuity
      if (sessionId != null) {
        args.addAll(['--resume', sessionId]);
      }

      final env = Map<String, String>.from(Platform.environment);
      env['NO_COLOR'] = '1'; // Disable ANSI colors for cleaner parsing
      env['TERM'] = 'dumb';
      if (environment != null) {
        env.addAll(environment);
      }

      _process = await Process.start(
        'C:\\Users\\frhae\\.local\\bin\\claude.exe',
        args,
        workingDirectory: workingDirectory,
        environment: env,
        mode: ProcessStartMode.normal,
      );

      _isRunning = true;

      // Handle stdout
      _process!.stdout
          .transform(utf8.decoder)
          .listen(
            (data) => _outputController.add(data),
            onError: (e) => _errorController.add('stdout error: $e'),
            onDone: () {
              _isRunning = false;
              _outputController.add('\n[Process stdout closed]');
            },
          );

      // Handle stderr
      _process!.stderr
          .transform(utf8.decoder)
          .listen(
            (data) => _errorController.add(data),
            onError: (e) => _errorController.add('stderr error: $e'),
          );

      // Handle exit
      _process!.exitCode.then((code) {
        _isRunning = false;
        _outputController.add('\n[Process exited with code $code]');
      });

      return true;
    } catch (e) {
      _errorController.add('Failed to start: $e');
      return false;
    }
  }

  /// Send input to Claude
  void sendInput(String input) {
    if (_process != null && _isRunning) {
      _process!.stdin.writeln(input);
    }
  }

  /// Send raw bytes to Claude
  void sendBytes(List<int> bytes) {
    if (_process != null && _isRunning) {
      _process!.stdin.add(bytes);
    }
  }

  /// Kill the process
  void kill() {
    _process?.kill();
    _isRunning = false;
  }

  /// Dispose resources
  void dispose() {
    kill();
    _outputController.close();
    _errorController.close();
  }

  /// Alternative: Run a single prompt and get response (non-interactive)
  /// Useful as fallback if interactive mode doesn't work
  static Future<ClaudeResponse> runPrompt({
    required String prompt,
    required String workingDirectory,
    String? sessionId,
    Duration timeout = const Duration(minutes: 5),
  }) async {
    final args = ['-p', prompt, '--no-input'];

    // Add resume flag for session continuity
    if (sessionId != null) {
      args.addAll(['--resume', sessionId]);
    }

    try {
      final result = await Process.run(
        'C:\\Users\\frhae\\.local\\bin\\claude.exe',
        args,
        workingDirectory: workingDirectory,
        environment: {
          'NO_COLOR': '1',
          'TERM': 'dumb',
        },
      ).timeout(timeout);

      return ClaudeResponse(
        success: result.exitCode == 0,
        exitCode: result.exitCode,
        output: result.stdout.toString(),
        error: result.stderr.toString(),
      );
    } catch (e) {
      return ClaudeResponse(
        success: false,
        exitCode: -1,
        output: '',
        error: e.toString(),
      );
    }
  }
}

class ClaudeResponse {
  final bool success;
  final int exitCode;
  final String output;
  final String error;

  ClaudeResponse({
    required this.success,
    required this.exitCode,
    required this.output,
    required this.error,
  });
}
