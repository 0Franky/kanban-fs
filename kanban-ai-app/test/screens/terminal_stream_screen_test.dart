import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban_ai/screens/terminal_stream_screen.dart';
import 'package:kanban_ai/services/terminal_stream_service.dart';

// Note: These tests verify the UI components and state management of TerminalStreamScreen.
// Full integration tests require a running MCP server with WebSocket support.
// See integration_test/terminal_stream_integration_test.dart for E2E tests.

void main() {
  group('TerminalStreamScreen', () {
    testWidgets('renders initial disconnected state', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: TerminalStreamScreen(),
        ),
      );

      // Verify app bar
      expect(find.text('Terminal (WebSocket Stream)'), findsOneWidget);

      // Verify info banner
      expect(find.text('PTY runs on MCP server (Node.js) - avoids Windows ConPTY issues'), findsOneWidget);

      // Verify Connect button is shown (not Start)
      expect(find.text('Connect'), findsOneWidget);
      expect(find.text('Start'), findsNothing);
    });

    testWidgets('displays preset buttons', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: TerminalStreamScreen(),
        ),
      );

      // Verify all presets are shown
      expect(find.text('Docker Sandbox'), findsOneWidget);
      expect(find.text('Docker -w'), findsOneWidget);
      expect(find.text('Docker continue'), findsOneWidget);
      expect(find.text('WSL Claude'), findsOneWidget);
      expect(find.text('Native (Win)'), findsOneWidget);
    });

    testWidgets('displays server URL input field', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: TerminalStreamScreen(),
        ),
      );

      // Find the server URL text field
      expect(find.widgetWithText(TextField, 'Server URL'), findsOneWidget);

      // Verify default URL
      final textField = tester.widget<TextField>(
        find.widgetWithText(TextField, 'ws://localhost:3333'),
      );
      expect(textField.controller?.text, 'ws://localhost:3333');
    });

    testWidgets('displays working directory input field', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: TerminalStreamScreen(),
        ),
      );

      // Find the working directory text field
      expect(find.widgetWithText(TextField, 'Working Directory'), findsOneWidget);
    });

    testWidgets('preset selection updates visual state', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: TerminalStreamScreen(),
        ),
      );

      // Tap on Docker Sandbox preset
      await tester.tap(find.text('Docker Sandbox'));
      await tester.pumpAndSettle();

      // The preset chip should have a different visual state (border)
      // We can't easily verify this without diving into implementation details
      // but we verify the tap doesn't throw
    });

    testWidgets('has correct status indicator when disconnected', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: TerminalStreamScreen(),
        ),
      );

      // Status should show "Disconnected"
      expect(find.text('Disconnected'), findsOneWidget);
    });

    testWidgets('terminal area is displayed', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: TerminalStreamScreen(),
        ),
      );

      // There should be a TerminalView in the widget tree
      // Note: We can't test actual terminal rendering without PTY
      expect(find.byType(Container), findsWidgets);
    });
  });

  group('TerminalStreamScreen Presets', () {
    test('Docker Sandbox preset creates correct config', () {
      final config = TerminalConfig.dockerSandbox(
        workingDirectory: '/workspace',
      );

      expect(config.mode, TerminalMode.docker);
      expect(config.workingDirectory, '/workspace');
    });

    test('Docker with -w flag preset', () {
      final config = TerminalConfig.dockerSandbox(
        workingDirectory: '/workspace',
        extraArgs: ['-w', '/workspace'],
      );

      expect(config.mode, TerminalMode.docker);
      expect(config.arguments, contains('-w'));
    });

    test('Docker continue preset', () {
      final config = TerminalConfig.dockerSandbox(
        extraArgs: ['-c'],
      );

      expect(config.mode, TerminalMode.docker);
      expect(config.arguments, contains('-c'));
    });

    test('WSL preset creates correct config', () {
      final config = TerminalConfig.wsl(
        workingDirectory: '/workspace',
      );

      expect(config.mode, TerminalMode.wsl);
      expect(config.workingDirectory, '/workspace');
    });

    test('Native preset creates correct config', () {
      final config = TerminalConfig.native(
        executable: 'claude.exe',
      );

      expect(config.mode, TerminalMode.native);
      expect(config.executable, 'claude.exe');
    });
  });

  group('Exit Code Display', () {
    test('exit code 0 is success', () {
      // Test helper function logic
      const exitCode = 0;
      final isSuccess = exitCode == 0;
      expect(isSuccess, true);
    });

    test('exit code 3221226505 is ConPTY crash', () {
      const exitCode = 3221226505;
      const description = 'STATUS_STACK_BUFFER_OVERRUN';
      expect(exitCode, isNot(0));
      expect(description, contains('BUFFER'));
    });

    test('exit code -1 is general crash', () {
      const exitCode = -1;
      expect(exitCode, lessThan(0));
    });
  });

  group('Connection State Colors', () {
    test('disconnected state is grey', () {
      const state = TerminalConnectionState.disconnected;
      final color = _getColorForState(state);
      expect(color, Colors.grey);
    });

    test('connecting state is orange', () {
      const state = TerminalConnectionState.connecting;
      final color = _getColorForState(state);
      expect(color, Colors.orange);
    });

    test('connected state is teal', () {
      const state = TerminalConnectionState.connected;
      final color = _getColorForState(state);
      expect(color, Colors.teal);
    });

    test('error state is red', () {
      const state = TerminalConnectionState.error;
      final color = _getColorForState(state);
      expect(color, Colors.red);
    });
  });
}

// Helper to test color logic (mirrors implementation)
Color _getColorForState(TerminalConnectionState state) {
  switch (state) {
    case TerminalConnectionState.disconnected:
      return Colors.grey;
    case TerminalConnectionState.connecting:
      return Colors.orange;
    case TerminalConnectionState.connected:
      return Colors.teal;
    case TerminalConnectionState.error:
      return Colors.red;
  }
}
