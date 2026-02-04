import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:process_run/process_run.dart';
import 'logging_service.dart';

/// Result of a Claude Code execution
class ClaudeExecutionResult {
  final bool success;
  final String output;
  final String? error;
  final int exitCode;
  final Duration duration;

  ClaudeExecutionResult({
    required this.success,
    required this.output,
    this.error,
    required this.exitCode,
    required this.duration,
  });
}

/// Service for launching Claude Code to execute tasks
class ClaudeLauncherService {
  final ScopedLogger _log = Log.scope('Claude');

  /// Path to the MCP configuration file (e.g., kanban-ai/.mcp.json)
  /// When set, Claude will load MCP servers from this config
  String? mcpConfigPath;

  ClaudeLauncherService({this.mcpConfigPath});

  /// Check if Claude Code is installed
  Future<bool> isClaudeInstalled() async {
    try {
      final result = await Process.run('claude', ['--version']);
      return result.exitCode == 0;
    } catch (e) {
      return false;
    }
  }

  /// Get Claude Code version
  Future<String?> getClaudeVersion() async {
    try {
      final result = await Process.run('claude', ['--version']);
      if (result.exitCode == 0) {
        return result.stdout.toString().trim();
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Execute a task using Claude Code
  ///
  /// [workingDirectory] - The directory to run Claude in
  /// [prompt] - The prompt to send to Claude
  /// [contextFiles] - Optional list of files to provide as context
  Future<ClaudeExecutionResult> executeTask({
    required String workingDirectory,
    required String prompt,
    List<String>? contextFiles,
    Duration timeout = const Duration(minutes: 30),
  }) async {
    final startTime = DateTime.now();
    _log.info('Executing task', context: {
      'workingDirectory': workingDirectory,
      'promptLength': prompt.length,
      'timeout': timeout.inSeconds,
    });

    try {
      // Build the command arguments
      final args = <String>['--print'];

      // Add MCP config if available (enables kanban_* tools)
      if (mcpConfigPath != null) {
        args.addAll(['--mcp-config', mcpConfigPath!]);
        _log.debug('Using MCP config', context: {'path': mcpConfigPath});
      }

      // Add the prompt
      args.add(prompt);

      _log.debug('Running Claude CLI', context: {'args': args.length, 'hasMcp': mcpConfigPath != null});

      // Run Claude Code
      final result = await Process.run(
        'claude',
        args,
        workingDirectory: workingDirectory,
        runInShell: true,
      ).timeout(timeout, onTimeout: () {
        throw TimeoutException('Claude execution timed out', timeout);
      });

      final duration = DateTime.now().difference(startTime);
      final stdout = result.stdout.toString();
      final stderr = result.stderr.toString();

      _log.info('Execution complete', context: {
        'exitCode': result.exitCode,
        'durationMs': duration.inMilliseconds,
        'stdoutLength': stdout.length,
        'stderrLength': stderr.length,
      });

      if (stdout.isNotEmpty) {
        _log.debug('stdout: ${stdout.substring(0, stdout.length.clamp(0, 500))}');
      }
      if (stderr.isNotEmpty) {
        _log.warning('stderr: ${stderr.substring(0, stderr.length.clamp(0, 500))}');
      }

      return ClaudeExecutionResult(
        success: result.exitCode == 0,
        output: stdout,
        error: stderr.isEmpty ? null : stderr,
        exitCode: result.exitCode,
        duration: duration,
      );
    } on TimeoutException catch (e) {
      final duration = DateTime.now().difference(startTime);
      _log.error('Execution timed out', error: e);
      return ClaudeExecutionResult(
        success: false,
        output: '',
        error: 'Execution timed out: ${e.message}',
        exitCode: -1,
        duration: duration,
      );
    } catch (e, stackTrace) {
      final duration = DateTime.now().difference(startTime);
      _log.error('Failed to execute Claude', error: e, stackTrace: stackTrace);
      return ClaudeExecutionResult(
        success: false,
        output: '',
        error: 'Failed to execute Claude: $e',
        exitCode: -1,
        duration: duration,
      );
    }
  }

  /// Execute an analysis task for a problem
  Future<ClaudeExecutionResult> analyzeProblem({
    required String workingDirectory,
    required String problemId,
    required String problemJson,
    Duration timeout = const Duration(minutes: 10),
  }) async {
    _log.info('Starting problem analysis', context: {
      'problemId': problemId,
      'workingDirectory': workingDirectory,
    });

    final prompt = '''
You are analyzing a problem for the Kanban-FS system.
Read the problem details and analyze the codebase to:
1. Identify relevant files
2. Determine root causes
3. Suggest an approach
4. Create issues and tasks

Problem JSON:
$problemJson

Use the MCP tools (kanban_*) to:
1. Update the problem analysis
2. Create issues for each affected repository
3. Create tasks for each issue

Start by reading the relevant files and then create the issues and tasks.
''';

    final result = await executeTask(
      workingDirectory: workingDirectory,
      prompt: prompt,
      timeout: timeout,
    );

    _log.info('Problem analysis complete', context: {
      'problemId': problemId,
      'success': result.success,
      'exitCode': result.exitCode,
    });

    return result;
  }

  /// Execute a specific task
  Future<ClaudeExecutionResult> executeKanbanTask({
    required String workingDirectory,
    required String taskId,
    required String taskJson,
    Duration timeout = const Duration(minutes: 30),
  }) async {
    final prompt = '''
You are executing a task for the Kanban-FS system.

Task JSON:
$taskJson

Instructions:
1. First, use kanban_update_task_status to mark this task as "running"
2. Read all context files specified in the task
3. Implement the changes according to the task prompt
4. Run tests if applicable
5. Use kanban_update_task_status to mark the task as "completed" or "failed"
6. If you learn something useful, use kanban_add_lesson to record it

Execute the task now.
''';

    return executeTask(
      workingDirectory: workingDirectory,
      prompt: prompt,
      timeout: timeout,
    );
  }

  /// Stream Claude Code output in real-time
  Stream<String> streamExecution({
    required String workingDirectory,
    required String prompt,
  }) async* {
    final args = <String>['--print'];
    if (mcpConfigPath != null) {
      args.addAll(['--mcp-config', mcpConfigPath!]);
    }
    args.add(prompt);

    final process = await Process.start(
      'claude',
      args,
      workingDirectory: workingDirectory,
      runInShell: true,
    );

    // Stream stdout
    await for (final chunk in process.stdout.transform(utf8.decoder)) {
      yield chunk;
    }

    // Wait for process to complete
    await process.exitCode;
  }
}
