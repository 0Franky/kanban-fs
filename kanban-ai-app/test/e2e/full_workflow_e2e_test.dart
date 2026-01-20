import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:kanban_ai/services/json_storage_service.dart';
import 'package:kanban_ai/services/session_export_service.dart';
import 'package:kanban_ai/models/models.dart';

/// E2E tests that simulate real user workflows
/// These tests create a complete project structure and verify all operations work end-to-end
void main() {
  late Directory tempDir;
  late String kanbanDir;
  late JsonStorageService storage;

  setUp(() async {
    // Create a temporary directory simulating a real project
    tempDir = await Directory.systemTemp.createTemp('kanban_e2e_');
    kanbanDir = p.join(tempDir.path, '.kanban-ai');
    storage = JsonStorageService(kanbanDir);
    await storage.initialize();
  });

  tearDown(() async {
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  group('E2E: Complete Project Setup Workflow', () {
    test('Full workflow: Setup project → Add repos → Create problems → Generate issues → Execute tasks', () async {
      // ═══════════════════════════════════════════════════════════════════
      // STEP 1: Initial project setup with repositories
      // ═══════════════════════════════════════════════════════════════════

      // Verify config doesn't exist initially
      var config = await storage.getConfig();
      expect(config, isNull, reason: 'Step 1: Config should not exist initially');

      // Add first repository (simulating user adding a backend repo)
      final baseConfig = config ?? const KanbanConfig(projectName: 'My Test Project');
      var repos = Map<String, RepoConfig>.from(baseConfig.repos);
      repos['my-backend'] = const RepoConfig(
        path: '/projects/my-backend',
        type: RepoType.service,
        description: 'Main backend API service',
        tags: ['backend', 'api', 'core'],
        testCommand: 'npm test',
        buildCommand: 'npm run build',
      );
      await storage.saveConfig(baseConfig.copyWith(repos: repos));

      // Verify repo was saved
      config = await storage.getConfig();
      expect(config, isNotNull);
      expect(config!.repos.length, equals(1));
      expect(config.repos.containsKey('my-backend'), isTrue);

      // Add more repositories
      repos = Map<String, RepoConfig>.from(config.repos);
      repos['my-frontend'] = const RepoConfig(
        path: '/projects/my-frontend',
        type: RepoType.frontend,
        description: 'React frontend application',
        tags: ['frontend', 'react', 'ui'],
      );
      repos['shared-lib'] = const RepoConfig(
        path: '/projects/shared-lib',
        type: RepoType.library,
        description: 'Shared types and utilities',
        tags: ['shared', 'types'],
      );
      await storage.saveConfig(config.copyWith(repos: repos));

      config = await storage.getConfig();
      expect(config!.repos.length, equals(3));

      // ═══════════════════════════════════════════════════════════════════
      // STEP 2: Create a Bug Fix Problem
      // ═══════════════════════════════════════════════════════════════════

      final bugProblemId = await storage.generateProblemId();
      expect(bugProblemId, equals('P001'));

      final bugProblem = Problem(
        id: bugProblemId,
        title: 'Authentication token refresh fails',
        created: DateTime.now().toIso8601String(),
        status: ProblemStatus.draft,
        type: ProblemType.bugFix,
        spec: const ProblemSpec(
          what: 'Users are logged out unexpectedly after 1 hour',
          expected: 'Token should refresh automatically before expiration',
          actual: 'Token expires and user gets 401 error',
          acceptance: [
            'Token refreshes 5 minutes before expiration',
            'No user-visible interruption during refresh',
            'Refresh failure triggers re-login prompt',
          ],
          constraints: [
            'Must be backward compatible with mobile app v2.x',
            'No breaking changes to API contracts',
          ],
        ),
        repos: ['my-backend', 'my-frontend'],
        metadata: const ProblemMetadata(
          estimatedComplexity: Complexity.m,
          riskScore: 6,
          tags: ['auth', 'jwt', 'security'],
        ),
      );

      await storage.saveProblem(bugProblem);

      // Verify problem was saved
      final savedBugProblem = await storage.getProblem(bugProblemId);
      expect(savedBugProblem, isNotNull);
      expect(savedBugProblem!.title, equals('Authentication token refresh fails'));
      expect(savedBugProblem.type, equals(ProblemType.bugFix));
      expect(savedBugProblem.repos.length, equals(2));

      // ═══════════════════════════════════════════════════════════════════
      // STEP 3: Create a New Implementation Problem
      // ═══════════════════════════════════════════════════════════════════

      final featureProblemId = await storage.generateProblemId();
      expect(featureProblemId, equals('P002'));

      final featureProblem = Problem(
        id: featureProblemId,
        title: 'Add user profile picture upload',
        created: DateTime.now().toIso8601String(),
        status: ProblemStatus.draft,
        type: ProblemType.newImplementation,
        spec: const ProblemSpec(
          what: 'Users should be able to upload and manage their profile pictures',
          expected: 'Profile picture shown in header and profile page',
          actual: '', // Empty for new implementation
          acceptance: [
            'Users can upload images up to 5MB',
            'Supported formats: JPEG, PNG, WebP',
            'Automatic resizing to 256x256 thumbnail',
            'Profile picture visible in navbar and profile page',
          ],
          constraints: [
            'Use S3-compatible storage',
            'Implement proper content-type validation',
          ],
        ),
        repos: ['my-backend', 'my-frontend', 'shared-lib'],
        metadata: const ProblemMetadata(
          estimatedComplexity: Complexity.l,
          riskScore: 4,
          tags: ['feature', 'upload', 'storage'],
        ),
      );

      await storage.saveProblem(featureProblem);

      // Verify both problems exist
      final problems = await storage.listProblems();
      expect(problems.length, equals(2));

      // ═══════════════════════════════════════════════════════════════════
      // STEP 4: Create Issues for Bug Fix Problem
      // ═══════════════════════════════════════════════════════════════════

      // Issue 1: Backend token refresh
      final issueId1 = await storage.generateIssueId();
      expect(issueId1, equals('I001'));

      final issue1 = Issue(
        id: issueId1,
        problemId: bugProblemId,
        title: 'Implement token refresh logic in auth service',
        status: IssueStatus.pending,
        repo: 'my-backend',
        targetFiles: [
          'src/services/auth.service.ts',
          'src/utils/jwt.utils.ts',
        ],
        description: 'Add automatic token refresh mechanism with sliding window',
        acceptanceCriteria: [
          'Token refresh endpoint created',
          'Refresh triggers when token has <5min remaining',
          'Old refresh token invalidated on use',
        ],
        dependencies: [],
        dependents: ['I002'],
        order: 1,
        context: const IssueContext(
          filesToRead: ['src/services/auth.service.ts'],
          lessonsRelevant: [],
        ),
        tasks: [],
        metadata: const IssueMetadata(
          complexity: Complexity.m,
          risk: 5,
          estimatedFilesChanged: 3,
        ),
        created: DateTime.now().toIso8601String(),
      );

      await storage.saveIssue(issue1);

      // Issue 2: Frontend token refresh integration
      final issueId2 = await storage.generateIssueId();
      final issue2 = Issue(
        id: issueId2,
        problemId: bugProblemId,
        title: 'Integrate token refresh in frontend API client',
        status: IssueStatus.pending,
        repo: 'my-frontend',
        targetFiles: ['src/api/client.ts', 'src/hooks/useAuth.ts'],
        description: 'Update API client to handle token refresh transparently',
        acceptanceCriteria: [
          'API client intercepts 401 and attempts refresh',
          'Queued requests retry after successful refresh',
          'Failed refresh triggers logout',
        ],
        dependencies: [issueId1],
        dependents: [],
        order: 2,
        context: const IssueContext(
          filesToRead: ['src/api/client.ts'],
          lessonsRelevant: [],
        ),
        tasks: [],
        metadata: const IssueMetadata(
          complexity: Complexity.m,
          risk: 4,
          estimatedFilesChanged: 2,
        ),
        created: DateTime.now().toIso8601String(),
      );

      await storage.saveIssue(issue2);

      // Update problem with issue IDs
      await storage.saveProblem(
        savedBugProblem.copyWith(
          issues: [issueId1, issueId2],
          status: ProblemStatus.issuesCreated,
        ),
      );

      // Verify issues
      final issuesByProblem = await storage.listIssuesByProblem(bugProblemId);
      expect(issuesByProblem.length, equals(2));

      // ═══════════════════════════════════════════════════════════════════
      // STEP 5: Create Tasks for Issue 1
      // ═══════════════════════════════════════════════════════════════════

      final taskId1 = await storage.generateTaskId();
      expect(taskId1, equals('T001'));

      final task1 = Task(
        id: taskId1,
        issueId: issueId1,
        problemId: bugProblemId,
        title: 'Implement refresh token rotation',
        status: TaskStatus.pending,
        repo: 'my-backend',
        workingDirectory: '/projects/my-backend',
        prompt: '''
Implement refresh token rotation in auth.service.ts:
1. When a refresh token is used, invalidate it immediately
2. Generate a new refresh token
3. Return both new access token and refresh token
4. Handle concurrent refresh requests gracefully
        ''',
        contextFiles: [
          'src/services/auth.service.ts',
          'src/config/jwt.config.ts',
        ],
        acceptanceCriteria: [
          'Refresh token one-time use',
          'Concurrent requests handled',
          'Audit log for token events',
        ],
        tdd: const TDDInfo(
          enabled: true,
          testFilesCreated: [],
          fixAttempts: 0,
        ),
        created: DateTime.now().toIso8601String(),
      );

      await storage.saveTask(task1);

      // Update issue with task
      final savedIssue1 = await storage.getIssue(issueId1);
      await storage.saveIssue(savedIssue1!.copyWith(tasks: [taskId1]));

      // ═══════════════════════════════════════════════════════════════════
      // STEP 6: Simulate Task Execution
      // ═══════════════════════════════════════════════════════════════════

      // Mark task as running
      var currentTask = await storage.getTask(taskId1);
      await storage.saveTask(currentTask!.copyWith(
        status: TaskStatus.running,
        execution: TaskExecution(
          startedAt: DateTime.now().toIso8601String(),
          agent: 'claude-code',
        ),
      ));

      // Simulate task completion
      currentTask = await storage.getTask(taskId1);
      await storage.saveTask(currentTask!.copyWith(
        status: TaskStatus.completed,
        execution: currentTask.execution?.copyWith(
          completedAt: DateTime.now().toIso8601String(),
          durationSeconds: 180,
        ),
        result: const TaskResult(
          success: true,
          filesModified: [
            FileModification(path: 'src/services/auth.service.ts', action: 'modified'),
            FileModification(path: 'src/utils/jwt.utils.ts', action: 'modified'),
          ],
          testsRun: 15,
          testsPassed: 15,
          commitHash: 'abc123',
        ),
        tdd: const TDDInfo(
          enabled: true,
          testFilesCreated: ['tests/auth.refresh.test.ts'],
          testResults: TestResults(
            initialRun: TestRun(passed: 0, failed: 3, total: 3),
            afterImplementation: TestRun(passed: 3, failed: 0, total: 3),
            fullSuite: TestRun(passed: 156, failed: 0, total: 156),
          ),
          fixAttempts: 0,
        ),
      ));

      // Verify task completed
      final completedTask = await storage.getTask(taskId1);
      expect(completedTask!.status, equals(TaskStatus.completed));
      expect(completedTask.result!.success, isTrue);
      expect(completedTask.result!.testsRun, equals(15));

      // ═══════════════════════════════════════════════════════════════════
      // STEP 7: Add Lesson Learned
      // ═══════════════════════════════════════════════════════════════════

      final lessonId = await storage.generateLessonId();
      final lesson = Lesson(
        id: lessonId,
        date: DateTime.now().toIso8601String(),
        problem: 'Token refresh race condition with concurrent requests',
        solution: 'Use Redis lock to serialize refresh token operations',
        repos: ['my-backend'],
        tags: ['auth', 'concurrency', 'redis'],
      );

      await storage.addLesson(lesson);

      final lessons = await storage.getLessons();
      expect(lessons.lessons.length, equals(1));
      expect(lessons.lessons.first.problem, contains('race condition'));

      // ═══════════════════════════════════════════════════════════════════
      // STEP 8: Update Issue and Problem Status
      // ═══════════════════════════════════════════════════════════════════

      // Mark issue as completed
      final completedIssue = await storage.getIssue(issueId1);
      await storage.saveIssue(completedIssue!.copyWith(status: IssueStatus.completed));

      // Verify workflow state
      final allIssues = await storage.listIssues();
      final completedIssues = allIssues.where((i) => i.status == IssueStatus.completed);
      expect(completedIssues.length, equals(1));

      final allTasks = await storage.listTasks();
      final completedTasks = allTasks.where((t) => t.status == TaskStatus.completed);
      expect(completedTasks.length, equals(1));

      // ═══════════════════════════════════════════════════════════════════
      // STEP 9: Verify Final State
      // ═══════════════════════════════════════════════════════════════════

      final finalConfig = await storage.getConfig();
      expect(finalConfig!.repos.length, equals(3));
      expect(finalConfig.projectName, equals('My Test Project'));

      final finalProblems = await storage.listProblems();
      expect(finalProblems.length, equals(2));

      final finalIssues = await storage.listIssues();
      expect(finalIssues.length, equals(2));

      final finalTasks = await storage.listTasks();
      expect(finalTasks.length, equals(1));

      final finalLessons = await storage.getLessons();
      expect(finalLessons.lessons.length, equals(1));
    });
  });

  group('E2E: Repository Management', () {
    test('Complete repository lifecycle: add → edit → rename → delete', () async {
      // ADD: Create initial config with repos
      var config = await storage.getConfig();
      var baseConfig = config ?? const KanbanConfig();
      var repos = Map<String, RepoConfig>.from(baseConfig.repos);

      repos['repo-a'] = const RepoConfig(
        path: '/path/a',
        type: RepoType.service,
        description: 'Repository A',
        tags: ['tag1'],
      );
      repos['repo-b'] = const RepoConfig(
        path: '/path/b',
        type: RepoType.library,
      );

      await storage.saveConfig(baseConfig.copyWith(repos: repos));
      config = await storage.getConfig();
      expect(config!.repos.length, equals(2));

      // EDIT: Update repo-a
      repos = Map<String, RepoConfig>.from(config.repos);
      repos['repo-a'] = repos['repo-a']!.copyWith(
        description: 'Updated description',
        tags: ['tag1', 'tag2', 'tag3'],
        testCommand: 'npm test',
      );
      await storage.saveConfig(config.copyWith(repos: repos));

      config = await storage.getConfig();
      expect(config!.repos['repo-a']!.description, equals('Updated description'));
      expect(config.repos['repo-a']!.tags.length, equals(3));

      // RENAME: Rename repo-b to repo-new
      repos = Map<String, RepoConfig>.from(config.repos);
      final oldConfig = repos['repo-b']!;
      repos.remove('repo-b');
      repos['repo-new'] = oldConfig;
      await storage.saveConfig(config.copyWith(repos: repos));

      config = await storage.getConfig();
      expect(config!.repos.containsKey('repo-b'), isFalse);
      expect(config.repos.containsKey('repo-new'), isTrue);

      // DELETE: Remove repo-new
      repos = Map<String, RepoConfig>.from(config.repos);
      repos.remove('repo-new');
      await storage.saveConfig(config.copyWith(repos: repos));

      config = await storage.getConfig();
      expect(config!.repos.length, equals(1));
      expect(config.repos.containsKey('repo-a'), isTrue);
    });
  });

  group('E2E: Problem Type Workflows', () {
    test('Bug fix workflow has required fields filled', () async {
      final problem = Problem(
        id: 'P001',
        title: 'Bug in login',
        created: DateTime.now().toIso8601String(),
        status: ProblemStatus.draft,
        type: ProblemType.bugFix,
        spec: const ProblemSpec(
          what: 'Login fails with valid credentials',
          expected: 'User should be logged in',
          actual: 'Error 500 is returned',
          acceptance: ['Login works with valid credentials'],
          constraints: [],
        ),
        metadata: const ProblemMetadata(),
      );

      await storage.saveProblem(problem);
      final saved = await storage.getProblem('P001');

      expect(saved!.type, equals(ProblemType.bugFix));
      expect(saved.spec.what.isNotEmpty, isTrue);
      expect(saved.spec.expected.isNotEmpty, isTrue);
      expect(saved.spec.actual.isNotEmpty, isTrue);
    });

    test('New implementation workflow with acceptance criteria', () async {
      final problem = Problem(
        id: 'P002',
        title: 'Add dark mode',
        created: DateTime.now().toIso8601String(),
        status: ProblemStatus.draft,
        type: ProblemType.newImplementation,
        spec: const ProblemSpec(
          what: 'Users want to toggle between light and dark themes',
          expected: '', // Optional for new implementation
          actual: '', // Not applicable for new implementation
          acceptance: [
            'Toggle button in settings',
            'Theme persists across sessions',
            'All components support both themes',
          ],
          constraints: ['Must use CSS variables'],
        ),
        metadata: const ProblemMetadata(
          estimatedComplexity: Complexity.m,
        ),
      );

      await storage.saveProblem(problem);
      final saved = await storage.getProblem('P002');

      expect(saved!.type, equals(ProblemType.newImplementation));
      expect(saved.spec.acceptance.length, equals(3));
      expect(saved.spec.actual.isEmpty, isTrue); // Not required for new impl
    });
  });

  group('E2E: Data Integrity', () {
    test('All IDs are sequential and unique', () async {
      // Create multiple problems
      for (var i = 0; i < 5; i++) {
        final id = await storage.generateProblemId();
        await storage.saveProblem(Problem(
          id: id,
          title: 'Problem $i',
          created: DateTime.now().toIso8601String(),
          status: ProblemStatus.draft,
          spec: const ProblemSpec(what: '', expected: '', actual: ''),
          metadata: const ProblemMetadata(),
        ));
      }

      final problems = await storage.listProblems();
      final ids = problems.map((p) => p.id).toSet();
      expect(ids.length, equals(5)); // All unique
      expect(ids, containsAll(['P001', 'P002', 'P003', 'P004', 'P005']));
    });

    test('Relationships between entities are maintained', () async {
      // Create problem
      const problemId = 'P001';
      await storage.saveProblem(Problem(
        id: problemId,
        title: 'Test',
        created: DateTime.now().toIso8601String(),
        status: ProblemStatus.draft,
        spec: const ProblemSpec(what: '', expected: '', actual: ''),
        metadata: const ProblemMetadata(),
        issues: ['I001'],
      ));

      // Create issue linked to problem
      const issueId = 'I001';
      await storage.saveIssue(Issue(
        id: issueId,
        problemId: problemId,
        title: 'Test Issue',
        status: IssueStatus.pending,
        repo: 'test-repo',
        targetFiles: [],
        description: '',
        acceptanceCriteria: [],
        dependencies: [],
        dependents: [],
        order: 1,
        context: const IssueContext(filesToRead: [], lessonsRelevant: []),
        tasks: ['T001'],
        metadata: const IssueMetadata(complexity: Complexity.s, risk: 1, estimatedFilesChanged: 1),
        created: DateTime.now().toIso8601String(),
      ));

      // Create task linked to issue and problem
      const taskId = 'T001';
      await storage.saveTask(Task(
        id: taskId,
        issueId: issueId,
        problemId: problemId,
        title: 'Test Task',
        status: TaskStatus.pending,
        repo: 'test-repo',
        workingDirectory: '/path',
        prompt: 'Do something',
        contextFiles: [],
        created: DateTime.now().toIso8601String(),
      ));

      // Verify relationships
      final problem = await storage.getProblem(problemId);
      expect(problem!.issues, contains(issueId));

      final issue = await storage.getIssue(issueId);
      expect(issue!.problemId, equals(problemId));
      expect(issue.tasks, contains(taskId));

      final task = await storage.getTask(taskId);
      expect(task!.issueId, equals(issueId));
      expect(task.problemId, equals(problemId));

      // Cross-check with list queries
      final issuesByProblem = await storage.listIssuesByProblem(problemId);
      expect(issuesByProblem.length, equals(1));

      final tasksByIssue = await storage.listTasksByIssue(issueId);
      expect(tasksByIssue.length, equals(1));
    });
  });

  // ═══════════════════════════════════════════════════════════════════════════
  // PHASE 4 E2E TESTS
  // ═══════════════════════════════════════════════════════════════════════════

  group('E2E: Template Library Workflow', () {
    test('Apply template → Create problem → Verify fields populated', () async {
      // ═══════════════════════════════════════════════════════════════════
      // STEP 1: Get template from built-in library
      // ═══════════════════════════════════════════════════════════════════

      final authTemplate = BuiltInTemplates.findById('tpl_auth_login');
      expect(authTemplate, isNotNull, reason: 'Built-in auth template should exist');
      expect(authTemplate!.isBuiltIn, isTrue);
      expect(authTemplate.category, equals(TemplateCategory.authentication));

      // ═══════════════════════════════════════════════════════════════════
      // STEP 2: Create problem using template fields
      // ═══════════════════════════════════════════════════════════════════

      final problemId = await storage.generateProblemId();

      final problem = Problem(
        id: problemId,
        title: 'Login fails for SSO users',
        created: DateTime.now().toIso8601String(),
        status: ProblemStatus.draft,
        type: authTemplate.defaultType,
        spec: ProblemSpec(
          what: authTemplate.specTemplate.whatPlaceholder.isNotEmpty
              ? authTemplate.specTemplate.whatPlaceholder
              : 'SSO login returns 403 for existing users',
          expected: authTemplate.specTemplate.expectedPlaceholder.isNotEmpty
              ? authTemplate.specTemplate.expectedPlaceholder
              : 'SSO users should be authenticated',
          actual: authTemplate.specTemplate.actualPlaceholder.isNotEmpty
              ? authTemplate.specTemplate.actualPlaceholder
              : 'Users get 403 Forbidden',
          acceptance: authTemplate.specTemplate.acceptanceTemplates.isNotEmpty
              ? authTemplate.specTemplate.acceptanceTemplates
              : ['SSO login works', 'Session created'],
          constraints: authTemplate.specTemplate.constraintTemplates,
        ),
        repos: authTemplate.suggestedRepos,
        metadata: ProblemMetadata(
          estimatedComplexity: authTemplate.defaultComplexity,
          tags: authTemplate.suggestedTags,
        ),
      );

      await storage.saveProblem(problem);

      // ═══════════════════════════════════════════════════════════════════
      // STEP 3: Verify problem was created with template values
      // ═══════════════════════════════════════════════════════════════════

      final savedProblem = await storage.getProblem(problemId);
      expect(savedProblem, isNotNull);
      expect(savedProblem!.type, equals(authTemplate.defaultType));
      expect(savedProblem.metadata.estimatedComplexity, equals(authTemplate.defaultComplexity));
    });

    test('List templates by category', () async {
      // Get templates by category
      final authTemplates = BuiltInTemplates.byCategory(TemplateCategory.authentication);
      expect(authTemplates, isNotEmpty);

      final dbTemplates = BuiltInTemplates.byCategory(TemplateCategory.database);
      expect(dbTemplates, isNotEmpty);

      final apiTemplates = BuiltInTemplates.byCategory(TemplateCategory.api);
      expect(apiTemplates, isNotEmpty);

      // All templates should be built-in
      for (final template in authTemplates) {
        expect(template.isBuiltIn, isTrue);
        expect(template.category, equals(TemplateCategory.authentication));
      }
    });

    test('Template provides useful spec placeholders', () async {
      final securityTemplate = BuiltInTemplates.byCategory(TemplateCategory.security).first;

      // Security templates should have relevant placeholders
      expect(securityTemplate.specTemplate.whatPlaceholder.isNotEmpty ||
             securityTemplate.specTemplate.acceptanceTemplates.isNotEmpty, isTrue);
      expect(securityTemplate.defaultType, isIn([ProblemType.bugFix, ProblemType.newImplementation]));
    });
  });

  group('E2E: Session Recording & Export', () {
    late SessionExportService exportService;

    setUp(() {
      exportService = SessionExportService();
    });

    test('Complete session workflow: create → execute → export', () async {
      // ═══════════════════════════════════════════════════════════════════
      // STEP 1: Create problem, issue, task
      // ═══════════════════════════════════════════════════════════════════

      final problemId = await storage.generateProblemId();
      await storage.saveProblem(Problem(
        id: problemId,
        title: 'Test Problem for Session',
        created: DateTime.now().toIso8601String(),
        status: ProblemStatus.draft,
        type: ProblemType.bugFix,
        spec: const ProblemSpec(
          what: 'Something is broken',
          expected: 'Should work',
          actual: 'Does not work',
        ),
        metadata: const ProblemMetadata(),
      ));

      final issueId = await storage.generateIssueId();
      await storage.saveIssue(Issue(
        id: issueId,
        problemId: problemId,
        title: 'Fix the issue',
        status: IssueStatus.pending,
        repo: 'test-repo',
        targetFiles: ['src/fix.ts'],
        description: 'Fix it',
        acceptanceCriteria: ['It works'],
        dependencies: [],
        dependents: [],
        order: 1,
        context: const IssueContext(),
        tasks: [],
        metadata: const IssueMetadata(complexity: Complexity.s),
        created: DateTime.now().toIso8601String(),
      ));

      final taskId = await storage.generateTaskId();
      await storage.saveTask(Task(
        id: taskId,
        issueId: issueId,
        problemId: problemId,
        title: 'Implement the fix',
        status: TaskStatus.pending,
        repo: 'test-repo',
        workingDirectory: '/test',
        prompt: 'Fix the bug',
        created: DateTime.now().toIso8601String(),
      ));

      // ═══════════════════════════════════════════════════════════════════
      // STEP 2: Create session with transcript and file changes
      // ═══════════════════════════════════════════════════════════════════

      const session = Session(
        id: 'S001',
        taskId: 'T001',
        issueId: 'I001',
        problemId: 'P001',
        title: 'Fix Bug Session',
        status: SessionStatus.completed,
        startedAt: '2026-01-19T10:00:00Z',
        completedAt: '2026-01-19T10:30:00Z',
        transcript: [
          TranscriptMessage(
            id: 'msg1',
            timestamp: '2026-01-19T10:00:00Z',
            role: 'assistant',
            content: 'Starting to analyze the issue...',
          ),
          TranscriptMessage(
            id: 'msg2',
            timestamp: '2026-01-19T10:05:00Z',
            role: 'system',
            content: 'Read file: src/fix.ts',
          ),
          TranscriptMessage(
            id: 'msg3',
            timestamp: '2026-01-19T10:10:00Z',
            role: 'assistant',
            content: 'Found the bug. Implementing fix...',
          ),
          TranscriptMessage(
            id: 'msg4',
            timestamp: '2026-01-19T10:25:00Z',
            role: 'assistant',
            content: 'Fix implemented and tests pass.',
          ),
        ],
        fileChanges: [
          SessionFileChange(
            path: 'src/fix.ts',
            action: 'modified',
            linesAdded: 10,
            linesRemoved: 5,
          ),
          SessionFileChange(
            path: 'src/fix.test.ts',
            action: 'created',
            linesAdded: 25,
          ),
        ],
        testResults: SessionTestResults(passed: 15, failed: 0, total: 15),
      );

      await storage.saveSession(session);

      // ═══════════════════════════════════════════════════════════════════
      // STEP 3: Export session to markdown
      // ═══════════════════════════════════════════════════════════════════

      final markdown = exportService.exportToMarkdown(session);

      // Verify markdown content
      expect(markdown, contains('# Session: Fix Bug Session'));
      expect(markdown, contains('S001'));
      expect(markdown, contains('Completed')); // Status shows "✅ Completed"
      expect(markdown, contains('Transcript'));
      expect(markdown, contains('Starting to analyze'));
      expect(markdown, contains('File Changes'));
      expect(markdown, contains('src/fix.ts'));
      expect(markdown, contains('Test Results'));
      expect(markdown, contains('15'));

      // ═══════════════════════════════════════════════════════════════════
      // STEP 4: Save markdown to file
      // ═══════════════════════════════════════════════════════════════════

      final exportPath = await exportService.saveMarkdownToFile(
        session,
        tempDir.path,
      );

      expect(File(exportPath).existsSync(), isTrue);
      final savedContent = await File(exportPath).readAsString();
      expect(savedContent, contains('Fix Bug Session'));
    });

    test('Session with TDD workflow', () async {
      const session = Session(
        id: 'S002',
        taskId: 'T002',
        issueId: 'I002',
        problemId: 'P002',
        title: 'TDD Session',
        status: SessionStatus.completed,
        startedAt: '2026-01-19T11:00:00Z',
        completedAt: '2026-01-19T11:45:00Z',
        transcript: [
          TranscriptMessage(
            id: 'tdd1',
            timestamp: '2026-01-19T11:00:00Z',
            role: 'assistant',
            content: 'Writing tests first (TDD)...',
          ),
          TranscriptMessage(
            id: 'tdd2',
            timestamp: '2026-01-19T11:10:00Z',
            role: 'system',
            content: 'Tests created: 3 tests, all failing',
          ),
          TranscriptMessage(
            id: 'tdd3',
            timestamp: '2026-01-19T11:25:00Z',
            role: 'assistant',
            content: 'Implementing code to pass tests...',
          ),
          TranscriptMessage(
            id: 'tdd4',
            timestamp: '2026-01-19T11:40:00Z',
            role: 'system',
            content: 'All tests passing',
          ),
        ],
        fileChanges: [],
        testResults: SessionTestResults(passed: 3, failed: 0, total: 3),
      );

      final markdown = exportService.exportToMarkdown(session);

      expect(markdown, contains('TDD'));
      expect(markdown, contains('Writing tests first'));
      expect(markdown, contains('All tests passing'));
    });
  });

  group('E2E: Analytics Data Calculation', () {
    test('Calculate analytics from mixed data', () async {
      // ═══════════════════════════════════════════════════════════════════
      // STEP 1: Create diverse set of problems, issues, tasks
      // ═══════════════════════════════════════════════════════════════════

      // Create problems with different statuses
      final problemStatuses = [
        ProblemStatus.draft,
        ProblemStatus.analyzing,
        ProblemStatus.issuesCreated,
        ProblemStatus.inProgress,
        ProblemStatus.resolved,
      ];

      for (var i = 0; i < problemStatuses.length; i++) {
        final id = await storage.generateProblemId();
        await storage.saveProblem(Problem(
          id: id,
          title: 'Problem ${i + 1}',
          created: DateTime.now().toIso8601String(),
          status: problemStatuses[i],
          type: i % 2 == 0 ? ProblemType.bugFix : ProblemType.newImplementation,
          spec: const ProblemSpec(what: '', expected: '', actual: ''),
          metadata: const ProblemMetadata(),
        ));
      }

      // Create issues with different statuses and complexities
      final issueStatuses = [
        IssueStatus.pending,
        IssueStatus.pending,
        IssueStatus.ready,
        IssueStatus.inProgress,
        IssueStatus.completed,
        IssueStatus.completed,
        IssueStatus.completed,
      ];
      final complexities = [
        Complexity.s, Complexity.s, Complexity.m, Complexity.m,
        Complexity.m, Complexity.l, Complexity.xl,
      ];

      for (var i = 0; i < issueStatuses.length; i++) {
        final id = await storage.generateIssueId();
        await storage.saveIssue(Issue(
          id: id,
          problemId: 'P001',
          title: 'Issue ${i + 1}',
          status: issueStatuses[i],
          repo: i % 3 == 0 ? 'repo-a' : (i % 3 == 1 ? 'repo-b' : 'repo-c'),
          targetFiles: [],
          description: '',
          acceptanceCriteria: [],
          dependencies: [],
          dependents: [],
          order: i + 1,
          context: const IssueContext(),
          tasks: [],
          metadata: IssueMetadata(complexity: complexities[i]),
          created: DateTime.now().toIso8601String(),
        ));
      }

      // Create tasks with different statuses
      final taskStatuses = [
        TaskStatus.pending,
        TaskStatus.running,
        TaskStatus.completed,
        TaskStatus.completed,
        TaskStatus.failed,
      ];

      for (var i = 0; i < taskStatuses.length; i++) {
        final id = await storage.generateTaskId();
        await storage.saveTask(Task(
          id: id,
          issueId: 'I001',
          problemId: 'P001',
          title: 'Task ${i + 1}',
          status: taskStatuses[i],
          repo: i % 2 == 0 ? 'repo-a' : 'repo-b',
          workingDirectory: '/test',
          prompt: 'Do task',
          created: DateTime.now().toIso8601String(),
        ));
      }

      // ═══════════════════════════════════════════════════════════════════
      // STEP 2: Calculate analytics
      // ═══════════════════════════════════════════════════════════════════

      final problems = await storage.listProblems();
      final issues = await storage.listIssues();
      final tasks = await storage.listTasks();

      // Problem status breakdown
      final problemStatusCounts = <ProblemStatus, int>{};
      for (final p in problems) {
        problemStatusCounts[p.status] = (problemStatusCounts[p.status] ?? 0) + 1;
      }
      expect(problemStatusCounts[ProblemStatus.draft], equals(1));
      expect(problemStatusCounts[ProblemStatus.resolved], equals(1));

      // Issue status breakdown
      final issueStatusCounts = <IssueStatus, int>{};
      for (final i in issues) {
        issueStatusCounts[i.status] = (issueStatusCounts[i.status] ?? 0) + 1;
      }
      expect(issueStatusCounts[IssueStatus.pending], equals(2));
      expect(issueStatusCounts[IssueStatus.completed], equals(3));

      // Task status breakdown
      final taskStatusCounts = <TaskStatus, int>{};
      for (final t in tasks) {
        taskStatusCounts[t.status] = (taskStatusCounts[t.status] ?? 0) + 1;
      }
      expect(taskStatusCounts[TaskStatus.completed], equals(2));
      expect(taskStatusCounts[TaskStatus.failed], equals(1));

      // ═══════════════════════════════════════════════════════════════════
      // STEP 3: Calculate derived metrics
      // ═══════════════════════════════════════════════════════════════════

      // Completion percentage for tasks
      final completedTasks = tasks.where((t) => t.status == TaskStatus.completed).length;
      final completionPercentage = (completedTasks / tasks.length * 100).round();
      expect(completionPercentage, equals(40)); // 2 out of 5

      // Success rate (completed / (completed + failed))
      final failedTasks = tasks.where((t) => t.status == TaskStatus.failed).length;
      final successRate = (completedTasks / (completedTasks + failedTasks) * 100).round();
      expect(successRate, greaterThan(60)); // Should be ~66%

      // Complexity distribution
      final complexityCounts = <Complexity, int>{};
      for (final i in issues) {
        final c = i.metadata.complexity;
        complexityCounts[c] = (complexityCounts[c] ?? 0) + 1;
      }
      expect(complexityCounts[Complexity.s], equals(2));
      expect(complexityCounts[Complexity.m], equals(3));
      expect(complexityCounts[Complexity.l], equals(1));
      expect(complexityCounts[Complexity.xl], equals(1));

      // Repository distribution
      final repoCounts = <String, int>{};
      for (final t in tasks) {
        repoCounts[t.repo] = (repoCounts[t.repo] ?? 0) + 1;
      }
      expect(repoCounts['repo-a'], equals(3));
      expect(repoCounts['repo-b'], equals(2));
    });

    test('Analytics with empty data', () async {
      // Verify analytics work with no data
      final problems = await storage.listProblems();
      final issues = await storage.listIssues();
      final tasks = await storage.listTasks();

      expect(problems, isEmpty);
      expect(issues, isEmpty);
      expect(tasks, isEmpty);

      // Calculations should handle empty data gracefully
      final completedTasks = tasks.where((t) => t.status == TaskStatus.completed).length;
      expect(completedTasks, equals(0));

      // Avoid division by zero
      final completionPercentage = tasks.isEmpty ? 0 : (completedTasks / tasks.length * 100).round();
      expect(completionPercentage, equals(0));
    });
  });

  group('E2E: TDD Workflow Integration', () {
    test('Task with TDD enabled executes test-first workflow', () async {
      // Create task with TDD enabled
      final taskId = await storage.generateTaskId();

      final task = Task(
        id: taskId,
        issueId: 'I001',
        problemId: 'P001',
        title: 'Add validation function',
        status: TaskStatus.pending,
        repo: 'test-repo',
        workingDirectory: '/test',
        prompt: 'Add email validation function',
        tdd: const TDDInfo(
          enabled: true,
          testFilesCreated: [],
          fixAttempts: 0,
        ),
        created: DateTime.now().toIso8601String(),
      );

      await storage.saveTask(task);

      // Simulate TDD workflow: tests written first
      var currentTask = await storage.getTask(taskId);
      await storage.saveTask(currentTask!.copyWith(
        status: TaskStatus.running,
        tdd: const TDDInfo(
          enabled: true,
          testFilesCreated: ['test/validation.test.ts'],
          testResults: TestResults(
            initialRun: TestRun(passed: 0, failed: 3, total: 3),
          ),
          fixAttempts: 0,
        ),
      ));

      // Verify initial tests fail
      currentTask = await storage.getTask(taskId);
      expect(currentTask!.tdd!.testResults!.initialRun!.failed, equals(3));
      expect(currentTask.tdd!.testResults!.initialRun!.passed, equals(0));

      // Simulate implementation
      await storage.saveTask(currentTask.copyWith(
        tdd: TDDInfo(
          enabled: true,
          testFilesCreated: currentTask.tdd!.testFilesCreated,
          testResults: const TestResults(
            initialRun: TestRun(passed: 0, failed: 3, total: 3),
            afterImplementation: TestRun(passed: 3, failed: 0, total: 3),
            fullSuite: TestRun(passed: 100, failed: 0, total: 100),
          ),
          fixAttempts: 0,
        ),
      ));

      // Verify tests pass after implementation
      currentTask = await storage.getTask(taskId);
      expect(currentTask!.tdd!.testResults!.afterImplementation!.passed, equals(3));
      expect(currentTask.tdd!.testResults!.fullSuite!.passed, equals(100));

      // Complete task
      await storage.saveTask(currentTask.copyWith(
        status: TaskStatus.completed,
        result: const TaskResult(
          success: true,
          filesModified: [
            FileModification(path: 'src/validation.ts', action: 'created'),
            FileModification(path: 'test/validation.test.ts', action: 'created'),
          ],
          testsRun: 100,
          testsPassed: 100,
        ),
      ));

      // Verify final state
      final completedTask = await storage.getTask(taskId);
      expect(completedTask!.status, equals(TaskStatus.completed));
      expect(completedTask.tdd!.enabled, isTrue);
      expect(completedTask.result!.testsRun, equals(100));
      expect(completedTask.result!.testsPassed, equals(100));
    });

    test('TDD task with fix attempts', () async {
      final taskId = await storage.generateTaskId();

      final task = Task(
        id: taskId,
        issueId: 'I001',
        problemId: 'P001',
        title: 'Fix complex bug',
        status: TaskStatus.pending,
        repo: 'test-repo',
        workingDirectory: '/test',
        prompt: 'Fix the complex bug',
        tdd: const TDDInfo(
          enabled: true,
          testFilesCreated: [],
          fixAttempts: 0,
        ),
        created: DateTime.now().toIso8601String(),
      );

      await storage.saveTask(task);

      // Simulate first attempt fails
      var currentTask = await storage.getTask(taskId);
      await storage.saveTask(currentTask!.copyWith(
        status: TaskStatus.running,
        tdd: const TDDInfo(
          enabled: true,
          testFilesCreated: ['test/bug.test.ts'],
          testResults: TestResults(
            initialRun: TestRun(passed: 0, failed: 5, total: 5),
            afterImplementation: TestRun(passed: 3, failed: 2, total: 5),
          ),
          fixAttempts: 1,
        ),
      ));

      // Verify fix attempt recorded
      currentTask = await storage.getTask(taskId);
      expect(currentTask!.tdd!.fixAttempts, equals(1));
      expect(currentTask.tdd!.testResults!.afterImplementation!.failed, equals(2));

      // Second attempt succeeds
      await storage.saveTask(currentTask.copyWith(
        tdd: const TDDInfo(
          enabled: true,
          testFilesCreated: ['test/bug.test.ts'],
          testResults: TestResults(
            initialRun: TestRun(passed: 0, failed: 5, total: 5),
            afterImplementation: TestRun(passed: 5, failed: 0, total: 5),
            fullSuite: TestRun(passed: 200, failed: 0, total: 200),
          ),
          fixAttempts: 2,
        ),
        status: TaskStatus.completed,
      ));

      // Verify final state
      final completedTask = await storage.getTask(taskId);
      expect(completedTask!.tdd!.fixAttempts, equals(2));
      expect(completedTask.tdd!.testResults!.afterImplementation!.passed, equals(5));
    });
  });
}
