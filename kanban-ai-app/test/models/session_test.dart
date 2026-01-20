import 'package:flutter_test/flutter_test.dart';
import 'package:kanban_ai/models/models.dart';

void main() {
  group('SessionEvent', () {
    test('creates with required fields', () {
      final event = SessionEvent(
        id: 'E001',
        timestamp: '2026-01-19T10:30:00Z',
        type: SessionEventType.contextGathered,
        description: 'Gathered 5 context files',
      );

      expect(event.id, 'E001');
      expect(event.timestamp, '2026-01-19T10:30:00Z');
      expect(event.type, SessionEventType.contextGathered);
      expect(event.description, 'Gathered 5 context files');
      expect(event.offsetSeconds, 0);
      expect(event.file, isNull);
      expect(event.diff, isNull);
    });

    test('creates with all fields', () {
      final event = SessionEvent(
        id: 'E002',
        timestamp: '2026-01-19T10:31:00Z',
        type: SessionEventType.fileModified,
        description: 'Modified auth service',
        offsetSeconds: 60,
        file: 'src/services/auth.service.ts',
        diff: '+const token = jwt.sign(...);',
        metadata: {'lines': 10},
      );

      expect(event.offsetSeconds, 60);
      expect(event.file, 'src/services/auth.service.ts');
      expect(event.diff, '+const token = jwt.sign(...);');
      expect(event.metadata?['lines'], 10);
    });

    test('serializes to JSON with snake_case type', () {
      final event = SessionEvent(
        id: 'E001',
        timestamp: '2026-01-19T10:30:00Z',
        type: SessionEventType.contextGathered,
        description: 'Test',
      );

      final json = event.toJson();
      expect(json['type'], 'context_gathered');
    });

    test('deserializes from JSON', () {
      final json = {
        'id': 'E001',
        'timestamp': '2026-01-19T10:30:00Z',
        'type': 'analysis_complete',
        'description': 'Analysis done',
        'offsetSeconds': 120,
      };

      final event = SessionEvent.fromJson(json);
      expect(event.type, SessionEventType.analysisComplete);
      expect(event.offsetSeconds, 120);
    });
  });

  group('SessionTestResults', () {
    test('creates with defaults', () {
      const results = SessionTestResults();

      expect(results.passed, 0);
      expect(results.failed, 0);
      expect(results.skipped, 0);
      expect(results.total, 0);
      expect(results.failedTests, isEmpty);
    });

    test('creates with values', () {
      const results = SessionTestResults(
        passed: 10,
        failed: 2,
        skipped: 1,
        total: 13,
        durationMs: 5000,
        failedTests: ['test1', 'test2'],
      );

      expect(results.passed, 10);
      expect(results.failed, 2);
      expect(results.total, 13);
      expect(results.durationMs, 5000);
      expect(results.failedTests.length, 2);
    });

    test('serializes to JSON', () {
      const results = SessionTestResults(passed: 5, total: 5);
      final json = results.toJson();
      expect(json['passed'], 5);
      expect(json['total'], 5);
    });

    test('deserializes from JSON', () {
      final json = {
        'passed': 8,
        'failed': 1,
        'total': 9,
        'durationMs': 3000,
        'failedTests': ['auth.test.ts'],
      };

      final results = SessionTestResults.fromJson(json);
      expect(results.passed, 8);
      expect(results.failed, 1);
      expect(results.failedTests, ['auth.test.ts']);
    });
  });

  group('SessionFileChange', () {
    test('creates with required fields', () {
      const change = SessionFileChange(
        path: 'src/auth.ts',
        action: 'modified',
      );

      expect(change.path, 'src/auth.ts');
      expect(change.action, 'modified');
      expect(change.linesAdded, 0);
      expect(change.linesRemoved, 0);
    });

    test('creates with all fields', () {
      const change = SessionFileChange(
        path: 'src/new-file.ts',
        action: 'created',
        linesAdded: 50,
        linesRemoved: 0,
        diff: '+export function newFunction() {}',
        before: null,
        after: 'export function newFunction() {}',
      );

      expect(change.linesAdded, 50);
      expect(change.diff, isNotNull);
      expect(change.after, isNotNull);
    });

    test('serializes to JSON', () {
      const change = SessionFileChange(
        path: 'test.ts',
        action: 'deleted',
        linesRemoved: 20,
      );

      final json = change.toJson();
      expect(json['path'], 'test.ts');
      expect(json['action'], 'deleted');
      expect(json['linesRemoved'], 20);
    });
  });

  group('TranscriptMessage', () {
    test('creates with required fields', () {
      const message = TranscriptMessage(
        id: 'M001',
        timestamp: '2026-01-19T10:30:00Z',
        role: 'assistant',
        content: 'I will help you fix this bug.',
      );

      expect(message.id, 'M001');
      expect(message.role, 'assistant');
      expect(message.content, 'I will help you fix this bug.');
      expect(message.toolCalls, isEmpty);
    });

    test('creates with tool calls', () {
      const message = TranscriptMessage(
        id: 'M002',
        timestamp: '2026-01-19T10:31:00Z',
        role: 'assistant',
        content: 'Let me read the file.',
        toolCalls: ['Read', 'Grep'],
      );

      expect(message.toolCalls.length, 2);
      expect(message.toolCalls.first, 'Read');
    });

    test('serializes to JSON', () {
      const message = TranscriptMessage(
        id: 'M001',
        timestamp: '2026-01-19T10:30:00Z',
        role: 'user',
        content: 'Fix the auth bug',
      );

      final json = message.toJson();
      expect(json['role'], 'user');
      expect(json['content'], 'Fix the auth bug');
    });
  });

  group('Session', () {
    test('creates with required fields', () {
      const session = Session(
        id: 'S001',
        taskId: 'T001',
        title: 'Fix auth token refresh',
        startedAt: '2026-01-19T10:30:00Z',
      );

      expect(session.id, 'S001');
      expect(session.taskId, 'T001');
      expect(session.title, 'Fix auth token refresh');
      expect(session.status, SessionStatus.recording);
      expect(session.agent, 'claude-code');
      expect(session.events, isEmpty);
      expect(session.transcript, isEmpty);
      expect(session.fileChanges, isEmpty);
    });

    test('creates with all fields', () {
      final session = Session(
        id: 'S002',
        taskId: 'T002',
        problemId: 'P001',
        issueId: 'I001',
        title: 'Implement feature',
        status: SessionStatus.completed,
        startedAt: '2026-01-19T10:00:00Z',
        completedAt: '2026-01-19T10:30:00Z',
        durationSeconds: 1800,
        agent: 'claude-code',
        events: [
          const SessionEvent(
            id: 'E001',
            timestamp: '2026-01-19T10:00:00Z',
            type: SessionEventType.contextGathered,
            description: 'Gathered context',
          ),
        ],
        transcript: [
          const TranscriptMessage(
            id: 'M001',
            timestamp: '2026-01-19T10:00:00Z',
            role: 'user',
            content: 'Start',
          ),
        ],
        fileChanges: [
          const SessionFileChange(
            path: 'test.ts',
            action: 'modified',
          ),
        ],
        testResults: const SessionTestResults(passed: 5, total: 5),
        filesGathered: ['file1.ts', 'file2.ts'],
        summary: 'Successfully implemented the feature',
      );

      expect(session.status, SessionStatus.completed);
      expect(session.durationSeconds, 1800);
      expect(session.events.length, 1);
      expect(session.transcript.length, 1);
      expect(session.fileChanges.length, 1);
      expect(session.testResults?.passed, 5);
      expect(session.filesGathered.length, 2);
      expect(session.summary, isNotNull);
    });

    test('serializes status as snake_case', () {
      const session = Session(
        id: 'S001',
        taskId: 'T001',
        title: 'Test',
        startedAt: '2026-01-19T10:00:00Z',
        status: SessionStatus.recording,
      );

      final json = session.toJson();
      expect(json['status'], 'recording');
    });

    test('deserializes from JSON', () {
      final json = {
        'id': 'S001',
        'taskId': 'T001',
        'title': 'Test session',
        'status': 'completed',
        'startedAt': '2026-01-19T10:00:00Z',
        'completedAt': '2026-01-19T10:30:00Z',
        'durationSeconds': 1800,
        'agent': 'claude-code',
        'events': [],
        'transcript': [],
        'fileChanges': [],
        'filesGathered': [],
      };

      final session = Session.fromJson(json);
      expect(session.id, 'S001');
      expect(session.status, SessionStatus.completed);
      expect(session.durationSeconds, 1800);
    });

    test('supports copyWith', () {
      const session = Session(
        id: 'S001',
        taskId: 'T001',
        title: 'Original',
        startedAt: '2026-01-19T10:00:00Z',
      );

      final updated = session.copyWith(
        status: SessionStatus.completed,
        completedAt: '2026-01-19T10:30:00Z',
        durationSeconds: 1800,
      );

      expect(updated.id, 'S001');
      expect(updated.status, SessionStatus.completed);
      expect(updated.durationSeconds, 1800);
    });
  });

  group('SessionStatus enum', () {
    test('contains all expected values', () {
      expect(SessionStatus.values, contains(SessionStatus.recording));
      expect(SessionStatus.values, contains(SessionStatus.completed));
      expect(SessionStatus.values, contains(SessionStatus.failed));
      expect(SessionStatus.values, contains(SessionStatus.cancelled));
      expect(SessionStatus.values.length, 4);
    });
  });

  group('SessionEventType enum', () {
    test('contains all expected values', () {
      expect(SessionEventType.values, contains(SessionEventType.contextGathered));
      expect(SessionEventType.values, contains(SessionEventType.analysisStarted));
      expect(SessionEventType.values, contains(SessionEventType.analysisComplete));
      expect(SessionEventType.values, contains(SessionEventType.solutionProposed));
      expect(SessionEventType.values, contains(SessionEventType.codeGenerated));
      expect(SessionEventType.values, contains(SessionEventType.fileModified));
      expect(SessionEventType.values, contains(SessionEventType.fileCreated));
      expect(SessionEventType.values, contains(SessionEventType.fileDeleted));
      expect(SessionEventType.values, contains(SessionEventType.testsStarted));
      expect(SessionEventType.values, contains(SessionEventType.testsCompleted));
      expect(SessionEventType.values, contains(SessionEventType.fixApplied));
      expect(SessionEventType.values, contains(SessionEventType.errorOccurred));
      expect(SessionEventType.values, contains(SessionEventType.checkpointReached));
      expect(SessionEventType.values, contains(SessionEventType.userInput));
      expect(SessionEventType.values, contains(SessionEventType.agentMessage));
      expect(SessionEventType.values.length, 15);
    });
  });
}
