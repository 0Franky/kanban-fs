import 'dart:async';
import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban_ai/services/terminal_stream_service.dart';

void main() {
  group('TerminalConfig', () {
    test('toJson includes all required fields', () {
      const config = TerminalConfig(
        mode: TerminalMode.docker,
        workingDirectory: '/workspace',
        cols: 120,
        rows: 24,
      );

      final json = config.toJson();

      expect(json['mode'], 'docker');
      expect(json['workingDirectory'], '/workspace');
      expect(json['cols'], 120);
      expect(json['rows'], 24);
    });

    test('toJson excludes null optional fields', () {
      const config = TerminalConfig(
        mode: TerminalMode.native,
      );

      final json = config.toJson();

      expect(json['mode'], 'native');
      expect(json.containsKey('executable'), false);
      expect(json.containsKey('arguments'), false);
      expect(json.containsKey('workingDirectory'), false);
    });

    test('toJson includes optional fields when set', () {
      const config = TerminalConfig(
        mode: TerminalMode.native,
        executable: '/usr/bin/claude',
        arguments: ['--verbose'],
        environment: {'TERM': 'xterm'},
      );

      final json = config.toJson();

      expect(json['executable'], '/usr/bin/claude');
      expect(json['arguments'], ['--verbose']);
      expect(json['environment'], {'TERM': 'xterm'});
    });

    test('dockerSandbox factory creates correct config', () {
      final config = TerminalConfig.dockerSandbox(
        workingDirectory: '/workspace',
        extraArgs: ['-c'],
      );

      expect(config.mode, TerminalMode.docker);
      expect(config.workingDirectory, '/workspace');
      expect(config.arguments, ['-c']);
    });

    test('wsl factory creates correct config', () {
      final config = TerminalConfig.wsl(
        workingDirectory: '/home/user',
      );

      expect(config.mode, TerminalMode.wsl);
      expect(config.workingDirectory, '/home/user');
    });

    test('native factory creates correct config', () {
      final config = TerminalConfig.native(
        executable: '/usr/bin/claude',
        extraArgs: ['--help'],
      );

      expect(config.mode, TerminalMode.native);
      expect(config.executable, '/usr/bin/claude');
      expect(config.arguments, ['--help']);
    });
  });

  group('TerminalSession', () {
    test('fromJson parses session correctly', () {
      final json = {
        'id': 'session-123',
        'pid': 1234,
        'mode': 'docker',
        'startedAt': '2025-01-27T10:00:00.000Z',
        'config': {
          'mode': 'docker',
          'cols': 120,
          'rows': 24,
        },
      };

      final session = TerminalSession.fromJson(json);

      expect(session.id, 'session-123');
      expect(session.pid, 1234);
      expect(session.mode, TerminalMode.docker);
      expect(session.config.mode, TerminalMode.docker);
      expect(session.config.cols, 120);
      expect(session.config.rows, 24);
    });

    test('fromJson handles optional fields', () {
      final json = {
        'id': 'session-456',
        'pid': 5678,
        'mode': 'native',
        'startedAt': '2025-01-27T10:00:00.000Z',
        'config': {
          'mode': 'native',
          'executable': '/usr/bin/claude',
          'arguments': ['--verbose'],
          'workingDirectory': '/workspace',
          'cols': 80,
          'rows': 40,
        },
      };

      final session = TerminalSession.fromJson(json);

      expect(session.config.executable, '/usr/bin/claude');
      expect(session.config.arguments, ['--verbose']);
      expect(session.config.workingDirectory, '/workspace');
    });

    test('fromJson handles unknown mode gracefully', () {
      final json = {
        'id': 'session-789',
        'pid': 9012,
        'mode': 'unknown_mode',
        'startedAt': '2025-01-27T10:00:00.000Z',
        'config': {
          'mode': 'unknown_mode',
        },
      };

      final session = TerminalSession.fromJson(json);

      // Should default to native
      expect(session.mode, TerminalMode.native);
    });
  });

  group('Terminal Events', () {
    test('TerminalOutputEvent has correct properties', () {
      final event = TerminalOutputEvent(
        sessionId: 'session-123',
        data: 'Hello World',
        timestamp: DateTime.now(),
      );

      expect(event.type, TerminalEventType.output);
      expect(event.sessionId, 'session-123');
      expect(event.data, 'Hello World');
    });

    test('TerminalStartedEvent has correct properties', () {
      final session = TerminalSession(
        id: 'session-123',
        pid: 1234,
        mode: TerminalMode.docker,
        startedAt: DateTime.now(),
        config: const TerminalConfig(mode: TerminalMode.docker),
      );

      final event = TerminalStartedEvent(
        session: session,
        timestamp: DateTime.now(),
      );

      expect(event.type, TerminalEventType.started);
      expect(event.sessionId, 'session-123');
      expect(event.session.pid, 1234);
    });

    test('TerminalExitEvent has correct properties', () {
      final event = TerminalExitEvent(
        sessionId: 'session-123',
        exitCode: 0,
        timestamp: DateTime.now(),
      );

      expect(event.type, TerminalEventType.exit);
      expect(event.sessionId, 'session-123');
      expect(event.exitCode, 0);
    });

    test('TerminalErrorEvent has correct properties', () {
      final event = TerminalErrorEvent(
        sessionId: 'session-123',
        error: 'Connection failed',
        code: 'CONNECTION_FAILED',
        timestamp: DateTime.now(),
      );

      expect(event.type, TerminalEventType.error);
      expect(event.sessionId, 'session-123');
      expect(event.error, 'Connection failed');
      expect(event.code, 'CONNECTION_FAILED');
    });

    test('TerminalErrorEvent allows null sessionId', () {
      final event = TerminalErrorEvent(
        error: 'Server unavailable',
        timestamp: DateTime.now(),
      );

      expect(event.sessionId, isNull);
    });
  });

  group('TerminalStreamService', () {
    test('initial state is disconnected', () {
      final service = TerminalStreamService(baseUrl: 'ws://localhost:3333');

      expect(service.currentConnectionState, TerminalConnectionState.disconnected);
      expect(service.isConnected, false);
      expect(service.currentSessionId, isNull);
      expect(service.currentSession, isNull);
    });

    test('events stream is broadcast', () {
      final service = TerminalStreamService(baseUrl: 'ws://localhost:3333');

      // Multiple listeners should be allowed
      final subscription1 = service.events.listen((_) {});
      final subscription2 = service.events.listen((_) {});

      // Should not throw
      expect(subscription1, isNotNull);
      expect(subscription2, isNotNull);

      subscription1.cancel();
      subscription2.cancel();
      service.dispose();
    });

    test('connectionState stream is broadcast', () {
      final service = TerminalStreamService(baseUrl: 'ws://localhost:3333');

      // Multiple listeners should be allowed
      final subscription1 = service.connectionState.listen((_) {});
      final subscription2 = service.connectionState.listen((_) {});

      expect(subscription1, isNotNull);
      expect(subscription2, isNotNull);

      subscription1.cancel();
      subscription2.cancel();
      service.dispose();
    });

    test('write does nothing when not connected', () {
      final service = TerminalStreamService(baseUrl: 'ws://localhost:3333');

      // Should not throw
      service.write('test');

      service.dispose();
    });

    test('resize does nothing when not connected', () {
      final service = TerminalStreamService(baseUrl: 'ws://localhost:3333');

      // Should not throw
      service.resize(120, 40);

      service.dispose();
    });

    test('kill does nothing when not connected', () {
      final service = TerminalStreamService(baseUrl: 'ws://localhost:3333');

      // Should not throw
      service.kill();

      service.dispose();
    });

    test('startSession throws when not connected', () async {
      final service = TerminalStreamService(baseUrl: 'ws://localhost:3333');

      expect(
        () => service.startSession(const TerminalConfig(mode: TerminalMode.docker)),
        throwsA(isA<TerminalServiceException>()),
      );

      service.dispose();
    });
  });

  group('TerminalServiceException', () {
    test('toString includes message', () {
      final exception = TerminalServiceException('Test error');

      expect(exception.toString(), 'TerminalServiceException: Test error');
      expect(exception.message, 'Test error');
    });
  });

  group('TerminalMode', () {
    test('enum has all expected values', () {
      expect(TerminalMode.values, hasLength(3));
      expect(TerminalMode.values, contains(TerminalMode.native));
      expect(TerminalMode.values, contains(TerminalMode.docker));
      expect(TerminalMode.values, contains(TerminalMode.wsl));
    });

    test('enum names are lowercase', () {
      expect(TerminalMode.native.name, 'native');
      expect(TerminalMode.docker.name, 'docker');
      expect(TerminalMode.wsl.name, 'wsl');
    });
  });

  group('TerminalConnectionState', () {
    test('enum has all expected values', () {
      expect(TerminalConnectionState.values, hasLength(4));
      expect(TerminalConnectionState.values, contains(TerminalConnectionState.disconnected));
      expect(TerminalConnectionState.values, contains(TerminalConnectionState.connecting));
      expect(TerminalConnectionState.values, contains(TerminalConnectionState.connected));
      expect(TerminalConnectionState.values, contains(TerminalConnectionState.error));
    });
  });
}
