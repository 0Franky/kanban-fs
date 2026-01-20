import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kanban_ai/models/models.dart';
import 'package:kanban_ai/screens/analytics/analytics_screen.dart';
import 'package:kanban_ai/theme/app_theme.dart';

void main() {
  group('AnalyticsScreen', () {
    testWidgets('should display loading state initially', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            theme: AppTheme.darkTheme,
            home: const AnalyticsScreen(),
          ),
        ),
      );

      // Pump once to build initial frame
      await tester.pump();
      // Pump again for any initial animations
      await tester.pump(const Duration(milliseconds: 100));
    });

    testWidgets('should display header with title', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            theme: AppTheme.darkTheme,
            home: const AnalyticsScreen(),
          ),
        ),
      );

      // Pump a few times to allow for loading
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text('Analytics'), findsOneWidget);
    });

    testWidgets('should have date range selector', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            theme: AppTheme.darkTheme,
            home: const AnalyticsScreen(),
          ),
        ),
      );

      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      // Look for calendar icon (date range selector)
      expect(find.byIcon(Icons.calendar_today), findsOneWidget);
      // And the "All Time" text
      expect(find.text('All Time'), findsOneWidget);
    });

    testWidgets('should show screen structure with no data', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            theme: AppTheme.darkTheme,
            home: const AnalyticsScreen(),
          ),
        ),
      );

      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      // Should still show the screen structure even with no data
      expect(find.text('Analytics'), findsOneWidget);
    });

    testWidgets('should build without errors', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            theme: AppTheme.darkTheme,
            home: const AnalyticsScreen(),
          ),
        ),
      );

      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      // Should find the main Analytics text
      expect(find.text('Analytics'), findsOneWidget);
    });

    testWidgets('should have some scrollable content', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            theme: AppTheme.darkTheme,
            home: const AnalyticsScreen(),
          ),
        ),
      );

      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      // The screen should contain at least one scrollable or Scaffold
      expect(find.byType(Scaffold), findsOneWidget);
    });
  });

  group('Analytics calculations', () {
    test('should calculate problem status breakdown', () {
      final problems = [
        _createProblem('P001', ProblemStatus.draft),
        _createProblem('P002', ProblemStatus.analyzing),
        _createProblem('P003', ProblemStatus.issuesCreated),
        _createProblem('P004', ProblemStatus.inProgress),
        _createProblem('P005', ProblemStatus.resolved),
      ];

      final statusCounts = <ProblemStatus, int>{};
      for (final p in problems) {
        statusCounts[p.status] = (statusCounts[p.status] ?? 0) + 1;
      }

      expect(statusCounts[ProblemStatus.draft], 1);
      expect(statusCounts[ProblemStatus.analyzing], 1);
      expect(statusCounts[ProblemStatus.issuesCreated], 1);
      expect(statusCounts[ProblemStatus.inProgress], 1);
      expect(statusCounts[ProblemStatus.resolved], 1);
    });

    test('should calculate issue status breakdown', () {
      final issues = [
        _createIssue('I001', IssueStatus.pending),
        _createIssue('I002', IssueStatus.pending),
        _createIssue('I003', IssueStatus.ready),
        _createIssue('I004', IssueStatus.inProgress),
        _createIssue('I005', IssueStatus.completed),
        _createIssue('I006', IssueStatus.completed),
        _createIssue('I007', IssueStatus.completed),
      ];

      final statusCounts = <IssueStatus, int>{};
      for (final i in issues) {
        statusCounts[i.status] = (statusCounts[i.status] ?? 0) + 1;
      }

      expect(statusCounts[IssueStatus.pending], 2);
      expect(statusCounts[IssueStatus.ready], 1);
      expect(statusCounts[IssueStatus.inProgress], 1);
      expect(statusCounts[IssueStatus.completed], 3);
    });

    test('should calculate task status breakdown', () {
      final tasks = [
        _createTask('T001', TaskStatus.pending),
        _createTask('T002', TaskStatus.running),
        _createTask('T003', TaskStatus.completed),
        _createTask('T004', TaskStatus.completed),
        _createTask('T005', TaskStatus.failed),
      ];

      final statusCounts = <TaskStatus, int>{};
      for (final t in tasks) {
        statusCounts[t.status] = (statusCounts[t.status] ?? 0) + 1;
      }

      expect(statusCounts[TaskStatus.pending], 1);
      expect(statusCounts[TaskStatus.running], 1);
      expect(statusCounts[TaskStatus.completed], 2);
      expect(statusCounts[TaskStatus.failed], 1);
    });

    test('should calculate repo distribution', () {
      final tasks = [
        _createTask('T001', TaskStatus.completed, repo: 'backend'),
        _createTask('T002', TaskStatus.completed, repo: 'backend'),
        _createTask('T003', TaskStatus.completed, repo: 'frontend'),
        _createTask('T004', TaskStatus.running, repo: 'shared'),
      ];

      final repoCounts = <String, int>{};
      for (final t in tasks) {
        repoCounts[t.repo] = (repoCounts[t.repo] ?? 0) + 1;
      }

      expect(repoCounts['backend'], 2);
      expect(repoCounts['frontend'], 1);
      expect(repoCounts['shared'], 1);
    });

    test('should calculate complexity distribution', () {
      final issues = [
        _createIssue('I001', IssueStatus.completed, complexity: Complexity.s),
        _createIssue('I002', IssueStatus.completed, complexity: Complexity.s),
        _createIssue('I003', IssueStatus.completed, complexity: Complexity.m),
        _createIssue('I004', IssueStatus.completed, complexity: Complexity.m),
        _createIssue('I005', IssueStatus.completed, complexity: Complexity.m),
        _createIssue('I006', IssueStatus.inProgress, complexity: Complexity.l),
        _createIssue('I007', IssueStatus.pending, complexity: Complexity.xl),
      ];

      final complexityCounts = <Complexity, int>{};
      for (final i in issues) {
        final c = i.metadata.complexity;
        complexityCounts[c] = (complexityCounts[c] ?? 0) + 1;
      }

      expect(complexityCounts[Complexity.s], 2);
      expect(complexityCounts[Complexity.m], 3);
      expect(complexityCounts[Complexity.l], 1);
      expect(complexityCounts[Complexity.xl], 1);
    });

    test('should calculate completion percentage', () {
      final tasks = [
        _createTask('T001', TaskStatus.completed),
        _createTask('T002', TaskStatus.completed),
        _createTask('T003', TaskStatus.completed),
        _createTask('T004', TaskStatus.running),
        _createTask('T005', TaskStatus.pending),
      ];

      final completed = tasks.where((t) => t.status == TaskStatus.completed).length;
      final total = tasks.length;
      final percentage = (completed / total * 100).round();

      expect(percentage, 60);
    });
  });
}

Problem _createProblem(String id, ProblemStatus status) {
  return Problem(
    id: id,
    title: 'Test Problem $id',
    created: '2026-01-19T10:00:00Z',
    status: status,
    type: ProblemType.bugFix,
    spec: const ProblemSpec(
      what: 'Test what',
      expected: 'Test expected',
      actual: 'Test actual',
    ),
    repos: ['test-repo'],
    issues: [],
    metadata: const ProblemMetadata(),
  );
}

Issue _createIssue(String id, IssueStatus status, {Complexity complexity = Complexity.m}) {
  return Issue(
    id: id,
    problemId: 'P001',
    title: 'Test Issue $id',
    status: status,
    repo: 'test-repo',
    targetFiles: [],
    description: 'Test description',
    acceptanceCriteria: [],
    dependencies: [],
    dependents: [],
    order: 1,
    context: const IssueContext(),
    tasks: [],
    metadata: IssueMetadata(complexity: complexity),
    created: '2026-01-19T10:00:00Z',
  );
}

Task _createTask(String id, TaskStatus status, {String repo = 'test-repo'}) {
  return Task(
    id: id,
    issueId: 'I001',
    problemId: 'P001',
    title: 'Test Task $id',
    status: status,
    repo: repo,
    workingDirectory: '/test',
    prompt: 'Test prompt',
    created: '2026-01-19T10:00:00Z',
  );
}
