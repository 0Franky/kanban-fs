import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban_ai/widgets/dependency_graph.dart';
import 'package:kanban_ai/models/models.dart';
import 'package:kanban_ai/theme/app_theme.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  // Initialize Flutter bindings for google_fonts
  TestWidgetsFlutterBinding.ensureInitialized();

  // Disable runtime font fetching for tests
  GoogleFonts.config.allowRuntimeFetching = false;

  // Helper to create test issues
  Issue createTestIssue({
    required String id,
    String problemId = 'P001',
    String title = 'Test Issue',
    IssueStatus status = IssueStatus.pending,
    String repo = 'test-repo',
    List<String> dependencies = const [],
    List<String> dependents = const [],
    Complexity complexity = Complexity.m,
  }) {
    return Issue(
      id: id,
      problemId: problemId,
      title: title,
      status: status,
      repo: repo,
      description: 'Test description',
      dependencies: dependencies,
      dependents: dependents,
      order: 0,
      context: const IssueContext(),
      tasks: [],
      metadata: IssueMetadata(complexity: complexity),
      created: '2026-01-19T00:00:00Z',
    );
  }

  Widget wrapWithMaterialApp(Widget child) {
    return MaterialApp(
      theme: AppTheme.darkTheme,
      home: Scaffold(body: child),
    );
  }

  group('DependencyGraph', () {
    testWidgets('shows empty state when no issues', (tester) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(
          const DependencyGraph(issues: []),
        ),
      );

      expect(find.text('No dependencies to show'), findsOneWidget);
      expect(find.byIcon(Icons.device_hub), findsOneWidget);
    });

    testWidgets('shows no dependencies message when issues have no deps', (tester) async {
      final issues = [
        createTestIssue(id: 'I001'),
        createTestIssue(id: 'I002'),
      ];

      await tester.pumpWidget(
        wrapWithMaterialApp(
          DependencyGraph(issues: issues),
        ),
      );

      expect(find.text('No dependencies'), findsOneWidget);
      expect(find.text('All 2 issues can run in parallel'), findsOneWidget);
    });

    testWidgets('renders graph with dependencies', (tester) async {
      final issues = [
        createTestIssue(
          id: 'I001',
          title: 'First Issue',
          dependents: ['I002'],
        ),
        createTestIssue(
          id: 'I002',
          title: 'Second Issue',
          dependencies: ['I001'],
        ),
      ];

      await tester.pumpWidget(
        wrapWithMaterialApp(
          SizedBox(
            width: 800,
            height: 600,
            child: DependencyGraph(issues: issues),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Should show zoom controls
      expect(find.byIcon(Icons.zoom_in), findsOneWidget);
      expect(find.byIcon(Icons.zoom_out), findsOneWidget);
      expect(find.byIcon(Icons.fit_screen), findsOneWidget);

      // Should show legend
      expect(find.text('Pending'), findsOneWidget);
      expect(find.text('Completed'), findsOneWidget);
      expect(find.text('Critical Path'), findsOneWidget);
    });

    testWidgets('shows issue nodes with status colors', (tester) async {
      final issues = [
        createTestIssue(
          id: 'I001',
          status: IssueStatus.completed,
          dependents: ['I002'],
        ),
        createTestIssue(
          id: 'I002',
          status: IssueStatus.inProgress,
          dependencies: ['I001'],
        ),
      ];

      await tester.pumpWidget(
        wrapWithMaterialApp(
          SizedBox(
            width: 800,
            height: 600,
            child: DependencyGraph(issues: issues),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Should find issue IDs in the graph
      expect(find.text('I001'), findsWidgets);
      expect(find.text('I002'), findsWidgets);
    });

    testWidgets('critical path indicator shown for longest path', (tester) async {
      // Create a chain: I001 -> I002 -> I003
      final issues = [
        createTestIssue(
          id: 'I001',
          dependents: ['I002'],
        ),
        createTestIssue(
          id: 'I002',
          dependencies: ['I001'],
          dependents: ['I003'],
        ),
        createTestIssue(
          id: 'I003',
          dependencies: ['I002'],
        ),
      ];

      await tester.pumpWidget(
        wrapWithMaterialApp(
          SizedBox(
            width: 800,
            height: 600,
            child: DependencyGraph(issues: issues),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Should show critical path indicator
      expect(find.textContaining('Critical path:'), findsOneWidget);
    });

    testWidgets('zoom controls work', (tester) async {
      final issues = [
        createTestIssue(id: 'I001', dependents: ['I002']),
        createTestIssue(id: 'I002', dependencies: ['I001']),
      ];

      await tester.pumpWidget(
        wrapWithMaterialApp(
          SizedBox(
            width: 800,
            height: 600,
            child: DependencyGraph(issues: issues),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Initial scale should be 100%
      expect(find.text('100%'), findsOneWidget);

      // Tap zoom in
      await tester.tap(find.byIcon(Icons.zoom_in));
      await tester.pumpAndSettle();

      // Scale should increase
      expect(find.text('100%'), findsNothing);
      expect(find.text('120%'), findsOneWidget);

      // Tap zoom out
      await tester.tap(find.byIcon(Icons.zoom_out));
      await tester.pumpAndSettle();

      // Scale should return to 100%
      expect(find.text('100%'), findsOneWidget);
    });

    testWidgets('reset view returns to 100% zoom', (tester) async {
      final issues = [
        createTestIssue(id: 'I001', dependents: ['I002']),
        createTestIssue(id: 'I002', dependencies: ['I001']),
      ];

      await tester.pumpWidget(
        wrapWithMaterialApp(
          SizedBox(
            width: 800,
            height: 600,
            child: DependencyGraph(issues: issues),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Zoom in twice
      await tester.tap(find.byIcon(Icons.zoom_in));
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.zoom_in));
      await tester.pumpAndSettle();

      expect(find.text('100%'), findsNothing);

      // Reset view
      await tester.tap(find.byIcon(Icons.fit_screen));
      await tester.pumpAndSettle();

      expect(find.text('100%'), findsOneWidget);
    });

    testWidgets('calls onIssueSelected when node tapped', (tester) async {
      String? selectedId;
      final issues = [
        createTestIssue(id: 'I001', dependents: ['I002']),
        createTestIssue(id: 'I002', dependencies: ['I001']),
      ];

      await tester.pumpWidget(
        wrapWithMaterialApp(
          SizedBox(
            width: 800,
            height: 600,
            child: DependencyGraph(
              issues: issues,
              onIssueSelected: (id) => selectedId = id,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Find and tap an issue node
      final i001Finder = find.text('I001').first;
      await tester.tap(i001Finder);
      await tester.pumpAndSettle();

      expect(selectedId, equals('I001'));
    });
  });

  group('CompactDependencyGraph', () {
    testWidgets('shows empty state when no issues', (tester) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(
          const CompactDependencyGraph(issues: []),
        ),
      );

      expect(find.text('No issues'), findsOneWidget);
    });

    testWidgets('renders tree structure', (tester) async {
      final issues = [
        createTestIssue(
          id: 'I001',
          title: 'Root Issue',
          dependents: ['I002'],
        ),
        createTestIssue(
          id: 'I002',
          title: 'Child Issue',
          dependencies: ['I001'],
        ),
      ];

      await tester.pumpWidget(
        wrapWithMaterialApp(
          SizedBox(
            width: 400,
            height: 300,
            child: CompactDependencyGraph(issues: issues),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('I001'), findsOneWidget);
      expect(find.text('I002'), findsOneWidget);
    });

    testWidgets('shows issue titles', (tester) async {
      final issues = [
        createTestIssue(
          id: 'I001',
          title: 'My Test Issue Title',
        ),
      ];

      await tester.pumpWidget(
        wrapWithMaterialApp(
          SizedBox(
            width: 400,
            height: 300,
            child: CompactDependencyGraph(issues: issues),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('My Test Issue Title'), findsOneWidget);
    });
  });
}
