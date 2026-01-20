/**
 * Kanban-FS MCP Tools Implementation
 * Defines all tools available to Claude Code for interacting with Kanban-FS
 */

import { z } from 'zod';
import type { JsonStorage } from '../storage/json-storage.js';
import type {
  Task,
  Problem,
  Issue,
  Lesson,
  TaskStatus,
  IssueStatus,
  ProblemStatus,
  GetTaskResponse,
  GetNextTaskResponse,
} from '../types.js';

// ═══════════════════════════════════════════════════════════════════
// TOOL SCHEMAS (Zod)
// ═══════════════════════════════════════════════════════════════════

export const GetTaskSchema = z.object({
  task_id: z.string().describe('The task ID (e.g., T001)'),
});

export const UpdateTaskStatusSchema = z.object({
  task_id: z.string().describe('The task ID to update'),
  status: z.enum(['pending', 'running', 'completed', 'failed', 'rolled_back', 'waiting_approval']).describe('New task status'),
  result: z.object({
    success: z.boolean().optional(),
    files_modified: z.array(z.object({
      path: z.string(),
      diff: z.string().optional(),
      action: z.enum(['created', 'modified', 'deleted']),
    })).optional(),
    tests_run: z.number().optional(),
    tests_passed: z.number().optional(),
    commit_hash: z.string().optional(),
    error: z.string().optional(),
  }).optional().describe('Execution result details'),
});

export const GetLessonsSchema = z.object({
  tags: z.array(z.string()).optional().describe('Filter lessons by tags'),
  repos: z.array(z.string()).optional().describe('Filter lessons by repositories'),
});

export const AddLessonSchema = z.object({
  problem: z.string().describe('Description of the problem encountered'),
  solution: z.string().describe('Description of the solution applied'),
  repos: z.array(z.string()).optional().describe('Repositories involved'),
  tags: z.array(z.string()).optional().describe('Tags for categorization'),
});

export const GetProblemSchema = z.object({
  problem_id: z.string().describe('The problem ID (e.g., P001)'),
});

export const UpdateIssueStatusSchema = z.object({
  issue_id: z.string().describe('The issue ID to update'),
  status: z.enum(['pending', 'ready', 'in_progress', 'completed', 'failed', 'blocked']).describe('New issue status'),
});

export const UpdateProblemStatusSchema = z.object({
  problem_id: z.string().describe('The problem ID to update'),
  status: z.enum(['draft', 'analyzing', 'issues_created', 'in_progress', 'resolved', 'closed']).describe('New problem status'),
});

export const CreateTaskSchema = z.object({
  issue_id: z.string().describe('The parent issue ID'),
  title: z.string().describe('Task title'),
  prompt: z.string().describe('Instructions for executing the task'),
  context_files: z.array(z.string()).optional().describe('Files to read for context'),
  acceptance_criteria: z.array(z.string()).optional().describe('Acceptance criteria for the task'),
  tdd_enabled: z.boolean().optional().describe('Enable test-driven development for this task'),
});

export const CreateIssueSchema = z.object({
  problem_id: z.string().describe('The parent problem ID'),
  title: z.string().describe('Issue title'),
  repo: z.string().describe('Target repository name'),
  description: z.string().describe('Issue description'),
  target_files: z.array(z.string()).optional().describe('Files to modify'),
  acceptance_criteria: z.array(z.string()).optional().describe('Acceptance criteria'),
  dependencies: z.array(z.string()).optional().describe('Issue IDs this depends on'),
  complexity: z.enum(['XS', 'S', 'M', 'L', 'XL']).optional().describe('Estimated complexity'),
});

// ═══════════════════════════════════════════════════════════════════
// TOOL DEFINITIONS
// ═══════════════════════════════════════════════════════════════════

export interface ToolDefinition {
  name: string;
  description: string;
  inputSchema: object;
}

export const toolDefinitions: ToolDefinition[] = [
  {
    name: 'kanban_get_next_task',
    description: 'Get the next pending task to execute based on dependency order. Returns the highest priority task that has all its dependencies satisfied.',
    inputSchema: { type: 'object', properties: {} },
  },
  {
    name: 'kanban_get_task',
    description: 'Get a specific task by ID with full context including the parent problem, issue, relevant lessons, and repository configuration.',
    inputSchema: {
      type: 'object',
      properties: {
        task_id: { type: 'string', description: 'The task ID (e.g., T001)' },
      },
      required: ['task_id'],
    },
  },
  {
    name: 'kanban_update_task_status',
    description: 'Update task status after execution. Use this to mark tasks as running, completed, or failed.',
    inputSchema: {
      type: 'object',
      properties: {
        task_id: { type: 'string', description: 'The task ID to update' },
        status: {
          type: 'string',
          enum: ['pending', 'running', 'completed', 'failed', 'rolled_back', 'waiting_approval'],
          description: 'New task status',
        },
        result: {
          type: 'object',
          description: 'Execution result details',
          properties: {
            success: { type: 'boolean' },
            files_modified: {
              type: 'array',
              items: {
                type: 'object',
                properties: {
                  path: { type: 'string' },
                  diff: { type: 'string' },
                  action: { type: 'string', enum: ['created', 'modified', 'deleted'] },
                },
              },
            },
            tests_run: { type: 'number' },
            tests_passed: { type: 'number' },
            commit_hash: { type: 'string' },
            error: { type: 'string' },
          },
        },
      },
      required: ['task_id', 'status'],
    },
  },
  {
    name: 'kanban_get_lessons',
    description: 'Get relevant lessons learned from past task executions. Filter by tags or repositories to find applicable solutions.',
    inputSchema: {
      type: 'object',
      properties: {
        tags: {
          type: 'array',
          items: { type: 'string' },
          description: 'Filter lessons by tags',
        },
        repos: {
          type: 'array',
          items: { type: 'string' },
          description: 'Filter lessons by repositories',
        },
      },
    },
  },
  {
    name: 'kanban_add_lesson',
    description: 'Record a new lesson learned from task execution. This helps improve future task execution by avoiding past mistakes.',
    inputSchema: {
      type: 'object',
      properties: {
        problem: { type: 'string', description: 'Description of the problem encountered' },
        solution: { type: 'string', description: 'Description of the solution applied' },
        repos: {
          type: 'array',
          items: { type: 'string' },
          description: 'Repositories involved',
        },
        tags: {
          type: 'array',
          items: { type: 'string' },
          description: 'Tags for categorization',
        },
      },
      required: ['problem', 'solution'],
    },
  },
  {
    name: 'kanban_list_problems',
    description: 'List all problems with their current status. Returns problems sorted by creation date (newest first).',
    inputSchema: { type: 'object', properties: {} },
  },
  {
    name: 'kanban_get_problem',
    description: 'Get full problem details including analysis, related issues, and metadata.',
    inputSchema: {
      type: 'object',
      properties: {
        problem_id: { type: 'string', description: 'The problem ID (e.g., P001)' },
      },
      required: ['problem_id'],
    },
  },
  {
    name: 'kanban_update_issue_status',
    description: 'Update issue status. Use this when issue state changes (e.g., when starting work or completing).',
    inputSchema: {
      type: 'object',
      properties: {
        issue_id: { type: 'string', description: 'The issue ID to update' },
        status: {
          type: 'string',
          enum: ['pending', 'ready', 'in_progress', 'completed', 'failed', 'blocked'],
          description: 'New issue status',
        },
      },
      required: ['issue_id', 'status'],
    },
  },
  {
    name: 'kanban_update_problem_status',
    description: 'Update problem status. Use this when the overall problem state changes.',
    inputSchema: {
      type: 'object',
      properties: {
        problem_id: { type: 'string', description: 'The problem ID to update' },
        status: {
          type: 'string',
          enum: ['draft', 'analyzing', 'issues_created', 'in_progress', 'resolved', 'closed'],
          description: 'New problem status',
        },
      },
      required: ['problem_id', 'status'],
    },
  },
  {
    name: 'kanban_create_task',
    description: 'Create a new task under an issue. Use this when breaking down issues into executable tasks.',
    inputSchema: {
      type: 'object',
      properties: {
        issue_id: { type: 'string', description: 'The parent issue ID' },
        title: { type: 'string', description: 'Task title' },
        prompt: { type: 'string', description: 'Instructions for executing the task' },
        context_files: {
          type: 'array',
          items: { type: 'string' },
          description: 'Files to read for context',
        },
        acceptance_criteria: {
          type: 'array',
          items: { type: 'string' },
          description: 'Acceptance criteria for the task',
        },
        tdd_enabled: { type: 'boolean', description: 'Enable test-driven development for this task' },
      },
      required: ['issue_id', 'title', 'prompt'],
    },
  },
  {
    name: 'kanban_create_issue',
    description: 'Create a new issue under a problem. Use this when analyzing a problem and creating actionable issues.',
    inputSchema: {
      type: 'object',
      properties: {
        problem_id: { type: 'string', description: 'The parent problem ID' },
        title: { type: 'string', description: 'Issue title' },
        repo: { type: 'string', description: 'Target repository name' },
        description: { type: 'string', description: 'Issue description' },
        target_files: {
          type: 'array',
          items: { type: 'string' },
          description: 'Files to modify',
        },
        acceptance_criteria: {
          type: 'array',
          items: { type: 'string' },
          description: 'Acceptance criteria',
        },
        dependencies: {
          type: 'array',
          items: { type: 'string' },
          description: 'Issue IDs this depends on',
        },
        complexity: {
          type: 'string',
          enum: ['XS', 'S', 'M', 'L', 'XL'],
          description: 'Estimated complexity',
        },
      },
      required: ['problem_id', 'title', 'repo', 'description'],
    },
  },
  {
    name: 'kanban_list_tasks',
    description: 'List all tasks, optionally filtered by status.',
    inputSchema: {
      type: 'object',
      properties: {
        status: {
          type: 'string',
          enum: ['pending', 'running', 'completed', 'failed', 'rolled_back', 'waiting_approval'],
          description: 'Filter by task status',
        },
      },
    },
  },
  {
    name: 'kanban_list_issues',
    description: 'List all issues, optionally filtered by problem ID.',
    inputSchema: {
      type: 'object',
      properties: {
        problem_id: { type: 'string', description: 'Filter by problem ID' },
      },
    },
  },
];

// ═══════════════════════════════════════════════════════════════════
// TOOL HANDLERS
// ═══════════════════════════════════════════════════════════════════

export class KanbanTools {
  constructor(private storage: JsonStorage) {}

  async getNextTask(): Promise<GetNextTaskResponse> {
    const task = await this.storage.getNextPendingTask();

    if (!task) {
      return {
        task: null,
        message: 'No pending tasks available. All tasks are either completed, running, or blocked by dependencies.',
      };
    }

    return {
      task,
      message: `Found pending task: ${task.id} - ${task.title}`,
    };
  }

  async getTask(taskId: string): Promise<GetTaskResponse | null> {
    const task = await this.storage.getTask(taskId);
    if (!task) return null;

    const issue = await this.storage.getIssue(task.issueId);
    if (!issue) return null;

    const problem = await this.storage.getProblem(task.problemId);
    if (!problem) return null;

    const repoConfig = await this.storage.getRepoConfig(task.repo);

    // Get relevant lessons based on problem tags and repos
    const relevantLessons = await this.storage.findLessonsByTags(problem.metadata.tags);

    return {
      task,
      context: {
        problem,
        issue,
        relevantLessons,
        repoConfig: repoConfig!,
      },
    };
  }

  async updateTaskStatus(
    taskId: string,
    status: TaskStatus,
    result?: Partial<Task['result']>
  ): Promise<Task | null> {
    const task = await this.storage.getTask(taskId);
    if (!task) return null;

    task.status = status;

    if (result) {
      task.result = {
        success: result.success ?? false,
        filesModified: result.filesModified ?? [],
        testsRun: result.testsRun,
        testsPassed: result.testsPassed,
        commitHash: result.commitHash,
        error: result.error,
      };
    }

    if (status === 'running' && !task.execution?.startedAt) {
      task.execution = {
        ...task.execution,
        startedAt: new Date().toISOString(),
        agent: 'claude-code',
      };
    }

    if ((status === 'completed' || status === 'failed') && task.execution) {
      task.execution.completedAt = new Date().toISOString();
      if (task.execution.startedAt) {
        task.execution.durationSeconds = Math.floor(
          (new Date(task.execution.completedAt).getTime() -
            new Date(task.execution.startedAt).getTime()) /
            1000
        );
      }
    }

    await this.storage.saveTask(task);

    // Auto-update issue status if all tasks completed
    if (status === 'completed') {
      await this.checkAndUpdateIssueStatus(task.issueId);
    }

    return task;
  }

  private async checkAndUpdateIssueStatus(issueId: string): Promise<void> {
    const issue = await this.storage.getIssue(issueId);
    if (!issue) return;

    const tasks = await this.storage.listTasksByIssue(issueId);
    const allCompleted = tasks.every(t => t.status === 'completed');
    const anyFailed = tasks.some(t => t.status === 'failed');

    if (allCompleted && tasks.length > 0) {
      issue.status = 'completed';
      await this.storage.saveIssue(issue);
      await this.checkAndUpdateProblemStatus(issue.problemId);
    } else if (anyFailed) {
      issue.status = 'failed';
      await this.storage.saveIssue(issue);
    }
  }

  private async checkAndUpdateProblemStatus(problemId: string): Promise<void> {
    const problem = await this.storage.getProblem(problemId);
    if (!problem) return;

    const issues = await this.storage.listIssuesByProblem(problemId);
    const allCompleted = issues.every(i => i.status === 'completed');

    if (allCompleted && issues.length > 0) {
      problem.status = 'resolved';
      await this.storage.saveProblem(problem);
    }
  }

  async getLessons(tags?: string[], repos?: string[]): Promise<Lesson[]> {
    if (tags && tags.length > 0) {
      return this.storage.findLessonsByTags(tags);
    }
    if (repos && repos.length > 0) {
      return this.storage.findLessonsByRepos(repos);
    }
    const store = await this.storage.getLessons();
    return store.lessons;
  }

  async addLesson(
    problem: string,
    solution: string,
    repos?: string[],
    tags?: string[]
  ): Promise<Lesson> {
    const id = await this.storage.generateLessonId();
    const lesson: Lesson = {
      id,
      date: new Date().toISOString(),
      problem,
      solution,
      repos: repos ?? [],
      tags: tags ?? [],
    };

    await this.storage.addLesson(lesson);
    return lesson;
  }

  async listProblems(): Promise<Problem[]> {
    return this.storage.listProblems();
  }

  async getProblem(problemId: string): Promise<Problem | null> {
    return this.storage.getProblem(problemId);
  }

  async updateIssueStatus(issueId: string, status: IssueStatus): Promise<Issue | null> {
    const issue = await this.storage.getIssue(issueId);
    if (!issue) return null;

    issue.status = status;
    await this.storage.saveIssue(issue);

    return issue;
  }

  async updateProblemStatus(problemId: string, status: ProblemStatus): Promise<Problem | null> {
    const problem = await this.storage.getProblem(problemId);
    if (!problem) return null;

    problem.status = status;
    await this.storage.saveProblem(problem);

    return problem;
  }

  async createTask(input: z.infer<typeof CreateTaskSchema>): Promise<Task> {
    const issue = await this.storage.getIssue(input.issue_id);
    if (!issue) {
      throw new Error(`Issue ${input.issue_id} not found`);
    }

    const repoConfig = await this.storage.getRepoConfig(issue.repo);

    const taskId = await this.storage.generateTaskId();
    const task: Task = {
      id: taskId,
      issueId: input.issue_id,
      problemId: issue.problemId,
      title: input.title,
      status: 'pending',
      repo: issue.repo,
      workingDirectory: repoConfig?.path ?? '',
      prompt: input.prompt,
      contextFiles: input.context_files ?? [],
      acceptanceCriteria: input.acceptance_criteria,
      tdd: input.tdd_enabled
        ? {
            enabled: true,
            testFilesCreated: [],
            fixAttempts: 0,
          }
        : undefined,
      created: new Date().toISOString(),
    };

    await this.storage.saveTask(task);

    // Add task to issue
    issue.tasks.push(taskId);
    await this.storage.saveIssue(issue);

    return task;
  }

  async createIssue(input: z.infer<typeof CreateIssueSchema>): Promise<Issue> {
    const problem = await this.storage.getProblem(input.problem_id);
    if (!problem) {
      throw new Error(`Problem ${input.problem_id} not found`);
    }

    const existingIssues = await this.storage.listIssuesByProblem(input.problem_id);
    const maxOrder = existingIssues.reduce((max, i) => Math.max(max, i.order), 0);

    const issueId = await this.storage.generateIssueId();
    const issue: Issue = {
      id: issueId,
      problemId: input.problem_id,
      title: input.title,
      status: 'pending',
      repo: input.repo,
      targetFiles: input.target_files ?? [],
      description: input.description,
      acceptanceCriteria: input.acceptance_criteria ?? [],
      dependencies: input.dependencies ?? [],
      dependents: [],
      order: maxOrder + 1,
      context: {
        filesToRead: input.target_files ?? [],
        lessonsRelevant: [],
      },
      tasks: [],
      metadata: {
        complexity: input.complexity ?? 'M',
        risk: 5,
        estimatedFilesChanged: input.target_files?.length ?? 1,
      },
      created: new Date().toISOString(),
    };

    await this.storage.saveIssue(issue);

    // Update dependents for dependencies
    for (const depId of issue.dependencies) {
      const depIssue = await this.storage.getIssue(depId);
      if (depIssue) {
        depIssue.dependents.push(issueId);
        await this.storage.saveIssue(depIssue);
      }
    }

    // Add issue to problem
    problem.issues.push(issueId);
    await this.storage.saveProblem(problem);

    return issue;
  }

  async listTasks(status?: TaskStatus): Promise<Task[]> {
    if (status) {
      return this.storage.listTasksByStatus(status);
    }
    return this.storage.listTasks();
  }

  async listIssues(problemId?: string): Promise<Issue[]> {
    if (problemId) {
      return this.storage.listIssuesByProblem(problemId);
    }
    return this.storage.listIssues();
  }
}
