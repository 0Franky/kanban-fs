import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kanban_ai/screens/sessions/sessions_list_screen.dart';
import 'package:kanban_ai/screens/sessions/session_detail_screen.dart';
import 'package:kanban_ai/models/models.dart';
import 'package:kanban_ai/providers/storage_provider.dart';
import 'package:kanban_ai/theme/app_theme.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;

  // Helper to create test sessions
  Session createTestSession({
    String id = 'S001',
    String taskId = 'T001',
    String title = 'Test Session',
    SessionStatus status = SessionStatus.completed,
    int? durationSeconds = 120,
    List<SessionEvent>? events,
    List<TranscriptMessage>? transcript,
    List<SessionFileChange>? fileChanges,
    SessionTestResults? testResults,
    String? summary,
  }) {
    return Session(
      id: id,
      taskId: taskId,
      title: title,
      status: status,
      startedAt: '2026-01-19T10:00:00Z',
      completedAt: '2026-01-19T10:02:00Z',
      durationSeconds: durationSeconds,
      events: events ?? [],
      transcript: transcript ?? [],
      fileChanges: fileChanges ?? [],
      testResults: testResults,
      summary: summary,
    );
  }

  Widget createSessionsListWidget({List<Session>? sessions}) {
    return ProviderScope(
      overrides: [
        sessionsProvider.overrideWith((ref) async => sessions ?? []),
      ],
      child: MaterialApp(
        theme: AppTheme.darkTheme,
        home: const SessionsListScreen(),
      ),
    );
  }

  Widget createSessionDetailWidget(Session session) {
    return MaterialApp(
      theme: AppTheme.darkTheme,
      home: SessionDetailScreen(session: session),
    );
  }

  group('SessionsListScreen', () {
    testWidgets('shows empty state when no sessions', (tester) async {
      await tester.pumpWidget(createSessionsListWidget(sessions: []));
      await tester.pumpAndSettle();

      expect(find.text('No sessions recorded'), findsOneWidget);
      expect(find.text('Session recordings will appear here when tasks are executed'), findsOneWidget);
    });

    testWidgets('shows header with title', (tester) async {
      await tester.pumpWidget(createSessionsListWidget());
      await tester.pumpAndSettle();

      expect(find.text('Session Recordings'), findsOneWidget);
      expect(find.text('View and replay task execution sessions'), findsOneWidget);
    });

    testWidgets('displays session cards', (tester) async {
      final sessions = [
        createTestSession(
          id: 'S001',
          title: 'Fix auth bug',
          status: SessionStatus.completed,
        ),
        createTestSession(
          id: 'S002',
          title: 'Add feature',
          status: SessionStatus.failed,
        ),
      ];

      await tester.pumpWidget(createSessionsListWidget(sessions: sessions));
      await tester.pumpAndSettle();

      expect(find.text('S001'), findsOneWidget);
      expect(find.text('Fix auth bug'), findsOneWidget);
      expect(find.text('S002'), findsOneWidget);
      expect(find.text('Add feature'), findsOneWidget);
    });

    testWidgets('shows session status badge', (tester) async {
      final sessions = [
        createTestSession(status: SessionStatus.completed),
      ];

      await tester.pumpWidget(createSessionsListWidget(sessions: sessions));
      await tester.pumpAndSettle();

      expect(find.text('completed'), findsOneWidget);
    });

    testWidgets('shows duration for sessions', (tester) async {
      final sessions = [
        createTestSession(durationSeconds: 180),
      ];

      await tester.pumpWidget(createSessionsListWidget(sessions: sessions));
      await tester.pumpAndSettle();

      expect(find.text('3m 0s'), findsOneWidget);
      expect(find.text('duration'), findsOneWidget);
    });

    testWidgets('shows test results if available', (tester) async {
      final sessions = [
        createTestSession(
          testResults: const SessionTestResults(passed: 10, failed: 2, total: 12),
        ),
      ];

      await tester.pumpWidget(createSessionsListWidget(sessions: sessions));
      await tester.pumpAndSettle();

      expect(find.text('10/12 tests'), findsOneWidget);
    });

    testWidgets('shows event and file counts', (tester) async {
      final sessions = [
        createTestSession(
          events: [
            const SessionEvent(
              id: 'E001',
              timestamp: '2026-01-19T10:00:00Z',
              type: SessionEventType.contextGathered,
              description: 'Gathered context',
            ),
            const SessionEvent(
              id: 'E002',
              timestamp: '2026-01-19T10:01:00Z',
              type: SessionEventType.codeGenerated,
              description: 'Generated code',
            ),
          ],
          fileChanges: [
            const SessionFileChange(path: 'file1.ts', action: 'modified'),
          ],
        ),
      ];

      await tester.pumpWidget(createSessionsListWidget(sessions: sessions));
      await tester.pumpAndSettle();

      expect(find.text('2 events'), findsOneWidget);
      expect(find.text('1 files'), findsOneWidget);
    });

    testWidgets('shows summary if available', (tester) async {
      final sessions = [
        createTestSession(summary: 'Successfully fixed the authentication issue'),
      ];

      await tester.pumpWidget(createSessionsListWidget(sessions: sessions));
      await tester.pumpAndSettle();

      expect(find.text('Successfully fixed the authentication issue'), findsOneWidget);
    });

    testWidgets('has refresh button', (tester) async {
      await tester.pumpWidget(createSessionsListWidget());
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.refresh), findsOneWidget);
    });
  });

  group('SessionDetailScreen', () {
    testWidgets('shows session header', (tester) async {
      final session = createTestSession(
        id: 'S001',
        title: 'Fix authentication bug',
        status: SessionStatus.completed,
      );

      await tester.pumpWidget(createSessionDetailWidget(session));
      await tester.pumpAndSettle();

      expect(find.text('S001'), findsOneWidget);
      expect(find.text('Fix authentication bug'), findsOneWidget);
      expect(find.text('COMPLETED'), findsOneWidget);
    });

    testWidgets('shows stats bar', (tester) async {
      final session = createTestSession(
        durationSeconds: 300,
        events: [
          const SessionEvent(
            id: 'E001',
            timestamp: '2026-01-19T10:00:00Z',
            type: SessionEventType.contextGathered,
            description: 'Test',
          ),
        ],
        fileChanges: [
          const SessionFileChange(path: 'test.ts', action: 'modified'),
        ],
      );

      await tester.pumpWidget(createSessionDetailWidget(session));
      await tester.pumpAndSettle();

      expect(find.text('5m 0s'), findsOneWidget);
      expect(find.text('Duration'), findsOneWidget);
      expect(find.text('1'), findsWidgets); // Events and Files counts
    });

    testWidgets('has three tabs', (tester) async {
      final session = createTestSession();

      await tester.pumpWidget(createSessionDetailWidget(session));
      await tester.pumpAndSettle();

      expect(find.text('Timeline'), findsOneWidget);
      expect(find.text('Transcript'), findsOneWidget);
      expect(find.text('Changes'), findsOneWidget);
    });

    testWidgets('shows empty timeline state', (tester) async {
      final session = createTestSession(events: []);

      await tester.pumpWidget(createSessionDetailWidget(session));
      await tester.pumpAndSettle();

      expect(find.text('No events recorded'), findsOneWidget);
    });

    testWidgets('shows timeline events', (tester) async {
      final session = createTestSession(
        events: [
          const SessionEvent(
            id: 'E001',
            timestamp: '2026-01-19T10:00:00Z',
            type: SessionEventType.contextGathered,
            description: 'Gathered 5 context files',
            offsetSeconds: 0,
          ),
          const SessionEvent(
            id: 'E002',
            timestamp: '2026-01-19T10:01:00Z',
            type: SessionEventType.codeGenerated,
            description: 'Generated new code',
            offsetSeconds: 60,
          ),
        ],
      );

      await tester.pumpWidget(createSessionDetailWidget(session));
      await tester.pumpAndSettle();

      expect(find.text('Context Gathered'), findsOneWidget);
      expect(find.text('Gathered 5 context files'), findsOneWidget);
      expect(find.text('Code Generated'), findsOneWidget);
      expect(find.text('Generated new code'), findsOneWidget);
    });

    testWidgets('shows empty transcript state', (tester) async {
      final session = createTestSession(transcript: []);

      await tester.pumpWidget(createSessionDetailWidget(session));
      await tester.pumpAndSettle();

      // Switch to transcript tab
      await tester.tap(find.text('Transcript'));
      await tester.pumpAndSettle();

      expect(find.text('No transcript available'), findsOneWidget);
    });

    testWidgets('shows transcript messages', (tester) async {
      final session = createTestSession(
        transcript: [
          const TranscriptMessage(
            id: 'M001',
            timestamp: '2026-01-19T10:00:00Z',
            role: 'user',
            content: 'Fix the login bug',
          ),
          const TranscriptMessage(
            id: 'M002',
            timestamp: '2026-01-19T10:00:30Z',
            role: 'assistant',
            content: 'I will fix that for you.',
            toolCalls: ['Read', 'Edit'],
          ),
        ],
      );

      await tester.pumpWidget(createSessionDetailWidget(session));
      await tester.pumpAndSettle();

      // Switch to transcript tab
      await tester.tap(find.text('Transcript'));
      await tester.pumpAndSettle();

      expect(find.text('USER'), findsOneWidget);
      expect(find.text('Fix the login bug'), findsOneWidget);
      expect(find.text('ASSISTANT'), findsOneWidget);
      expect(find.text('I will fix that for you.'), findsOneWidget);
      expect(find.text('Read'), findsOneWidget);
      expect(find.text('Edit'), findsOneWidget);
    });

    testWidgets('shows empty changes state', (tester) async {
      final session = createTestSession(fileChanges: []);

      await tester.pumpWidget(createSessionDetailWidget(session));
      await tester.pumpAndSettle();

      // Switch to changes tab
      await tester.tap(find.text('Changes'));
      await tester.pumpAndSettle();

      expect(find.text('No file changes'), findsOneWidget);
    });

    testWidgets('shows file changes', (tester) async {
      final session = createTestSession(
        fileChanges: [
          const SessionFileChange(
            path: 'src/services/auth.service.ts',
            action: 'modified',
            linesAdded: 15,
            linesRemoved: 3,
          ),
        ],
      );

      await tester.pumpWidget(createSessionDetailWidget(session));
      await tester.pumpAndSettle();

      // Switch to changes tab
      await tester.tap(find.text('Changes'));
      await tester.pumpAndSettle();

      expect(find.text('auth.service.ts'), findsOneWidget);
      expect(find.text('src/services/auth.service.ts'), findsOneWidget);
      expect(find.text('+15'), findsOneWidget);
      expect(find.text('-3'), findsOneWidget);
    });

    testWidgets('has back button', (tester) async {
      final session = createTestSession();

      await tester.pumpWidget(createSessionDetailWidget(session));
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.arrow_back), findsOneWidget);
    });

    testWidgets('has export button', (tester) async {
      final session = createTestSession();

      await tester.pumpWidget(createSessionDetailWidget(session));
      await tester.pumpAndSettle();

      expect(find.text('Export'), findsOneWidget);
      expect(find.byIcon(Icons.download), findsOneWidget);
    });

    testWidgets('shows test results in stats if available', (tester) async {
      final session = createTestSession(
        testResults: const SessionTestResults(passed: 8, failed: 2, total: 10),
      );

      await tester.pumpWidget(createSessionDetailWidget(session));
      await tester.pumpAndSettle();

      expect(find.text('8/10'), findsOneWidget);
      expect(find.text('Tests Passed'), findsOneWidget);
    });
  });
}
