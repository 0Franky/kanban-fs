import { describe, it, expect, beforeEach, afterEach } from 'vitest';
import { JsonStorage } from '../src/storage/json-storage.js';
import { KanbanTools } from '../src/tools/kanban-tools.js';
import { rm, mkdir } from 'node:fs/promises';
import { join } from 'node:path';
import { tmpdir } from 'node:os';
import type { Problem, Issue, Task } from '../src/types.js';

describe('KanbanTools', () => {
  let storage: JsonStorage;
  let tools: KanbanTools;
  let testDir: string;

  beforeEach(async () => {
    testDir = join(tmpdir(), `kanban-tools-test-${Date.now()}-${Math.random().toString(36).slice(2)}`);
    await mkdir(testDir, { recursive: true });
    storage = new JsonStorage(testDir);
    await storage.initialize();
    tools = new KanbanTools(storage);

    // Setup config for tests
    await storage.saveConfig({
      version: '1.0.0',
      projectName: 'Test',
      repos: {
        'test-repo': {
          path: '/test/repo',
          tags: ['backend'],
          type: 'service',
          description: 'Test repo',
          descriptionUpdated: new Date().toISOString(),
        },
      },
      checkpoints: [],
      kanbanColumns: ['Backlog', 'Todo', 'In Progress', 'Done'],
      defaultAgent: 'claude-code',
    });
  });

  afterEach(async () => {
    try {
      await rm(testDir, { recursive: true, force: true });
    } catch {
      // Ignore cleanup errors
    }
  });

  // Helper to create test data
  const createProblem = async (id: string): Promise<Problem> => {
    const problem: Problem = {
      id,
      title: `Problem ${id}`,
      created: new Date().toISOString(),
      status: 'draft',
      spec: {
        what: 'Test',
        expected: 'Expected',
        actual: 'Actual',
        acceptance: [],
        constraints: [],
      },
      repos: ['test-repo'],
      docs: [],
      attachments: [],
      issues: [],
      metadata: {
        estimatedComplexity: 'M',
        riskScore: 5,
        tags: ['test'],
      },
    };
    await storage.saveProblem(problem);
    return problem;
  };

  const createIssue = async (id: string, problemId: string, deps: string[] = []): Promise<Issue> => {
    const issue: Issue = {
      id,
      problemId,
      title: `Issue ${id}`,
      status: 'pending',
      repo: 'test-repo',
      targetFiles: ['src/test.ts'],
      description: 'Test issue',
      acceptanceCriteria: ['Done when tested'],
      dependencies: deps,
      dependents: [],
      order: parseInt(id.replace('I', ''), 10),
      context: { filesToRead: [], lessonsRelevant: [] },
      tasks: [],
      metadata: { complexity: 'S', risk: 3, estimatedFilesChanged: 1 },
      created: new Date().toISOString(),
    };
    await storage.saveIssue(issue);
    return issue;
  };

  const createTask = async (id: string, issueId: string, problemId: string, status: Task['status'] = 'pending'): Promise<Task> => {
    const task: Task = {
      id,
      issueId,
      problemId,
      title: `Task ${id}`,
      status,
      repo: 'test-repo',
      workingDirectory: '/test/repo',
      prompt: 'Do something',
      contextFiles: [],
      created: new Date().toISOString(),
    };
    await storage.saveTask(task);
    return task;
  };

  // ═══════════════════════════════════════════════════════════════════
  // GET NEXT TASK TESTS
  // ═══════════════════════════════════════════════════════════════════

  describe('getNextTask', () => {
    it('should return null when no tasks exist', async () => {
      const result = await tools.getNextTask();
      expect(result.task).toBeNull();
      expect(result.message).toContain('No pending tasks');
    });

    it('should return pending task', async () => {
      await createProblem('P001');
      await createIssue('I001', 'P001');
      await createTask('T001', 'I001', 'P001', 'pending');

      const result = await tools.getNextTask();
      expect(result.task).not.toBeNull();
      expect(result.task?.id).toBe('T001');
    });

    it('should not return completed tasks', async () => {
      await createProblem('P001');
      await createIssue('I001', 'P001');
      await createTask('T001', 'I001', 'P001', 'completed');

      const result = await tools.getNextTask();
      expect(result.task).toBeNull();
    });

    it('should respect issue dependencies', async () => {
      await createProblem('P001');
      await createIssue('I001', 'P001');
      await createIssue('I002', 'P001', ['I001']); // I002 depends on I001

      await createTask('T001', 'I001', 'P001', 'pending');
      await createTask('T002', 'I002', 'P001', 'pending');

      // Should return T001 first because I002 depends on I001
      const result = await tools.getNextTask();
      expect(result.task?.id).toBe('T001');
    });
  });

  // ═══════════════════════════════════════════════════════════════════
  // GET TASK TESTS
  // ═══════════════════════════════════════════════════════════════════

  describe('getTask', () => {
    it('should return task with full context', async () => {
      await createProblem('P001');
      await createIssue('I001', 'P001');
      await createTask('T001', 'I001', 'P001');

      const result = await tools.getTask('T001');
      expect(result).not.toBeNull();
      expect(result?.task.id).toBe('T001');
      expect(result?.context.problem.id).toBe('P001');
      expect(result?.context.issue.id).toBe('I001');
      expect(result?.context.repoConfig).toBeDefined();
    });

    it('should return null for non-existent task', async () => {
      const result = await tools.getTask('NONEXISTENT');
      expect(result).toBeNull();
    });

    it('should include relevant lessons', async () => {
      const problem = await createProblem('P001');
      problem.metadata.tags = ['auth'];
      await storage.saveProblem(problem);

      await createIssue('I001', 'P001');
      await createTask('T001', 'I001', 'P001');

      // Add a relevant lesson
      await storage.addLesson({
        id: 'L001',
        date: new Date().toISOString(),
        problem: 'Auth issue',
        solution: 'Use JWT',
        repos: ['test-repo'],
        tags: ['auth'],
      });

      const result = await tools.getTask('T001');
      expect(result?.context.relevantLessons).toHaveLength(1);
      expect(result?.context.relevantLessons[0].id).toBe('L001');
    });
  });

  // ═══════════════════════════════════════════════════════════════════
  // UPDATE TASK STATUS TESTS
  // ═══════════════════════════════════════════════════════════════════

  describe('updateTaskStatus', () => {
    it('should update task status to running', async () => {
      await createProblem('P001');
      await createIssue('I001', 'P001');
      await createTask('T001', 'I001', 'P001');

      const result = await tools.updateTaskStatus('T001', 'running');
      expect(result?.status).toBe('running');
      expect(result?.execution?.startedAt).toBeDefined();
      expect(result?.execution?.agent).toBe('claude-code');
    });

    it('should update task status to completed with result', async () => {
      await createProblem('P001');
      await createIssue('I001', 'P001');
      const task = await createTask('T001', 'I001', 'P001');

      // First set to running
      await tools.updateTaskStatus('T001', 'running');

      // Then complete
      const result = await tools.updateTaskStatus('T001', 'completed', {
        success: true,
        filesModified: [{ path: 'src/test.ts', action: 'modified' }],
        testsRun: 10,
        testsPassed: 10,
      });

      expect(result?.status).toBe('completed');
      expect(result?.result?.success).toBe(true);
      expect(result?.result?.filesModified).toHaveLength(1);
      expect(result?.execution?.completedAt).toBeDefined();
      expect(result?.execution?.durationSeconds).toBeDefined();
    });

    it('should auto-complete issue when all tasks complete', async () => {
      await createProblem('P001');
      const issue = await createIssue('I001', 'P001');
      issue.tasks = ['T001'];
      await storage.saveIssue(issue);

      await createTask('T001', 'I001', 'P001');

      await tools.updateTaskStatus('T001', 'completed', { success: true });

      // Check issue status
      const updatedIssue = await storage.getIssue('I001');
      expect(updatedIssue?.status).toBe('completed');
    });

    it('should auto-resolve problem when all issues complete', async () => {
      const problem = await createProblem('P001');
      problem.issues = ['I001'];
      await storage.saveProblem(problem);

      const issue = await createIssue('I001', 'P001');
      issue.tasks = ['T001'];
      await storage.saveIssue(issue);

      await createTask('T001', 'I001', 'P001');

      await tools.updateTaskStatus('T001', 'completed', { success: true });

      // Check problem status
      const updatedProblem = await storage.getProblem('P001');
      expect(updatedProblem?.status).toBe('resolved');
    });

    it('should return null for non-existent task', async () => {
      const result = await tools.updateTaskStatus('NONEXISTENT', 'running');
      expect(result).toBeNull();
    });
  });

  // ═══════════════════════════════════════════════════════════════════
  // LESSONS TESTS
  // ═══════════════════════════════════════════════════════════════════

  describe('Lessons', () => {
    it('should add a lesson', async () => {
      const lesson = await tools.addLesson(
        'Problem description',
        'Solution description',
        ['test-repo'],
        ['tag1', 'tag2']
      );

      expect(lesson.id).toBe('L001');
      expect(lesson.problem).toBe('Problem description');
      expect(lesson.solution).toBe('Solution description');
    });

    it('should get lessons by tags', async () => {
      await tools.addLesson('P1', 'S1', [], ['auth']);
      await tools.addLesson('P2', 'S2', [], ['database']);

      const lessons = await tools.getLessons(['auth']);
      expect(lessons).toHaveLength(1);
      expect(lessons[0].tags).toContain('auth');
    });

    it('should get lessons by repos', async () => {
      await tools.addLesson('P1', 'S1', ['backend'], []);
      await tools.addLesson('P2', 'S2', ['frontend'], []);

      const lessons = await tools.getLessons(undefined, ['backend']);
      expect(lessons).toHaveLength(1);
      expect(lessons[0].repos).toContain('backend');
    });
  });

  // ═══════════════════════════════════════════════════════════════════
  // CREATE ISSUE TESTS
  // ═══════════════════════════════════════════════════════════════════

  describe('createIssue', () => {
    it('should create an issue and link to problem', async () => {
      await createProblem('P001');

      const issue = await tools.createIssue({
        problem_id: 'P001',
        title: 'New Issue',
        repo: 'test-repo',
        description: 'Issue description',
        target_files: ['src/test.ts'],
        complexity: 'M',
      });

      expect(issue.id).toBe('I001');
      expect(issue.problemId).toBe('P001');
      expect(issue.title).toBe('New Issue');

      // Check problem was updated
      const problem = await storage.getProblem('P001');
      expect(problem?.issues).toContain('I001');
    });

    it('should throw for non-existent problem', async () => {
      await expect(tools.createIssue({
        problem_id: 'NONEXISTENT',
        title: 'Test',
        repo: 'test-repo',
        description: 'Test',
      })).rejects.toThrow('not found');
    });
  });

  // ═══════════════════════════════════════════════════════════════════
  // CREATE TASK TESTS
  // ═══════════════════════════════════════════════════════════════════

  describe('createTask', () => {
    it('should create a task and link to issue', async () => {
      await createProblem('P001');
      await createIssue('I001', 'P001');

      const task = await tools.createTask({
        issue_id: 'I001',
        title: 'New Task',
        prompt: 'Do something',
        tdd_enabled: true,
      });

      expect(task.id).toBe('T001');
      expect(task.issueId).toBe('I001');
      expect(task.tdd?.enabled).toBe(true);

      // Check issue was updated
      const issue = await storage.getIssue('I001');
      expect(issue?.tasks).toContain('T001');
    });

    it('should throw for non-existent issue', async () => {
      await expect(tools.createTask({
        issue_id: 'NONEXISTENT',
        title: 'Test',
        prompt: 'Test',
      })).rejects.toThrow('not found');
    });
  });

  // ═══════════════════════════════════════════════════════════════════
  // STATUS UPDATE TESTS
  // ═══════════════════════════════════════════════════════════════════

  describe('updateIssueStatus', () => {
    it('should update issue status', async () => {
      await createProblem('P001');
      await createIssue('I001', 'P001');

      const result = await tools.updateIssueStatus('I001', 'in_progress');
      expect(result?.status).toBe('in_progress');
    });

    it('should return null for non-existent issue', async () => {
      const result = await tools.updateIssueStatus('NONEXISTENT', 'in_progress');
      expect(result).toBeNull();
    });
  });

  describe('updateProblemStatus', () => {
    it('should update problem status', async () => {
      await createProblem('P001');

      const result = await tools.updateProblemStatus('P001', 'analyzing');
      expect(result?.status).toBe('analyzing');
    });

    it('should return null for non-existent problem', async () => {
      const result = await tools.updateProblemStatus('NONEXISTENT', 'analyzing');
      expect(result).toBeNull();
    });
  });

  // ═══════════════════════════════════════════════════════════════════
  // LIST OPERATIONS TESTS
  // ═══════════════════════════════════════════════════════════════════

  describe('List operations', () => {
    it('should list all problems', async () => {
      await createProblem('P001');
      await createProblem('P002');

      const problems = await tools.listProblems();
      expect(problems).toHaveLength(2);
    });

    it('should list tasks by status', async () => {
      await createProblem('P001');
      await createIssue('I001', 'P001');
      await createTask('T001', 'I001', 'P001', 'pending');
      await createTask('T002', 'I001', 'P001', 'completed');

      const pendingTasks = await tools.listTasks('pending');
      expect(pendingTasks).toHaveLength(1);
      expect(pendingTasks[0].id).toBe('T001');
    });

    it('should list issues by problem', async () => {
      await createProblem('P001');
      await createProblem('P002');
      await createIssue('I001', 'P001');
      await createIssue('I002', 'P002');

      const issues = await tools.listIssues('P001');
      expect(issues).toHaveLength(1);
      expect(issues[0].id).toBe('I001');
    });
  });
});
