import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban_ai/models/models.dart';
import 'package:kanban_ai/services/session_export_service.dart';

void main() {
  late SessionExportService service;

  setUp(() {
    service = SessionExportService();
  });

  group('SessionExportService', () {
    group('exportToMarkdown', () {
      test('should export minimal session to markdown', () {
        const session = Session(
          id: 'S001',
          taskId: 'T001',
          issueId: 'I001',
          problemId: 'P001',
          title: 'Test Session',
          status: SessionStatus.completed,
          startedAt: '2026-01-19T10:00:00Z',
          completedAt: '2026-01-19T10:30:00Z',
          transcript: [],
          fileChanges: [],
        );

        final markdown = service.exportToMarkdown(session);

        expect(markdown, contains('# Session: Test Session'));
        expect(markdown, contains('S001'));
        expect(markdown, contains('Completed'));
        expect(markdown, contains('T001'));
        expect(markdown, contains('I001'));
        expect(markdown, contains('P001'));
      });

      test('should export session with test results', () {
        const session = Session(
          id: 'S002',
          taskId: 'T002',
          issueId: 'I002',
          problemId: 'P002',
          title: 'Session with Tests',
          status: SessionStatus.completed,
          startedAt: '2026-01-19T10:00:00Z',
          testResults: SessionTestResults(passed: 10, failed: 2, total: 12),
          transcript: [],
          fileChanges: [],
        );

        final markdown = service.exportToMarkdown(session);

        expect(markdown, contains('Test Results'));
        expect(markdown, contains('10'));
        expect(markdown, contains('2'));
        expect(markdown, contains('12'));
      });

      test('should export session with transcript', () {
        const session = Session(
          id: 'S003',
          taskId: 'T003',
          issueId: 'I003',
          problemId: 'P003',
          title: 'Session with Transcript',
          status: SessionStatus.completed,
          startedAt: '2026-01-19T10:00:00Z',
          transcript: [
            TranscriptMessage(
              id: 'msg1',
              timestamp: '2026-01-19T10:00:00Z',
              role: 'assistant',
              content: 'Starting task...',
            ),
            TranscriptMessage(
              id: 'msg2',
              timestamp: '2026-01-19T10:05:00Z',
              role: 'system',
              content: 'File read successfully',
            ),
          ],
          fileChanges: [],
        );

        final markdown = service.exportToMarkdown(session);

        expect(markdown, contains('Transcript'));
        expect(markdown, contains('ASSISTANT'));
        expect(markdown, contains('Starting task...'));
        expect(markdown, contains('SYSTEM'));
        expect(markdown, contains('File read successfully'));
      });

      test('should export session with file changes', () {
        const session = Session(
          id: 'S004',
          taskId: 'T004',
          issueId: 'I004',
          problemId: 'P004',
          title: 'Session with File Changes',
          status: SessionStatus.completed,
          startedAt: '2026-01-19T10:00:00Z',
          transcript: [],
          fileChanges: [
            SessionFileChange(
              path: 'src/auth.ts',
              action: 'modified',
              linesAdded: 15,
              linesRemoved: 3,
            ),
            SessionFileChange(
              path: 'src/types.ts',
              action: 'created',
              linesAdded: 50,
            ),
          ],
        );

        final markdown = service.exportToMarkdown(session);

        expect(markdown, contains('File Changes'));
        expect(markdown, contains('src/auth.ts'));
        expect(markdown, contains('MODIFIED'));
        expect(markdown, contains('+15'));
        expect(markdown, contains('-3'));
        expect(markdown, contains('src/types.ts'));
        expect(markdown, contains('CREATED'));
      });

      test('should include duration when specified', () {
        const session = Session(
          id: 'S005',
          taskId: 'T005',
          issueId: 'I005',
          problemId: 'P005',
          title: 'Duration Test',
          status: SessionStatus.completed,
          startedAt: '2026-01-19T10:00:00Z',
          completedAt: '2026-01-19T10:45:30Z',
          durationSeconds: 2730, // 45 minutes 30 seconds
          transcript: [],
          fileChanges: [],
        );

        final markdown = service.exportToMarkdown(session);

        // Should contain duration when durationSeconds is set
        expect(markdown, contains('Duration'));
        expect(markdown, contains('45m'));
      });

      test('should handle empty transcript gracefully', () {
        const session = Session(
          id: 'S006',
          taskId: 'T006',
          issueId: 'I006',
          problemId: 'P006',
          title: 'Empty Transcript',
          status: SessionStatus.completed,
          startedAt: '2026-01-19T10:00:00Z',
          transcript: [],
          fileChanges: [],
        );

        final markdown = service.exportToMarkdown(session);

        expect(markdown, isNotEmpty);
        expect(markdown, contains('Empty Transcript'));
        // Should not have Transcript section when empty
        expect(markdown.contains('## Transcript'), isFalse);
      });

      test('should escape special markdown characters in content', () {
        const session = Session(
          id: 'S007',
          taskId: 'T007',
          issueId: 'I007',
          problemId: 'P007',
          title: 'Special *chars* and _markdown_',
          status: SessionStatus.completed,
          startedAt: '2026-01-19T10:00:00Z',
          transcript: [
            TranscriptMessage(
              id: 'msg1',
              timestamp: '2026-01-19T10:00:00Z',
              role: 'assistant',
              content: 'Code: `const x = 1;` and **bold**',
            ),
          ],
          fileChanges: [],
        );

        final markdown = service.exportToMarkdown(session);

        // Should produce valid markdown without breaking
        expect(markdown, isNotEmpty);
        expect(markdown, contains('Special'));
      });
    });

    group('saveMarkdownToFile', () {
      test('should save markdown to file', () async {
        const session = Session(
          id: 'S008',
          taskId: 'T008',
          issueId: 'I008',
          problemId: 'P008',
          title: 'Save Test',
          status: SessionStatus.completed,
          startedAt: '2026-01-19T10:00:00Z',
          transcript: [],
          fileChanges: [],
        );

        // Create a temp directory for the test
        final tempDir = await Directory.systemTemp.createTemp('kanban_test_');

        try {
          final filePath = await service.saveMarkdownToFile(
            session,
            tempDir.path,
          );

          expect(filePath, isNotEmpty);
          expect(filePath, endsWith('.md'));
          expect(File(filePath).existsSync(), isTrue);

          final content = await File(filePath).readAsString();
          expect(content, contains('Save Test'));
        } finally {
          // Cleanup
          await tempDir.delete(recursive: true);
        }
      });

      test('should create file with sanitized name', () async {
        const session = Session(
          id: 'S009',
          taskId: 'T009',
          issueId: 'I009',
          problemId: 'P009',
          title: 'Title with /slashes\\ and:colons?',
          status: SessionStatus.completed,
          startedAt: '2026-01-19T10:00:00Z',
          transcript: [],
          fileChanges: [],
        );

        final tempDir = await Directory.systemTemp.createTemp('kanban_test_');

        try {
          final filePath = await service.saveMarkdownToFile(
            session,
            tempDir.path,
          );

          // File should be created successfully
          expect(File(filePath).existsSync(), isTrue);

          // The filename part (not the full path) should not contain problematic chars
          final filename = filePath.split(Platform.pathSeparator).last;
          expect(filename, isNot(contains('?')));
          expect(filename.endsWith('.md'), isTrue);
        } finally {
          await tempDir.delete(recursive: true);
        }
      });
    });
  });
}
