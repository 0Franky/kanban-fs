// Full Claude CLI Diagnostic - Tests ALL approaches
// Run with: dart test/full_claude_diagnostic.dart
//
// Tests:
// 1. Process.run with claude.exe directly
// 2. Process.run with "claude" (PATH lookup)
// 3. Process.start with streams (interactive-like)
// 4. cmd /c claude
// 5. docker run (if available)
// 6. ClaudeProcessService simulation
//
import 'dart:async';
import 'dart:convert';
import 'dart:io';

const claudeExePath = r'C:\Users\frhae\.local\bin\claude.exe';
const workDir = r'D:\Users\frhae\gitProjects\NetVision';

void main() async {
  print('╔══════════════════════════════════════════════════════════════╗');
  print('║       FULL CLAUDE CLI DIAGNOSTIC - ALL APPROACHES           ║');
  print('╚══════════════════════════════════════════════════════════════╝\n');

  final results = <String, TestResult>{};

  // Test 1: Direct path to claude.exe
  results['1. claude.exe direct'] = await testProcess(
    name: 'claude.exe direct path',
    executable: claudeExePath,
    args: ['--version'],
  );

  // Test 2: "claude" via PATH
  results['2. claude via PATH'] = await testProcess(
    name: 'claude via PATH lookup',
    executable: 'claude',
    args: ['--version'],
  );

  // Test 3: cmd /c claude
  results['3. cmd /c claude'] = await testProcess(
    name: 'cmd /c claude --version',
    executable: 'cmd',
    args: ['/c', 'claude', '--version'],
  );

  // Test 4: cmd /c with full path
  results['4. cmd /c full path'] = await testProcess(
    name: 'cmd /c with full path',
    executable: 'cmd',
    args: ['/c', claudeExePath, '--version'],
  );

  // Test 5: Process.start with streams
  results['5. Process.start streams'] = await testProcessStart(
    name: 'Process.start with streams',
    executable: claudeExePath,
    args: ['--version'],
  );

  // Test 6: runInShell=true
  results['6. runInShell=true'] = await testProcess(
    name: 'runInShell=true',
    executable: claudeExePath,
    args: ['--version'],
    runInShell: true,
  );

  // Test 7: claude -p (non-interactive prompt)
  results['7. claude -p prompt'] = await testProcess(
    name: 'claude -p (non-interactive)',
    executable: claudeExePath,
    args: ['-p', 'say exactly: TEST_OK', '--no-input'],
    timeout: Duration(seconds: 90),
  );

  // Test 8: docker check
  results['8. docker available'] = await testDocker();

  // Test 9: node.exe (control - should work)
  results['9. node.exe (control)'] = await testProcess(
    name: 'node --version (control test)',
    executable: 'node',
    args: ['--version'],
  );

  // Test 10: Environment variables test
  results['10. with NO_COLOR env'] = await testProcess(
    name: 'claude with NO_COLOR=1',
    executable: claudeExePath,
    args: ['--version'],
    environment: {'NO_COLOR': '1', 'TERM': 'dumb'},
  );

  // Print summary
  print('\n');
  print('╔══════════════════════════════════════════════════════════════╗');
  print('║                      TEST SUMMARY                            ║');
  print('╠══════════════════════════════════════════════════════════════╣');

  int passed = 0;
  int failed = 0;

  for (final entry in results.entries) {
    final status = entry.value.success ? '✓ PASS' : '✗ FAIL';
    final exitCode = entry.value.exitCode != null ? ' (exit ${entry.value.exitCode})' : '';
    print('║ ${status.padRight(8)} │ ${entry.key.padRight(30)}$exitCode');
    if (entry.value.success) passed++; else failed++;
  }

  print('╠══════════════════════════════════════════════════════════════╣');
  print('║ Total: $passed passed, $failed failed                                     ║');
  print('╚══════════════════════════════════════════════════════════════╝');

  // Recommendations
  print('\n📋 RECOMMENDATIONS:\n');

  if (results['1. claude.exe direct']?.success == true) {
    print('✓ Direct claude.exe works - use Process.run for non-interactive');
  }

  if (results['5. Process.start streams']?.success == true) {
    print('✓ Process.start works - ClaudeProcessService viable for interactive');
  }

  if (results['7. claude -p prompt']?.success == true) {
    print('✓ claude -p works - can use prompt-based interaction with --resume');
  }

  print('\n⚠️  flutter_pty crashes in DEBUG mode on Windows');
  print('   Try: flutter run -d windows --release');
  print('   See: https://github.com/TerminalStudio/pty');
}

class TestResult {
  final bool success;
  final int? exitCode;
  final String output;
  final String error;
  final Duration duration;

  TestResult({
    required this.success,
    this.exitCode,
    this.output = '',
    this.error = '',
    this.duration = Duration.zero,
  });
}

Future<TestResult> testProcess({
  required String name,
  required String executable,
  required List<String> args,
  bool runInShell = false,
  Duration timeout = const Duration(seconds: 30),
  Map<String, String>? environment,
}) async {
  print('─────────────────────────────────────────────────────────────────');
  print('TEST: $name');
  print('CMD:  $executable ${args.join(' ')}');

  final stopwatch = Stopwatch()..start();

  try {
    final result = await Process.run(
      executable,
      args,
      workingDirectory: workDir,
      runInShell: runInShell,
      environment: environment,
    ).timeout(timeout);

    stopwatch.stop();

    final stdout = result.stdout.toString().trim();
    final stderr = result.stderr.toString().trim();

    print('EXIT: ${result.exitCode} (${stopwatch.elapsedMilliseconds}ms)');
    if (stdout.isNotEmpty) {
      print('OUT:  ${stdout.length > 100 ? '${stdout.substring(0, 100)}...' : stdout}');
    }
    if (stderr.isNotEmpty) {
      print('ERR:  ${stderr.length > 100 ? '${stderr.substring(0, 100)}...' : stderr}');
    }

    final success = result.exitCode == 0;
    print('RESULT: ${success ? '✓ PASSED' : '✗ FAILED'}');

    return TestResult(
      success: success,
      exitCode: result.exitCode,
      output: stdout,
      error: stderr,
      duration: stopwatch.elapsed,
    );
  } on ProcessException catch (e) {
    stopwatch.stop();
    print('EXCEPTION: ProcessException - ${e.message}');
    print('RESULT: ✗ FAILED');
    return TestResult(success: false, error: e.message);
  } on TimeoutException {
    stopwatch.stop();
    print('TIMEOUT: Command timed out after ${timeout.inSeconds}s');
    print('RESULT: ✗ FAILED (timeout)');
    return TestResult(success: false, error: 'Timeout');
  } catch (e) {
    stopwatch.stop();
    print('ERROR: $e');
    print('RESULT: ✗ FAILED');
    return TestResult(success: false, error: e.toString());
  }
}

Future<TestResult> testProcessStart({
  required String name,
  required String executable,
  required List<String> args,
}) async {
  print('─────────────────────────────────────────────────────────────────');
  print('TEST: $name (Process.start with streams)');
  print('CMD:  $executable ${args.join(' ')}');

  final stopwatch = Stopwatch()..start();

  try {
    final process = await Process.start(
      executable,
      args,
      workingDirectory: workDir,
      mode: ProcessStartMode.normal,
    );

    print('PID:  ${process.pid}');

    final stdout = await process.stdout.transform(utf8.decoder).join();
    final stderr = await process.stderr.transform(utf8.decoder).join();
    final exitCode = await process.exitCode;

    stopwatch.stop();

    print('EXIT: $exitCode (${stopwatch.elapsedMilliseconds}ms)');
    if (stdout.trim().isNotEmpty) {
      print('OUT:  ${stdout.trim()}');
    }
    if (stderr.trim().isNotEmpty) {
      print('ERR:  ${stderr.trim()}');
    }

    final success = exitCode == 0;
    print('RESULT: ${success ? '✓ PASSED' : '✗ FAILED'}');

    return TestResult(
      success: success,
      exitCode: exitCode,
      output: stdout,
      error: stderr,
      duration: stopwatch.elapsed,
    );
  } catch (e) {
    stopwatch.stop();
    print('ERROR: $e');
    print('RESULT: ✗ FAILED');
    return TestResult(success: false, error: e.toString());
  }
}

Future<TestResult> testDocker() async {
  print('─────────────────────────────────────────────────────────────────');
  print('TEST: Docker availability');

  try {
    // First check if docker is available
    final dockerCheck = await Process.run('docker', ['--version']);
    if (dockerCheck.exitCode != 0) {
      print('Docker not available');
      print('RESULT: ✗ SKIPPED (docker not installed)');
      return TestResult(success: false, error: 'Docker not installed');
    }

    print('Docker version: ${dockerCheck.stdout.toString().trim()}');

    // Check if there's a claude sandbox image
    final imagesResult = await Process.run('docker', ['images', '--format', '{{.Repository}}:{{.Tag}}']);
    final images = imagesResult.stdout.toString();

    if (images.contains('claude') || images.contains('sandbox')) {
      print('Found potential Claude/sandbox images');
      print('RESULT: ✓ PASSED (docker available, images found)');
      return TestResult(success: true, output: images);
    } else {
      print('No claude/sandbox images found');
      print('RESULT: ⚠ PARTIAL (docker ok, no claude image)');
      return TestResult(success: false, error: 'No claude image');
    }
  } catch (e) {
    print('ERROR: $e');
    print('RESULT: ✗ FAILED');
    return TestResult(success: false, error: e.toString());
  }
}
