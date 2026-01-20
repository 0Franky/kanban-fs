import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:kanban_ai/services/json_storage_service.dart';
import 'package:kanban_ai/models/models.dart';

void main() {
  late Directory tempDir;
  late String kanbanDir;
  late JsonStorageService storage;

  setUp(() async {
    // Create a temporary directory for each test
    tempDir = await Directory.systemTemp.createTemp('kanban_test_');
    kanbanDir = p.join(tempDir.path, '.kanban-ai');
    storage = JsonStorageService(kanbanDir);
    await storage.initialize();
  });

  tearDown(() async {
    // Clean up temporary directory after each test
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  group('JsonStorageService - Config Operations', () {
    test('getConfig returns null when config.json does not exist', () async {
      final config = await storage.getConfig();
      expect(config, isNull);
    });

    test('saveConfig creates config.json when it does not exist', () async {
      const newConfig = KanbanConfig(
        projectName: 'Test Project',
        version: '1.0.0',
      );

      await storage.saveConfig(newConfig);

      final savedConfig = await storage.getConfig();
      expect(savedConfig, isNotNull);
      expect(savedConfig!.projectName, equals('Test Project'));
    });

    test('saveConfig updates existing config.json', () async {
      // First save
      const initialConfig = KanbanConfig(projectName: 'Initial');
      await storage.saveConfig(initialConfig);

      // Update
      const updatedConfig = KanbanConfig(projectName: 'Updated');
      await storage.saveConfig(updatedConfig);

      final savedConfig = await storage.getConfig();
      expect(savedConfig!.projectName, equals('Updated'));
    });

    group('Repository CRUD Operations', () {
      test('can add repository when config does not exist', () async {
        // This is the exact scenario that was failing!
        // Simulating what _showAddRepoDialog should do
        final currentConfig = await storage.getConfig();
        expect(currentConfig, isNull, reason: 'Config should not exist initially');

        // FIX: Create new config if null
        final baseConfig = currentConfig ?? const KanbanConfig();
        final newRepos = Map<String, RepoConfig>.from(baseConfig.repos);
        newRepos['test-repo'] = const RepoConfig(
          path: '/path/to/repo',
          type: RepoType.service,
          description: 'Test repository',
        );

        await storage.saveConfig(baseConfig.copyWith(repos: newRepos));

        // Verify the repo was saved
        final savedConfig = await storage.getConfig();
        expect(savedConfig, isNotNull);
        expect(savedConfig!.repos.containsKey('test-repo'), isTrue);
        expect(savedConfig.repos['test-repo']!.path, equals('/path/to/repo'));
      });

      test('can add repository when config already exists', () async {
        // Setup: create initial config with one repo
        const initialConfig = KanbanConfig(
          repos: {
            'existing-repo': RepoConfig(
              path: '/path/to/existing',
              type: RepoType.library,
            ),
          },
        );
        await storage.saveConfig(initialConfig);

        // Add new repo
        final currentConfig = await storage.getConfig();
        final baseConfig = currentConfig ?? const KanbanConfig();
        final newRepos = Map<String, RepoConfig>.from(baseConfig.repos);
        newRepos['new-repo'] = const RepoConfig(
          path: '/path/to/new',
          type: RepoType.frontend,
        );

        await storage.saveConfig(baseConfig.copyWith(repos: newRepos));

        // Verify both repos exist
        final savedConfig = await storage.getConfig();
        expect(savedConfig!.repos.length, equals(2));
        expect(savedConfig.repos.containsKey('existing-repo'), isTrue);
        expect(savedConfig.repos.containsKey('new-repo'), isTrue);
      });

      test('can edit existing repository', () async {
        // Setup: create config with one repo
        const initialConfig = KanbanConfig(
          repos: {
            'my-repo': RepoConfig(
              path: '/old/path',
              type: RepoType.service,
              description: 'Old description',
            ),
          },
        );
        await storage.saveConfig(initialConfig);

        // Edit the repo
        final currentConfig = await storage.getConfig();
        final baseConfig = currentConfig ?? const KanbanConfig();
        final newRepos = Map<String, RepoConfig>.from(baseConfig.repos);
        newRepos['my-repo'] = const RepoConfig(
          path: '/new/path',
          type: RepoType.library,
          description: 'New description',
        );

        await storage.saveConfig(baseConfig.copyWith(repos: newRepos));

        // Verify the repo was updated
        final savedConfig = await storage.getConfig();
        expect(savedConfig!.repos['my-repo']!.path, equals('/new/path'));
        expect(savedConfig.repos['my-repo']!.type, equals(RepoType.library));
        expect(savedConfig.repos['my-repo']!.description, equals('New description'));
      });

      test('can rename repository', () async {
        // Setup: create config with one repo
        const initialConfig = KanbanConfig(
          repos: {
            'old-name': RepoConfig(
              path: '/path',
              type: RepoType.service,
            ),
          },
        );
        await storage.saveConfig(initialConfig);

        // Rename: remove old, add new
        final currentConfig = await storage.getConfig();
        final baseConfig = currentConfig ?? const KanbanConfig();
        final newRepos = Map<String, RepoConfig>.from(baseConfig.repos);
        newRepos.remove('old-name');
        newRepos['new-name'] = const RepoConfig(
          path: '/path',
          type: RepoType.service,
        );

        await storage.saveConfig(baseConfig.copyWith(repos: newRepos));

        // Verify rename worked
        final savedConfig = await storage.getConfig();
        expect(savedConfig!.repos.containsKey('old-name'), isFalse);
        expect(savedConfig.repos.containsKey('new-name'), isTrue);
      });

      test('can delete repository', () async {
        // Setup: create config with two repos
        const initialConfig = KanbanConfig(
          repos: {
            'repo-1': RepoConfig(path: '/path/1', type: RepoType.service),
            'repo-2': RepoConfig(path: '/path/2', type: RepoType.library),
          },
        );
        await storage.saveConfig(initialConfig);

        // Delete one repo
        final currentConfig = await storage.getConfig();
        if (currentConfig != null && currentConfig.repos.containsKey('repo-1')) {
          final newRepos = Map<String, RepoConfig>.from(currentConfig.repos);
          newRepos.remove('repo-1');
          await storage.saveConfig(currentConfig.copyWith(repos: newRepos));
        }

        // Verify deletion
        final savedConfig = await storage.getConfig();
        expect(savedConfig!.repos.length, equals(1));
        expect(savedConfig.repos.containsKey('repo-1'), isFalse);
        expect(savedConfig.repos.containsKey('repo-2'), isTrue);
      });

      test('delete does nothing when repo does not exist', () async {
        // Setup: create config with one repo
        const initialConfig = KanbanConfig(
          repos: {
            'existing': RepoConfig(path: '/path', type: RepoType.service),
          },
        );
        await storage.saveConfig(initialConfig);

        // Try to delete non-existent repo
        final currentConfig = await storage.getConfig();
        if (currentConfig != null && currentConfig.repos.containsKey('non-existent')) {
          final newRepos = Map<String, RepoConfig>.from(currentConfig.repos);
          newRepos.remove('non-existent');
          await storage.saveConfig(currentConfig.copyWith(repos: newRepos));
        }

        // Verify original repo still exists
        final savedConfig = await storage.getConfig();
        expect(savedConfig!.repos.length, equals(1));
        expect(savedConfig.repos.containsKey('existing'), isTrue);
      });
    });
  });

  group('JsonStorageService - Problem Operations', () {
    test('can create and retrieve problem', () async {
      final problem = Problem(
        id: 'P001',
        title: 'Test Problem',
        created: DateTime.now().toIso8601String(),
        status: ProblemStatus.draft,
        spec: const ProblemSpec(
          what: 'Test what',
          expected: 'Test expected',
          actual: 'Test actual',
        ),
        metadata: const ProblemMetadata(),
      );

      await storage.saveProblem(problem);

      final retrieved = await storage.getProblem('P001');
      expect(retrieved, isNotNull);
      expect(retrieved!.title, equals('Test Problem'));
    });

    test('generateProblemId returns sequential IDs', () async {
      final id1 = await storage.generateProblemId();
      expect(id1, equals('P001'));

      // Create a problem
      final problem = Problem(
        id: id1,
        title: 'First',
        created: DateTime.now().toIso8601String(),
        status: ProblemStatus.draft,
        spec: const ProblemSpec(what: '', expected: '', actual: ''),
        metadata: const ProblemMetadata(),
      );
      await storage.saveProblem(problem);

      final id2 = await storage.generateProblemId();
      expect(id2, equals('P002'));
    });
  });

  group('JsonStorageService - Initialize', () {
    test('creates all required directories', () async {
      expect(await Directory(kanbanDir).exists(), isTrue);
      expect(await Directory(p.join(kanbanDir, 'problems')).exists(), isTrue);
      expect(await Directory(p.join(kanbanDir, 'issues')).exists(), isTrue);
      expect(await Directory(p.join(kanbanDir, 'tasks')).exists(), isTrue);
      expect(await Directory(p.join(kanbanDir, 'memory')).exists(), isTrue);
      expect(await Directory(p.join(kanbanDir, 'sessions')).exists(), isTrue);
    });

    test('creates lessons.json if not exists', () async {
      final lessonsFile = File(p.join(kanbanDir, 'memory', 'lessons.json'));
      expect(await lessonsFile.exists(), isTrue);
    });
  });
}
