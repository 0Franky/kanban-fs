import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kanban_ai/screens/settings/settings_screen.dart';
import 'package:kanban_ai/theme/app_theme.dart';
import 'package:kanban_ai/models/models.dart';
import 'package:kanban_ai/providers/storage_provider.dart';
import 'package:google_fonts/google_fonts.dart';

// Mock storage service for tests
class MockJsonStorageService {
  KanbanConfig? _config;

  MockJsonStorageService({KanbanConfig? config}) : _config = config;

  Future<KanbanConfig?> getConfig() async => _config;

  Future<void> saveConfig(KanbanConfig config) async {
    _config = config;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;

  Widget createTestWidget({KanbanConfig? config}) {
    return ProviderScope(
      overrides: [
        configProvider.overrideWith((ref) async => config),
      ],
      child: MaterialApp(
        theme: AppTheme.darkTheme,
        home: const SettingsScreen(),
      ),
    );
  }

  group('SettingsScreen', () {
    testWidgets('renders settings navigation', (tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      // Should show settings header
      expect(find.text('Settings'), findsOneWidget);

      // Should show navigation sections
      expect(find.text('General'), findsOneWidget);
      expect(find.text('Repositories'), findsOneWidget);
      expect(find.text('Workflow'), findsOneWidget);
      expect(find.text('About'), findsOneWidget);
    });

    testWidgets('General section is selected by default', (tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      // Should show general settings content
      expect(find.text('General Settings'), findsOneWidget);
      expect(find.text('Configure basic application settings'), findsOneWidget);
    });

    testWidgets('can switch to Repositories section', (tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      // Tap on Repositories
      await tester.tap(find.text('Repositories'));
      await tester.pumpAndSettle();

      // Should show repositories content
      expect(find.text('Repositories'), findsWidgets);
      expect(find.text('Add Repository'), findsOneWidget);
    });

    testWidgets('can switch to Workflow section', (tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      // Tap on Workflow
      await tester.tap(find.text('Workflow'));
      await tester.pumpAndSettle();

      // Should show workflow content
      expect(find.text('Workflow Settings'), findsOneWidget);
      expect(find.text('Configure TDD, checkpoints, and approval workflows'), findsOneWidget);
    });

    testWidgets('can switch to About section', (tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      // Tap on About
      await tester.tap(find.text('About'));
      await tester.pumpAndSettle();

      // Should show about content
      expect(find.text('Kanban-FS'), findsOneWidget);
      expect(find.text('Smart Multi-Repo Agent Orchestration'), findsOneWidget);
      expect(find.text('Version 1.0.0'), findsOneWidget);
      expect(find.text('Apache License 2.0'), findsOneWidget);
    });
  });

  group('General Settings', () {
    testWidgets('displays project information with config', (tester) async {
      final config = KanbanConfig(
        projectName: 'Test Project',
        version: '2.0.0',
        defaultAgent: 'claude-code',
      );

      await tester.pumpWidget(createTestWidget(config: config));
      await tester.pumpAndSettle();

      // Should show project info
      expect(find.text('Project Information'), findsOneWidget);
      expect(find.text('Default Agent'), findsOneWidget);
    });

    testWidgets('displays kanban columns settings', (tester) async {
      final config = KanbanConfig(
        kanbanColumns: ['Todo', 'Doing', 'Done'],
      );

      await tester.pumpWidget(createTestWidget(config: config));
      await tester.pumpAndSettle();

      // Should show kanban columns
      expect(find.text('Kanban Columns'), findsOneWidget);
    });
  });

  group('Repository Settings', () {
    testWidgets('shows empty state when no repos', (tester) async {
      await tester.pumpWidget(createTestWidget(config: const KanbanConfig()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Repositories'));
      await tester.pumpAndSettle();

      expect(find.text('No repositories configured'), findsOneWidget);
      expect(find.text('Add repositories to start tracking your codebase'), findsOneWidget);
    });

    testWidgets('displays configured repositories', (tester) async {
      final config = KanbanConfig(
        repos: {
          'my-backend': const RepoConfig(
            path: '/path/to/my-backend',
            type: RepoType.service,
            description: 'Backend service',
            tags: ['backend', 'api'],
          ),
        },
      );

      await tester.pumpWidget(createTestWidget(config: config));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Repositories'));
      await tester.pumpAndSettle();

      expect(find.text('my-backend'), findsOneWidget);
      expect(find.text('/path/to/my-backend'), findsOneWidget);
      expect(find.text('Backend service'), findsOneWidget);
      expect(find.text('backend'), findsOneWidget);
      expect(find.text('api'), findsOneWidget);
    });

    testWidgets('shows repo type badge', (tester) async {
      final config = KanbanConfig(
        repos: {
          'test-repo': const RepoConfig(
            path: '/path',
            type: RepoType.library,
          ),
        },
      );

      await tester.pumpWidget(createTestWidget(config: config));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Repositories'));
      await tester.pumpAndSettle();

      expect(find.text('library'), findsOneWidget);
    });

    testWidgets('shows readonly badge when applicable', (tester) async {
      final config = KanbanConfig(
        repos: {
          'docs': const RepoConfig(
            path: '/path/to/docs',
            type: RepoType.docs,
            readonly: true,
          ),
        },
      );

      await tester.pumpWidget(createTestWidget(config: config));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Repositories'));
      await tester.pumpAndSettle();

      expect(find.text('readonly'), findsOneWidget);
    });

    testWidgets('shows add repo button', (tester) async {
      await tester.pumpWidget(createTestWidget(config: const KanbanConfig()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Repositories'));
      await tester.pumpAndSettle();

      // ElevatedButton.icon has the text as a label
      expect(find.text('Add Repository'), findsOneWidget);
      expect(find.byIcon(Icons.add), findsOneWidget);
    });

    testWidgets('opens add repo dialog when button tapped', (tester) async {
      await tester.pumpWidget(createTestWidget(config: const KanbanConfig()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Repositories'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Add Repository'));
      await tester.pumpAndSettle();

      expect(find.text('Add Repository'), findsWidgets);
      expect(find.text('Name'), findsOneWidget);
      expect(find.text('Path'), findsOneWidget);
      expect(find.text('Type'), findsOneWidget);
    });
  });

  group('Workflow Settings', () {
    testWidgets('shows no checkpoints message when empty', (tester) async {
      await tester.pumpWidget(createTestWidget(config: const KanbanConfig()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Workflow'));
      await tester.pumpAndSettle();

      expect(find.text('No checkpoints configured'), findsOneWidget);
    });

    testWidgets('displays configured checkpoints', (tester) async {
      final config = KanbanConfig(
        checkpoints: [
          const CheckpointConfig(
            stage: 'before_commit',
            requireApproval: true,
            description: 'Review changes before committing',
          ),
        ],
      );

      await tester.pumpWidget(createTestWidget(config: config));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Workflow'));
      await tester.pumpAndSettle();

      expect(find.text('before_commit'), findsOneWidget);
      expect(find.text('Review changes before committing'), findsOneWidget);
      expect(find.text('Requires Approval'), findsOneWidget);
    });
  });

  group('About Settings', () {
    testWidgets('displays application info', (tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      await tester.tap(find.text('About'));
      await tester.pumpAndSettle();

      expect(find.text('Application'), findsOneWidget);
      expect(find.text('Kanban-FS'), findsOneWidget);
      expect(find.text('Smart Multi-Repo Agent Orchestration'), findsOneWidget);
    });

    testWidgets('displays license info', (tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      await tester.tap(find.text('About'));
      await tester.pumpAndSettle();

      expect(find.text('License'), findsOneWidget);
      expect(find.text('Apache License 2.0'), findsOneWidget);
    });

    testWidgets('displays links section', (tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      await tester.tap(find.text('About'));
      await tester.pumpAndSettle();

      expect(find.text('Links'), findsOneWidget);
      expect(find.text('Source Code'), findsOneWidget);
      expect(find.text('Documentation'), findsOneWidget);
      expect(find.text('Report Issue'), findsOneWidget);
    });
  });
}
