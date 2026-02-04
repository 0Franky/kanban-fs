import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban_ai/models/terminal_config.dart';

void main() {
  group('ExecutionMode', () {
    test('contains all expected values', () {
      expect(ExecutionMode.values, contains(ExecutionMode.safe));
      expect(ExecutionMode.values, contains(ExecutionMode.yoloSandbox));
      expect(ExecutionMode.values, contains(ExecutionMode.yoloNative));
      expect(ExecutionMode.values.length, 3);
    });
  });

  group('NetworkMode', () {
    test('contains all expected values', () {
      expect(NetworkMode.values, contains(NetworkMode.none));
      expect(NetworkMode.values, contains(NetworkMode.host));
      expect(NetworkMode.values, contains(NetworkMode.bridge));
      expect(NetworkMode.values.length, 3);
    });
  });

  group('TerminalStatus', () {
    test('contains all expected values', () {
      expect(TerminalStatus.values, contains(TerminalStatus.idle));
      expect(TerminalStatus.values, contains(TerminalStatus.starting));
      expect(TerminalStatus.values, contains(TerminalStatus.running));
      expect(TerminalStatus.values, contains(TerminalStatus.completed));
      expect(TerminalStatus.values, contains(TerminalStatus.failed));
      expect(TerminalStatus.values, contains(TerminalStatus.killed));
      expect(TerminalStatus.values.length, 6);
    });
  });

  group('TerminalSessionType', () {
    test('contains all expected values', () {
      expect(TerminalSessionType.values, contains(TerminalSessionType.problemAnalysis));
      expect(TerminalSessionType.values, contains(TerminalSessionType.taskExecution));
      expect(TerminalSessionType.values, contains(TerminalSessionType.generic));
      expect(TerminalSessionType.values.length, 3);
    });
  });

  group('VolumeMount', () {
    test('creates with required fields', () {
      final mount = VolumeMount(
        hostPath: '/home/user/project',
        containerPath: '/workspace',
      );

      expect(mount.hostPath, '/home/user/project');
      expect(mount.containerPath, '/workspace');
      expect(mount.readOnly, false);
    });

    test('creates with readOnly flag', () {
      final mount = VolumeMount(
        hostPath: '/home/user/docs',
        containerPath: '/docs',
        readOnly: true,
      );

      expect(mount.readOnly, true);
    });

    test('serializes to JSON', () {
      final mount = VolumeMount(
        hostPath: '/host/path',
        containerPath: '/container/path',
        readOnly: true,
      );

      final json = mount.toJson();
      expect(json['hostPath'], '/host/path');
      expect(json['containerPath'], '/container/path');
      expect(json['readOnly'], true);
    });

    test('deserializes from JSON', () {
      final json = {
        'hostPath': '/host/path',
        'containerPath': '/container/path',
        'readOnly': false,
      };

      final mount = VolumeMount.fromJson(json);
      expect(mount.hostPath, '/host/path');
      expect(mount.containerPath, '/container/path');
      expect(mount.readOnly, false);
    });

    test('round-trip serialization works', () {
      final original = VolumeMount(
        hostPath: '/test/host',
        containerPath: '/test/container',
        readOnly: true,
      );

      final jsonString = jsonEncode(original.toJson());
      final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
      final restored = VolumeMount.fromJson(jsonMap);

      expect(restored, original);
    });
  });

  group('TerminalConfig', () {
    test('creates with required fields', () {
      final config = TerminalConfig(
        sessionId: 'test-session',
        workingDirectory: '/path/to/project',
      );

      expect(config.sessionId, 'test-session');
      expect(config.workingDirectory, '/path/to/project');
      expect(config.sessionType, TerminalSessionType.generic);
      expect(config.mode, ExecutionMode.safe);
      expect(config.useDocker, false);
      expect(config.columns, 120);
      expect(config.rows, 30);
    });

    test('creates with all fields', () {
      final config = TerminalConfig(
        sessionId: 'problem-P001',
        sessionType: TerminalSessionType.problemAnalysis,
        entityId: 'P001',
        workingDirectory: '/workspace',
        initialPrompt: 'Analyze this problem',
        mode: ExecutionMode.yoloSandbox,
        useDocker: true,
        dockerImage: 'anthropic/claude:latest',
        volumeMounts: [
          VolumeMount(hostPath: '/host', containerPath: '/container'),
        ],
        networkMode: NetworkMode.none,
        environment: {'API_KEY': 'secret'},
        mcpConfigPath: '/path/.mcp.json',
        timeoutSeconds: 3600,
        columns: 200,
        rows: 50,
        scrollbackLines: 5000,
      );

      expect(config.sessionId, 'problem-P001');
      expect(config.sessionType, TerminalSessionType.problemAnalysis);
      expect(config.entityId, 'P001');
      expect(config.initialPrompt, 'Analyze this problem');
      expect(config.mode, ExecutionMode.yoloSandbox);
      expect(config.useDocker, true);
      expect(config.dockerImage, 'anthropic/claude:latest');
      expect(config.volumeMounts.length, 1);
      expect(config.networkMode, NetworkMode.none);
      expect(config.environment['API_KEY'], 'secret');
      expect(config.mcpConfigPath, '/path/.mcp.json');
      expect(config.timeoutSeconds, 3600);
      expect(config.columns, 200);
      expect(config.rows, 50);
      expect(config.scrollbackLines, 5000);
    });

    test('serializes sessionType as snake_case', () {
      final config = TerminalConfig(
        sessionId: 'test',
        workingDirectory: '/test',
        sessionType: TerminalSessionType.problemAnalysis,
      );

      final json = config.toJson();
      expect(json['sessionType'], 'problem_analysis');
    });

    test('serializes mode as snake_case', () {
      final config = TerminalConfig(
        sessionId: 'test',
        workingDirectory: '/test',
        mode: ExecutionMode.yoloSandbox,
      );

      final json = config.toJson();
      expect(json['mode'], 'yolo_sandbox');
    });

    test('deserializes from JSON', () {
      final json = {
        'sessionId': 'task-T001',
        'sessionType': 'task_execution',
        'entityId': 'T001',
        'workingDirectory': '/workspace',
        'initialPrompt': 'Execute task',
        'mode': 'yolo_native',
        'useDocker': false,
        'volumeMounts': <Map<String, dynamic>>[],
        'networkMode': 'bridge',
        'environment': <String, String>{},
        'timeoutSeconds': 0,
        'columns': 120,
        'rows': 30,
        'scrollbackLines': 10000,
      };

      final config = TerminalConfig.fromJson(json);
      expect(config.sessionId, 'task-T001');
      expect(config.sessionType, TerminalSessionType.taskExecution);
      expect(config.entityId, 'T001');
      expect(config.mode, ExecutionMode.yoloNative);
    });

    test('round-trip serialization works', () {
      final original = TerminalConfig(
        sessionId: 'test-123',
        sessionType: TerminalSessionType.taskExecution,
        entityId: 'T123',
        workingDirectory: '/workspace/project',
        initialPrompt: 'Do something',
        mode: ExecutionMode.safe,
        useDocker: true,
        dockerImage: 'my-image:v1',
        volumeMounts: [
          VolumeMount(hostPath: '/h1', containerPath: '/c1'),
          VolumeMount(hostPath: '/h2', containerPath: '/c2', readOnly: true),
        ],
        networkMode: NetworkMode.host,
        environment: {'FOO': 'bar', 'BAZ': 'qux'},
        mcpConfigPath: '/config/.mcp.json',
        timeoutSeconds: 1800,
        columns: 150,
        rows: 40,
        scrollbackLines: 20000,
      );

      final jsonString = jsonEncode(original.toJson());
      final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
      final restored = TerminalConfig.fromJson(jsonMap);

      expect(restored, original);
    });

    test('supports copyWith', () {
      final original = TerminalConfig(
        sessionId: 'original',
        workingDirectory: '/original',
        mode: ExecutionMode.safe,
      );

      final modified = original.copyWith(
        sessionId: 'modified',
        mode: ExecutionMode.yoloSandbox,
      );

      expect(modified.sessionId, 'modified');
      expect(modified.workingDirectory, '/original');
      expect(modified.mode, ExecutionMode.yoloSandbox);
    });
  });

  group('TerminalSessionState', () {
    test('creates with required fields', () {
      final config = TerminalConfig(
        sessionId: 'test',
        workingDirectory: '/test',
      );

      final state = TerminalSessionState(config: config);

      expect(state.config, config);
      expect(state.status, TerminalStatus.idle);
      expect(state.exitCode, isNull);
      expect(state.errorMessage, isNull);
      expect(state.startedAt, isNull);
      expect(state.completedAt, isNull);
    });

    test('creates with all fields', () {
      final config = TerminalConfig(
        sessionId: 'test',
        workingDirectory: '/test',
      );

      final state = TerminalSessionState(
        config: config,
        status: TerminalStatus.completed,
        exitCode: 0,
        errorMessage: null,
        startedAt: '2026-01-20T10:00:00Z',
        completedAt: '2026-01-20T10:05:00Z',
      );

      expect(state.status, TerminalStatus.completed);
      expect(state.exitCode, 0);
      expect(state.startedAt, '2026-01-20T10:00:00Z');
      expect(state.completedAt, '2026-01-20T10:05:00Z');
    });

    test('creates failed state with error', () {
      final config = TerminalConfig(
        sessionId: 'test',
        workingDirectory: '/test',
      );

      final state = TerminalSessionState(
        config: config,
        status: TerminalStatus.failed,
        exitCode: 1,
        errorMessage: 'Process crashed',
        startedAt: '2026-01-20T10:00:00Z',
        completedAt: '2026-01-20T10:01:00Z',
      );

      expect(state.status, TerminalStatus.failed);
      expect(state.exitCode, 1);
      expect(state.errorMessage, 'Process crashed');
    });

    test('serializes status correctly', () {
      final config = TerminalConfig(
        sessionId: 'test',
        workingDirectory: '/test',
      );

      final state = TerminalSessionState(
        config: config,
        status: TerminalStatus.running,
      );

      final json = state.toJson();
      expect(json['status'], 'running');
    });

    test('deserializes from JSON', () {
      final json = {
        'config': {
          'sessionId': 'test',
          'workingDirectory': '/test',
          'sessionType': 'generic',
          'mode': 'safe',
          'useDocker': false,
          'volumeMounts': <Map<String, dynamic>>[],
          'networkMode': 'bridge',
          'environment': <String, String>{},
          'timeoutSeconds': 0,
          'columns': 120,
          'rows': 30,
          'scrollbackLines': 10000,
        },
        'status': 'completed',
        'exitCode': 0,
        'startedAt': '2026-01-20T10:00:00Z',
        'completedAt': '2026-01-20T10:05:00Z',
      };

      final state = TerminalSessionState.fromJson(json);
      expect(state.config.sessionId, 'test');
      expect(state.status, TerminalStatus.completed);
      expect(state.exitCode, 0);
    });

    test('round-trip serialization works', () {
      final config = TerminalConfig(
        sessionId: 'round-trip',
        workingDirectory: '/workspace',
        sessionType: TerminalSessionType.taskExecution,
        mode: ExecutionMode.yoloSandbox,
      );

      final original = TerminalSessionState(
        config: config,
        status: TerminalStatus.killed,
        exitCode: -1,
        errorMessage: 'User killed process',
        startedAt: '2026-01-20T10:00:00Z',
        completedAt: '2026-01-20T10:02:30Z',
      );

      final jsonString = jsonEncode(original.toJson());
      final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
      final restored = TerminalSessionState.fromJson(jsonMap);

      expect(restored, original);
    });

    test('supports copyWith', () {
      final config = TerminalConfig(
        sessionId: 'test',
        workingDirectory: '/test',
      );

      final original = TerminalSessionState(
        config: config,
        status: TerminalStatus.running,
        startedAt: '2026-01-20T10:00:00Z',
      );

      final modified = original.copyWith(
        status: TerminalStatus.completed,
        exitCode: 0,
        completedAt: '2026-01-20T10:05:00Z',
      );

      expect(modified.status, TerminalStatus.completed);
      expect(modified.exitCode, 0);
      expect(modified.startedAt, '2026-01-20T10:00:00Z');
      expect(modified.completedAt, '2026-01-20T10:05:00Z');
    });
  });

  group('TerminalConfigFactory', () {
    test('forProblemAnalysis creates correct config', () {
      final config = TerminalConfigFactory.forProblemAnalysis(
        problemId: 'P001',
        workingDirectory: '/workspace',
        prompt: 'Analyze this problem',
        mcpConfigPath: '/config/.mcp.json',
      );

      expect(config.sessionId, 'problem-P001');
      expect(config.sessionType, TerminalSessionType.problemAnalysis);
      expect(config.entityId, 'P001');
      expect(config.workingDirectory, '/workspace');
      expect(config.initialPrompt, 'Analyze this problem');
      expect(config.mcpConfigPath, '/config/.mcp.json');
      expect(config.mode, ExecutionMode.safe);
      expect(config.useDocker, false);
    });

    test('forTaskExecution creates safe mode config', () {
      final config = TerminalConfigFactory.forTaskExecution(
        taskId: 'T001',
        workingDirectory: '/workspace',
        prompt: 'Execute task',
        mcpConfigPath: '/config/.mcp.json',
      );

      expect(config.sessionId, 'task-T001');
      expect(config.sessionType, TerminalSessionType.taskExecution);
      expect(config.entityId, 'T001');
      expect(config.workingDirectory, '/workspace');
      expect(config.initialPrompt, 'Execute task');
      expect(config.mode, ExecutionMode.safe);
      expect(config.useDocker, false);
    });

    test('forTaskExecution creates yolo sandbox config', () {
      final config = TerminalConfigFactory.forTaskExecution(
        taskId: 'T002',
        workingDirectory: '/workspace',
        prompt: 'Execute in sandbox',
        yoloMode: true,
        useDocker: true,
      );

      expect(config.mode, ExecutionMode.yoloSandbox);
      expect(config.useDocker, true);
    });

    test('forTaskExecution creates yolo native config', () {
      final config = TerminalConfigFactory.forTaskExecution(
        taskId: 'T003',
        workingDirectory: '/workspace',
        prompt: 'Execute native yolo',
        yoloMode: true,
        useDocker: false,
      );

      expect(config.mode, ExecutionMode.yoloNative);
      expect(config.useDocker, false);
    });
  });
}
