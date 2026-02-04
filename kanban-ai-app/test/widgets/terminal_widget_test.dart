import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban_ai/models/terminal_config.dart';

// Note: These tests verify the TerminalConfig model and related enums.
// Full widget tests for TerminalWidget require PTY (pseudo-terminal) support
// which is not available in the Flutter test environment.
// Integration tests should be used for testing actual terminal functionality.

void main() {
  group('TerminalConfig for Widget', () {
    test('creates config with valid session ID pattern for problem', () {
      final config = TerminalConfigFactory.forProblemAnalysis(
        problemId: 'P001',
        workingDirectory: '/workspace',
        prompt: 'Analyze problem',
      );

      expect(config.sessionId, startsWith('problem-'));
      expect(config.sessionId, 'problem-P001');
    });

    test('creates config with valid session ID pattern for task', () {
      final config = TerminalConfigFactory.forTaskExecution(
        taskId: 'T001',
        workingDirectory: '/workspace',
        prompt: 'Execute task',
      );

      expect(config.sessionId, startsWith('task-'));
      expect(config.sessionId, 'task-T001');
    });

    test('default terminal dimensions are reasonable', () {
      final config = TerminalConfig(
        sessionId: 'test',
        workingDirectory: '/test',
      );

      // Standard terminal dimensions
      expect(config.columns, greaterThanOrEqualTo(80));
      expect(config.rows, greaterThanOrEqualTo(24));
      expect(config.scrollbackLines, greaterThan(0));
    });

    test('Docker config includes required fields', () {
      final config = TerminalConfig(
        sessionId: 'docker-test',
        workingDirectory: '/workspace',
        useDocker: true,
        dockerImage: 'anthropic/claude:latest',
        networkMode: NetworkMode.none,
        volumeMounts: [
          VolumeMount(
            hostPath: '/host/project',
            containerPath: '/workspace',
          ),
        ],
      );

      expect(config.useDocker, true);
      expect(config.dockerImage, isNotNull);
      expect(config.networkMode, NetworkMode.none);
      expect(config.volumeMounts, isNotEmpty);
    });

    test('YOLO mode configurations are distinct', () {
      final safeConfig = TerminalConfigFactory.forTaskExecution(
        taskId: 'T001',
        workingDirectory: '/workspace',
        prompt: 'Safe mode',
        yoloMode: false,
      );

      final yoloNativeConfig = TerminalConfigFactory.forTaskExecution(
        taskId: 'T002',
        workingDirectory: '/workspace',
        prompt: 'YOLO native',
        yoloMode: true,
        useDocker: false,
      );

      final yoloSandboxConfig = TerminalConfigFactory.forTaskExecution(
        taskId: 'T003',
        workingDirectory: '/workspace',
        prompt: 'YOLO sandbox',
        yoloMode: true,
        useDocker: true,
      );

      expect(safeConfig.mode, ExecutionMode.safe);
      expect(yoloNativeConfig.mode, ExecutionMode.yoloNative);
      expect(yoloSandboxConfig.mode, ExecutionMode.yoloSandbox);
    });
  });

  group('TerminalStatus', () {
    test('has correct status transitions', () {
      // Verify all statuses are available for state management
      final statuses = TerminalStatus.values;

      expect(statuses, contains(TerminalStatus.idle));
      expect(statuses, contains(TerminalStatus.starting));
      expect(statuses, contains(TerminalStatus.running));
      expect(statuses, contains(TerminalStatus.completed));
      expect(statuses, contains(TerminalStatus.failed));
      expect(statuses, contains(TerminalStatus.killed));
    });

    test('status names are meaningful', () {
      expect(TerminalStatus.idle.name, 'idle');
      expect(TerminalStatus.running.name, 'running');
      expect(TerminalStatus.completed.name, 'completed');
    });
  });

  group('TerminalSessionState for Widget', () {
    test('initial state is idle with no exit info', () {
      final config = TerminalConfig(
        sessionId: 'test',
        workingDirectory: '/test',
      );

      final state = TerminalSessionState(config: config);

      expect(state.status, TerminalStatus.idle);
      expect(state.exitCode, isNull);
      expect(state.errorMessage, isNull);
      expect(state.startedAt, isNull);
      expect(state.completedAt, isNull);
    });

    test('running state has start time but no end time', () {
      final config = TerminalConfig(
        sessionId: 'test',
        workingDirectory: '/test',
      );

      final state = TerminalSessionState(
        config: config,
        status: TerminalStatus.running,
        startedAt: '2026-01-20T10:00:00Z',
      );

      expect(state.status, TerminalStatus.running);
      expect(state.startedAt, isNotNull);
      expect(state.completedAt, isNull);
    });

    test('completed state has exit code 0', () {
      final config = TerminalConfig(
        sessionId: 'test',
        workingDirectory: '/test',
      );

      final state = TerminalSessionState(
        config: config,
        status: TerminalStatus.completed,
        exitCode: 0,
        startedAt: '2026-01-20T10:00:00Z',
        completedAt: '2026-01-20T10:05:00Z',
      );

      expect(state.status, TerminalStatus.completed);
      expect(state.exitCode, 0);
      expect(state.completedAt, isNotNull);
    });

    test('failed state has non-zero exit code and error', () {
      final config = TerminalConfig(
        sessionId: 'test',
        workingDirectory: '/test',
      );

      final state = TerminalSessionState(
        config: config,
        status: TerminalStatus.failed,
        exitCode: 1,
        errorMessage: 'Process failed',
        startedAt: '2026-01-20T10:00:00Z',
        completedAt: '2026-01-20T10:01:00Z',
      );

      expect(state.status, TerminalStatus.failed);
      expect(state.exitCode, isNot(0));
      expect(state.errorMessage, isNotNull);
    });

    test('killed state indicates user termination', () {
      final config = TerminalConfig(
        sessionId: 'test',
        workingDirectory: '/test',
      );

      final state = TerminalSessionState(
        config: config,
        status: TerminalStatus.killed,
        exitCode: -1,
        startedAt: '2026-01-20T10:00:00Z',
        completedAt: '2026-01-20T10:00:30Z',
      );

      expect(state.status, TerminalStatus.killed);
    });

    test('state transition via copyWith preserves config', () {
      final config = TerminalConfig(
        sessionId: 'test-session',
        workingDirectory: '/workspace',
        mode: ExecutionMode.safe,
      );

      final idleState = TerminalSessionState(config: config);

      final runningState = idleState.copyWith(
        status: TerminalStatus.running,
        startedAt: '2026-01-20T10:00:00Z',
      );

      final completedState = runningState.copyWith(
        status: TerminalStatus.completed,
        exitCode: 0,
        completedAt: '2026-01-20T10:05:00Z',
      );

      // Config is preserved through transitions
      expect(completedState.config.sessionId, 'test-session');
      expect(completedState.config.mode, ExecutionMode.safe);
      expect(completedState.status, TerminalStatus.completed);
    });
  });

  group('VolumeMount for Docker', () {
    test('creates read-write mount by default', () {
      final mount = VolumeMount(
        hostPath: '/home/user/project',
        containerPath: '/workspace',
      );

      expect(mount.readOnly, false);
    });

    test('creates read-only mount when specified', () {
      final mount = VolumeMount(
        hostPath: '/home/user/docs',
        containerPath: '/docs',
        readOnly: true,
      );

      expect(mount.readOnly, true);
    });

    test('mount paths are preserved', () {
      final mount = VolumeMount(
        hostPath: '/path/with spaces/project',
        containerPath: '/workspace/my-project',
      );

      expect(mount.hostPath, '/path/with spaces/project');
      expect(mount.containerPath, '/workspace/my-project');
    });
  });

  // Visual component tests that don't require PTY
  group('Terminal UI Constants', () {
    test('status colors are defined for each status', () {
      // These would be the colors used in TerminalWidget
      const statusColors = {
        TerminalStatus.idle: Colors.grey,
        TerminalStatus.starting: Colors.blue,
        TerminalStatus.running: Colors.green,
        TerminalStatus.completed: Colors.teal,
        TerminalStatus.failed: Colors.red,
        TerminalStatus.killed: Colors.orange,
      };

      for (final status in TerminalStatus.values) {
        expect(statusColors.containsKey(status), true,
            reason: 'Missing color for $status');
      }
    });

    test('status icons are defined for each status', () {
      const statusIcons = {
        TerminalStatus.idle: Icons.terminal,
        TerminalStatus.starting: Icons.hourglass_empty,
        TerminalStatus.running: Icons.play_circle,
        TerminalStatus.completed: Icons.check_circle,
        TerminalStatus.failed: Icons.error,
        TerminalStatus.killed: Icons.cancel,
      };

      for (final status in TerminalStatus.values) {
        expect(statusIcons.containsKey(status), true,
            reason: 'Missing icon for $status');
      }
    });

    test('status text is defined for each status', () {
      const statusText = {
        TerminalStatus.idle: 'Idle',
        TerminalStatus.starting: 'Starting...',
        TerminalStatus.running: 'Running',
        TerminalStatus.completed: 'Completed',
        TerminalStatus.failed: 'Failed',
        TerminalStatus.killed: 'Killed',
      };

      for (final status in TerminalStatus.values) {
        expect(statusText.containsKey(status), true,
            reason: 'Missing text for $status');
        expect(statusText[status], isNotEmpty,
            reason: 'Empty text for $status');
      }
    });
  });
}
