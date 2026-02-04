// Standalone diagnostic script - run with: dart test/pty_diagnostic.dart
//
// IMPORTANT: flutter_pty crashes in DEBUG mode on Windows!
// Run with: flutter run --release
// See: https://github.com/TerminalStudio/pty (Windows JIT=Crash, AOT=Works)
//
import 'dart:convert';
import 'dart:io';

void main() async {
  print('=== PTY/Process Diagnostic for Claude ===');
  print('NOTE: flutter_pty crashes in DEBUG mode on Windows.');
  print('      Run app with: flutter run --release\n');

  final claudePath = 'C:\\Users\\frhae\\.local\\bin\\claude.exe';
  final workDir = 'D:\\Users\\frhae\\gitProjects\\NetVision';

  var passedTests = 0;
  var totalTests = 5;

  // Test 1: Process.run (simplest, no streams)
  print('--- TEST 1: Process.run (claude --version) ---');
  try {
    final result = await Process.run(claudePath, ['--version'], workingDirectory: workDir);
    print('Exit code: ${result.exitCode}');
    print('Stdout: ${result.stdout.toString().trim()}');
    if (result.stderr.toString().isNotEmpty) {
      print('Stderr: ${result.stderr.toString().trim()}');
    }
    if (result.exitCode == 0) passedTests++;
    print('TEST 1: ${result.exitCode == 0 ? "PASSED ✓" : "FAILED ✗"}\n');
  } catch (e) {
    print('TEST 1 EXCEPTION: $e\n');
  }

  // Test 2: Process.start with streams (closer to interactive)
  print('--- TEST 2: Process.start with streams (claude --version) ---');
  try {
    final process = await Process.start(
      claudePath,
      ['--version'],
      workingDirectory: workDir,
      mode: ProcessStartMode.normal,
    );
    print('PID: ${process.pid}');

    final stdout = await process.stdout.transform(utf8.decoder).join();
    final stderr = await process.stderr.transform(utf8.decoder).join();
    final exitCode = await process.exitCode;

    print('Exit code: $exitCode');
    print('Stdout: ${stdout.trim()}');
    if (stderr.isNotEmpty) print('Stderr: ${stderr.trim()}');
    if (exitCode == 0) passedTests++;
    print('TEST 2: ${exitCode == 0 ? "PASSED ✓" : "FAILED ✗"}\n');
  } catch (e) {
    print('TEST 2 EXCEPTION: $e\n');
  }

  // Test 3: Interactive mode with -p flag (key test for non-PTY approach)
  print('--- TEST 3: claude -p "say hi" --no-input (non-PTY interactive) ---');
  try {
    final result = await Process.run(
      claudePath,
      ['-p', 'respond with exactly: HELLO_TEST_OK', '--no-input'],
      workingDirectory: workDir,
    ).timeout(Duration(seconds: 60));
    print('Exit code: ${result.exitCode}');
    final output = result.stdout.toString().trim();
    print('Stdout (${output.length} chars): ${output.substring(0, output.length.clamp(0, 200))}...');
    if (result.stderr.toString().isNotEmpty) {
      print('Stderr: ${result.stderr.toString().trim()}');
    }
    if (result.exitCode == 0) passedTests++;
    print('TEST 3: ${result.exitCode == 0 ? "PASSED ✓" : "FAILED ✗"}\n');
  } catch (e) {
    print('TEST 3 EXCEPTION: $e\n');
  }

  // Test 4: Test with --resume for session continuity
  print('--- TEST 4: claude -p with --continue (session continuity) ---');
  try {
    final result = await Process.run(
      claudePath,
      ['-p', 'what is 2+2? answer with just the number', '--no-input', '--continue'],
      workingDirectory: workDir,
    ).timeout(Duration(seconds: 60));
    print('Exit code: ${result.exitCode}');
    final output = result.stdout.toString().trim();
    print('Stdout (${output.length} chars): ${output.substring(0, output.length.clamp(0, 200))}...');
    if (result.exitCode == 0) passedTests++;
    print('TEST 4: ${result.exitCode == 0 ? "PASSED ✓" : "FAILED ✗"}\n');
  } catch (e) {
    print('TEST 4 EXCEPTION: $e\n');
  }

  // Test 5: Check if runInShell helps (for PATH resolution)
  print('--- TEST 5: Process.run with runInShell=true ---');
  try {
    final result = await Process.run(
      claudePath,
      ['--version'],
      workingDirectory: workDir,
      runInShell: true,
    );
    print('Exit code: ${result.exitCode}');
    print('Stdout: ${result.stdout.toString().trim()}');
    if (result.exitCode == 0) passedTests++;
    print('TEST 5: ${result.exitCode == 0 ? "PASSED ✓" : "FAILED ✗"}\n');
  } catch (e) {
    print('TEST 5 EXCEPTION: $e\n');
  }

  print('=== Diagnostic Complete ===');
  print('Results: $passedTests/$totalTests tests passed');
  print('');
  print('RECOMMENDATIONS:');
  if (passedTests >= 3) {
    print('✓ Process.run/Process.start work - use ClaudeProcessService');
    print('  instead of flutter_pty for Windows compatibility');
  }
  print('✓ For PTY (full terminal): run in RELEASE mode (flutter run --release)');
}
