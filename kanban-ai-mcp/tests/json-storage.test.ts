import { describe, it, expect, beforeEach, afterEach } from 'vitest';
import { JsonStorage } from '../src/storage/json-storage.js';
import { rm, mkdir } from 'node:fs/promises';
import { join } from 'node:path';
import { tmpdir } from 'node:os';
import type { Problem, Issue, Task, Lesson } from '../src/types.js';

describe('JsonStorage', () => {
  let storage: JsonStorage;
  let testDir: string;

  beforeEach(async () => {
    // Create a unique temp directory for each test
    testDir = join(tmpdir(), `kanban-test-${Date.now()}-${Math.random().toString(36).slice(2)}`);
    await mkdir(testDir, { recursive: true });
    storage = new JsonStorage(testDir);
    await storage.initialize();
  });

  afterEach(async () => {
    // Clean up temp directory
    try {
      await rm(testDir, { recursive: true, force: true });
    } catch {
      // Ignore cleanup errors
    }
  });

  // ═══════════════════════════════════════════════════════════════════
  // INITIALIZATION TESTS
  // ═══════════════════════════════════════════════════════════════════

  describe('initialize', () => {
    it('should create all required directories', async () => {
      const { access, constants } = await import('node:fs/promises');

      const dirs = [
        testDir,
        join(testDir, 'problems'),
        join(testDir, 'issues'),
        join(testDir, 'tasks'),
        join(testDir, 'memory'),
        join(testDir, 'sessions'),
      ];

      for (const dir of dirs) {
        await expect(access(dir, constants.F_OK)).resolves.toBeUndefined();
      }
    });

    it('should create lessons.json if it does not exist', async () => {
      const lessons = await storage.getLessons();
      expect(lessons).toEqual({ lessons: [] });
    });
  });

  // ═══════════════════════════════════════════════════════════════════
  // PROBLEM TESTS
  // ═══════════════════════════════════════════════════════════════════

  describe('Problem operations', () => {
    const createTestProblem = (id: string): Problem => ({
      id,
      title: `Test Problem ${id}`,
      created: new Date().toISOString(),
      status: 'draft',
      spec: {
        what: 'Test what',
        expected: 'Test expected',
        actual: 'Test actual',
        acceptance: ['Acceptance 1'],
        constraints: ['Constraint 1'],
      },
      repos: ['repo1', 'repo2'],
      docs: [],
      attachments: [],
      issues: [],
      metadata: {
        estimatedComplexity: 'M',
        riskScore: 5,
        tags: ['test'],
      },
    });

    it('should save and retrieve a problem', async () => {
      const problem = createTestProblem('P001');
      await storage.saveProblem(problem);

      const retrieved = await storage.getProblem('P001');
      expect(retrieved).not.toBeNull();
      expect(retrieved?.id).toBe('P001');
      expect(retrieved?.title).toBe('Test Problem P001');
      expect(retrieved?.spec.what).toBe('Test what');
    });

    it('should return null for non-existent problem', async () => {
      const retrieved = await storage.getProblem('NONEXISTENT');
      expect(retrieved).toBeNull();
    });

    it('should list all problems sorted by creation date (newest first)', async () => {
      const p1 = createTestProblem('P001');
      p1.created = '2026-01-01T00:00:00Z';

      const p2 = createTestProblem('P002');
      p2.created = '2026-01-02T00:00:00Z';

      await storage.saveProblem(p1);
      await storage.saveProblem(p2);

      const problems = await storage.listProblems();
      expect(problems).toHaveLength(2);
      expect(problems[0].id).toBe('P002'); // Newer first
      expect(problems[1].id).toBe('P001');
    });

    it('should delete a problem', async () => {
      const problem = createTestProblem('P001');
      await storage.saveProblem(problem);

      const deleted = await storage.deleteProblem('P001');
      expect(deleted).toBe(true);

      const retrieved = await storage.getProblem('P001');
      expect(retrieved).toBeNull();
    });

    it('should return false when deleting non-existent problem', async () => {
      const deleted = await storage.deleteProblem('NONEXISTENT');
      expect(deleted).toBe(false);
    });

    it('should generate sequential problem IDs', async () => {
      const id1 = await storage.generateProblemId();
      expect(id1).toBe('P001');

      await storage.saveProblem(createTestProblem('P001'));

      const id2 = await storage.generateProblemId();
      expect(id2).toBe('P002');
    });
  });

  // ═══════════════════════════════════════════════════════════════════
  // ISSUE TESTS
  // ═══════════════════════════════════════════════════════════════════

  describe('Issue operations', () => {
    const createTestIssue = (id: string, problemId: string, order: number = 1): Issue => ({
      id,
      problemId,
      title: `Test Issue ${id}`,
      status: 'pending',
      repo: 'test-repo',
      targetFiles: ['src/test.ts'],
      description: 'Test description',
      acceptanceCriteria: ['Criteria 1'],
      dependencies: [],
      dependents: [],
      order,
      context: {
        filesToRead: ['src/test.ts'],
        lessonsRelevant: [],
      },
      tasks: [],
      metadata: {
        complexity: 'S',
        risk: 3,
        estimatedFilesChanged: 1,
      },
      created: new Date().toISOString(),
    });

    it('should save and retrieve an issue', async () => {
      const issue = createTestIssue('I001', 'P001');
      await storage.saveIssue(issue);

      const retrieved = await storage.getIssue('I001');
      expect(retrieved).not.toBeNull();
      expect(retrieved?.id).toBe('I001');
      expect(retrieved?.problemId).toBe('P001');
    });

    it('should list issues sorted by order', async () => {
      await storage.saveIssue(createTestIssue('I001', 'P001', 2));
      await storage.saveIssue(createTestIssue('I002', 'P001', 1));

      const issues = await storage.listIssues();
      expect(issues).toHaveLength(2);
      expect(issues[0].id).toBe('I002'); // Order 1 first
      expect(issues[1].id).toBe('I001'); // Order 2 second
    });

    it('should list issues by problem', async () => {
      await storage.saveIssue(createTestIssue('I001', 'P001'));
      await storage.saveIssue(createTestIssue('I002', 'P002'));
      await storage.saveIssue(createTestIssue('I003', 'P001'));

      const issues = await storage.listIssuesByProblem('P001');
      expect(issues).toHaveLength(2);
      expect(issues.every(i => i.problemId === 'P001')).toBe(true);
    });

    it('should generate sequential issue IDs', async () => {
      const id1 = await storage.generateIssueId();
      expect(id1).toBe('I001');

      await storage.saveIssue(createTestIssue('I001', 'P001'));

      const id2 = await storage.generateIssueId();
      expect(id2).toBe('I002');
    });
  });

  // ═══════════════════════════════════════════════════════════════════
  // TASK TESTS
  // ═══════════════════════════════════════════════════════════════════

  describe('Task operations', () => {
    const createTestTask = (id: string, issueId: string, status: Task['status'] = 'pending'): Task => ({
      id,
      issueId,
      problemId: 'P001',
      title: `Test Task ${id}`,
      status,
      repo: 'test-repo',
      workingDirectory: '/test/path',
      prompt: 'Test prompt',
      contextFiles: ['src/test.ts'],
      created: new Date().toISOString(),
    });

    it('should save and retrieve a task', async () => {
      const task = createTestTask('T001', 'I001');
      await storage.saveTask(task);

      const retrieved = await storage.getTask('T001');
      expect(retrieved).not.toBeNull();
      expect(retrieved?.id).toBe('T001');
      expect(retrieved?.issueId).toBe('I001');
    });

    it('should list tasks sorted by creation date', async () => {
      const t1 = createTestTask('T001', 'I001');
      t1.created = '2026-01-01T00:00:00Z';

      const t2 = createTestTask('T002', 'I001');
      t2.created = '2026-01-02T00:00:00Z';

      await storage.saveTask(t1);
      await storage.saveTask(t2);

      const tasks = await storage.listTasks();
      expect(tasks).toHaveLength(2);
      expect(tasks[0].id).toBe('T001'); // Older first
    });

    it('should list tasks by issue', async () => {
      await storage.saveTask(createTestTask('T001', 'I001'));
      await storage.saveTask(createTestTask('T002', 'I002'));
      await storage.saveTask(createTestTask('T003', 'I001'));

      const tasks = await storage.listTasksByIssue('I001');
      expect(tasks).toHaveLength(2);
      expect(tasks.every(t => t.issueId === 'I001')).toBe(true);
    });

    it('should list tasks by status', async () => {
      await storage.saveTask(createTestTask('T001', 'I001', 'pending'));
      await storage.saveTask(createTestTask('T002', 'I001', 'running'));
      await storage.saveTask(createTestTask('T003', 'I001', 'pending'));

      const pendingTasks = await storage.listTasksByStatus('pending');
      expect(pendingTasks).toHaveLength(2);
      expect(pendingTasks.every(t => t.status === 'pending')).toBe(true);
    });

    it('should get next pending task respecting dependencies', async () => {
      // Create issues with dependencies
      const issue1: Issue = {
        id: 'I001',
        problemId: 'P001',
        title: 'Issue 1',
        status: 'pending',
        repo: 'test',
        targetFiles: [],
        description: '',
        acceptanceCriteria: [],
        dependencies: [],
        dependents: ['I002'],
        order: 1,
        context: { filesToRead: [], lessonsRelevant: [] },
        tasks: ['T001'],
        metadata: { complexity: 'S', risk: 1, estimatedFilesChanged: 1 },
        created: new Date().toISOString(),
      };

      const issue2: Issue = {
        ...issue1,
        id: 'I002',
        title: 'Issue 2',
        dependencies: ['I001'],
        dependents: [],
        order: 2,
        tasks: ['T002'],
      };

      await storage.saveIssue(issue1);
      await storage.saveIssue(issue2);

      await storage.saveTask(createTestTask('T001', 'I001'));
      await storage.saveTask(createTestTask('T002', 'I002'));

      // T001 should be next because I002 depends on I001
      const nextTask = await storage.getNextPendingTask();
      expect(nextTask).not.toBeNull();
      expect(nextTask?.id).toBe('T001');
    });

    it('should return null when no pending tasks', async () => {
      await storage.saveTask(createTestTask('T001', 'I001', 'completed'));

      const nextTask = await storage.getNextPendingTask();
      expect(nextTask).toBeNull();
    });
  });

  // ═══════════════════════════════════════════════════════════════════
  // LESSONS TESTS
  // ═══════════════════════════════════════════════════════════════════

  describe('Lessons operations', () => {
    const createTestLesson = (id: string): Lesson => ({
      id,
      date: new Date().toISOString(),
      problem: 'Test problem',
      solution: 'Test solution',
      repos: ['repo1'],
      tags: ['tag1', 'tag2'],
    });

    it('should add and retrieve lessons', async () => {
      const lesson = createTestLesson('L001');
      await storage.addLesson(lesson);

      const store = await storage.getLessons();
      expect(store.lessons).toHaveLength(1);
      expect(store.lessons[0].id).toBe('L001');
    });

    it('should find lessons by tags', async () => {
      const l1 = createTestLesson('L001');
      l1.tags = ['auth', 'security'];

      const l2 = createTestLesson('L002');
      l2.tags = ['database', 'performance'];

      await storage.addLesson(l1);
      await storage.addLesson(l2);

      const authLessons = await storage.findLessonsByTags(['auth']);
      expect(authLessons).toHaveLength(1);
      expect(authLessons[0].id).toBe('L001');
    });

    it('should find lessons by repos', async () => {
      const l1 = createTestLesson('L001');
      l1.repos = ['backend'];

      const l2 = createTestLesson('L002');
      l2.repos = ['frontend'];

      await storage.addLesson(l1);
      await storage.addLesson(l2);

      const beLessons = await storage.findLessonsByRepos(['backend']);
      expect(beLessons).toHaveLength(1);
      expect(beLessons[0].id).toBe('L001');
    });

    it('should generate sequential lesson IDs', async () => {
      const id1 = await storage.generateLessonId();
      expect(id1).toBe('L001');

      await storage.addLesson(createTestLesson('L001'));

      const id2 = await storage.generateLessonId();
      expect(id2).toBe('L002');
    });
  });

  // ═══════════════════════════════════════════════════════════════════
  // CONFIG TESTS
  // ═══════════════════════════════════════════════════════════════════

  describe('Config operations', () => {
    it('should save and retrieve config', async () => {
      const config = {
        version: '1.0.0',
        projectName: 'Test Project',
        repos: {
          'test-repo': {
            path: '/test/path',
            tags: ['backend'],
            type: 'service' as const,
            description: 'Test repo',
            descriptionUpdated: new Date().toISOString(),
          },
        },
        checkpoints: [],
        kanbanColumns: ['Backlog', 'Done'],
        defaultAgent: 'claude-code',
      };

      await storage.saveConfig(config);

      const retrieved = await storage.getConfig();
      expect(retrieved).not.toBeNull();
      expect(retrieved?.projectName).toBe('Test Project');
      expect(retrieved?.repos['test-repo']).toBeDefined();
    });

    it('should get repo config', async () => {
      const config = {
        version: '1.0.0',
        projectName: 'Test',
        repos: {
          'my-repo': {
            path: '/my/path',
            tags: [],
            type: 'service' as const,
            description: 'My repo',
            descriptionUpdated: new Date().toISOString(),
            testCommand: 'npm test',
          },
        },
        checkpoints: [],
        kanbanColumns: [],
        defaultAgent: 'claude-code',
      };

      await storage.saveConfig(config);

      const repoConfig = await storage.getRepoConfig('my-repo');
      expect(repoConfig).not.toBeNull();
      expect(repoConfig?.path).toBe('/my/path');
      expect(repoConfig?.testCommand).toBe('npm test');
    });

    it('should return null for non-existent repo config', async () => {
      const repoConfig = await storage.getRepoConfig('nonexistent');
      expect(repoConfig).toBeNull();
    });
  });
});
