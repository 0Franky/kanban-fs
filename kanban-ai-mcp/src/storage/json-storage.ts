/**
 * JSON Storage Layer for Kanban-FS
 * Handles all file-based persistence operations
 */

import { readFile, writeFile, readdir, mkdir, access, constants } from 'node:fs/promises';
import { join, dirname } from 'node:path';
import type {
  Problem,
  Issue,
  Task,
  Lesson,
  LessonsStore,
  Session,
  KanbanConfig,
  RepoConfig,
} from '../types.js';

export class JsonStorage {
  private kanbanDir: string;

  constructor(kanbanDir: string) {
    this.kanbanDir = kanbanDir;
  }

  // ═══════════════════════════════════════════════════════════════════
  // UTILITY METHODS
  // ═══════════════════════════════════════════════════════════════════

  private async ensureDir(path: string): Promise<void> {
    try {
      await access(path, constants.F_OK);
    } catch {
      await mkdir(path, { recursive: true });
    }
  }

  private async readJson<T>(filePath: string): Promise<T | null> {
    try {
      const content = await readFile(filePath, 'utf-8');
      return JSON.parse(content) as T;
    } catch {
      return null;
    }
  }

  private async writeJson<T>(filePath: string, data: T): Promise<void> {
    await this.ensureDir(dirname(filePath));
    await writeFile(filePath, JSON.stringify(data, null, 2), 'utf-8');
  }

  private async listJsonFiles(dir: string): Promise<string[]> {
    try {
      const files = await readdir(dir);
      return files.filter(f => f.endsWith('.json'));
    } catch {
      return [];
    }
  }

  // ═══════════════════════════════════════════════════════════════════
  // CONFIG OPERATIONS
  // ═══════════════════════════════════════════════════════════════════

  async getConfig(): Promise<KanbanConfig | null> {
    return this.readJson<KanbanConfig>(join(this.kanbanDir, 'config.json'));
  }

  async saveConfig(config: KanbanConfig): Promise<void> {
    await this.writeJson(join(this.kanbanDir, 'config.json'), config);
  }

  async getRepoConfig(repoName: string): Promise<RepoConfig | null> {
    const config = await this.getConfig();
    return config?.repos[repoName] ?? null;
  }

  // ═══════════════════════════════════════════════════════════════════
  // PROBLEM OPERATIONS
  // ═══════════════════════════════════════════════════════════════════

  async getProblem(id: string): Promise<Problem | null> {
    return this.readJson<Problem>(join(this.kanbanDir, 'problems', `${id}.json`));
  }

  async saveProblem(problem: Problem): Promise<void> {
    problem.updated = new Date().toISOString();
    await this.writeJson(join(this.kanbanDir, 'problems', `${problem.id}.json`), problem);
  }

  async listProblems(): Promise<Problem[]> {
    const files = await this.listJsonFiles(join(this.kanbanDir, 'problems'));
    const problems: Problem[] = [];

    for (const file of files) {
      const problem = await this.readJson<Problem>(join(this.kanbanDir, 'problems', file));
      if (problem) {
        problems.push(problem);
      }
    }

    return problems.sort((a, b) => new Date(b.created).getTime() - new Date(a.created).getTime());
  }

  async deleteProblem(id: string): Promise<boolean> {
    try {
      const { unlink } = await import('node:fs/promises');
      await unlink(join(this.kanbanDir, 'problems', `${id}.json`));
      return true;
    } catch {
      return false;
    }
  }

  // ═══════════════════════════════════════════════════════════════════
  // ISSUE OPERATIONS
  // ═══════════════════════════════════════════════════════════════════

  async getIssue(id: string): Promise<Issue | null> {
    return this.readJson<Issue>(join(this.kanbanDir, 'issues', `${id}.json`));
  }

  async saveIssue(issue: Issue): Promise<void> {
    issue.updated = new Date().toISOString();
    await this.writeJson(join(this.kanbanDir, 'issues', `${issue.id}.json`), issue);
  }

  async listIssues(): Promise<Issue[]> {
    const files = await this.listJsonFiles(join(this.kanbanDir, 'issues'));
    const issues: Issue[] = [];

    for (const file of files) {
      const issue = await this.readJson<Issue>(join(this.kanbanDir, 'issues', file));
      if (issue) {
        issues.push(issue);
      }
    }

    return issues.sort((a, b) => a.order - b.order);
  }

  async listIssuesByProblem(problemId: string): Promise<Issue[]> {
    const allIssues = await this.listIssues();
    return allIssues.filter(i => i.problemId === problemId);
  }

  async deleteIssue(id: string): Promise<boolean> {
    try {
      const { unlink } = await import('node:fs/promises');
      await unlink(join(this.kanbanDir, 'issues', `${id}.json`));
      return true;
    } catch {
      return false;
    }
  }

  // ═══════════════════════════════════════════════════════════════════
  // TASK OPERATIONS
  // ═══════════════════════════════════════════════════════════════════

  async getTask(id: string): Promise<Task | null> {
    return this.readJson<Task>(join(this.kanbanDir, 'tasks', `${id}.json`));
  }

  async saveTask(task: Task): Promise<void> {
    task.updated = new Date().toISOString();
    await this.writeJson(join(this.kanbanDir, 'tasks', `${task.id}.json`), task);
  }

  async listTasks(): Promise<Task[]> {
    const files = await this.listJsonFiles(join(this.kanbanDir, 'tasks'));
    const tasks: Task[] = [];

    for (const file of files) {
      const task = await this.readJson<Task>(join(this.kanbanDir, 'tasks', file));
      if (task) {
        tasks.push(task);
      }
    }

    return tasks.sort((a, b) => new Date(a.created).getTime() - new Date(b.created).getTime());
  }

  async listTasksByIssue(issueId: string): Promise<Task[]> {
    const allTasks = await this.listTasks();
    return allTasks.filter(t => t.issueId === issueId);
  }

  async listTasksByStatus(status: Task['status']): Promise<Task[]> {
    const allTasks = await this.listTasks();
    return allTasks.filter(t => t.status === status);
  }

  async getNextPendingTask(): Promise<Task | null> {
    const allTasks = await this.listTasks();
    const pendingTasks = allTasks.filter(t => t.status === 'pending');

    if (pendingTasks.length === 0) {
      return null;
    }

    // Check dependencies - find tasks whose issue dependencies are all completed
    for (const task of pendingTasks) {
      const issue = await this.getIssue(task.issueId);
      if (!issue) continue;

      // Check if all dependency issues are completed
      let allDepsComplete = true;
      for (const depId of issue.dependencies) {
        const depIssue = await this.getIssue(depId);
        if (depIssue && depIssue.status !== 'completed') {
          allDepsComplete = false;
          break;
        }
      }

      if (allDepsComplete) {
        return task;
      }
    }

    // If no task with completed dependencies, return first pending
    return pendingTasks[0] ?? null;
  }

  async deleteTask(id: string): Promise<boolean> {
    try {
      const { unlink } = await import('node:fs/promises');
      await unlink(join(this.kanbanDir, 'tasks', `${id}.json`));
      return true;
    } catch {
      return false;
    }
  }

  // ═══════════════════════════════════════════════════════════════════
  // LESSONS OPERATIONS
  // ═══════════════════════════════════════════════════════════════════

  async getLessons(): Promise<LessonsStore> {
    const store = await this.readJson<LessonsStore>(join(this.kanbanDir, 'memory', 'lessons.json'));
    return store ?? { lessons: [] };
  }

  async addLesson(lesson: Lesson): Promise<void> {
    const store = await this.getLessons();
    store.lessons.push(lesson);
    await this.writeJson(join(this.kanbanDir, 'memory', 'lessons.json'), store);
  }

  async findLessonsByTags(tags: string[]): Promise<Lesson[]> {
    const store = await this.getLessons();
    if (tags.length === 0) {
      return store.lessons;
    }
    return store.lessons.filter(lesson =>
      tags.some(tag => lesson.tags.includes(tag))
    );
  }

  async findLessonsByRepos(repos: string[]): Promise<Lesson[]> {
    const store = await this.getLessons();
    if (repos.length === 0) {
      return store.lessons;
    }
    return store.lessons.filter(lesson =>
      repos.some(repo => lesson.repos.includes(repo))
    );
  }

  // ═══════════════════════════════════════════════════════════════════
  // SESSION OPERATIONS
  // ═══════════════════════════════════════════════════════════════════

  async getSession(id: string): Promise<Session | null> {
    return this.readJson<Session>(join(this.kanbanDir, 'sessions', `${id}.json`));
  }

  async saveSession(session: Session): Promise<void> {
    await this.writeJson(join(this.kanbanDir, 'sessions', `${session.id}.json`), session);
  }

  async listSessions(): Promise<Session[]> {
    const files = await this.listJsonFiles(join(this.kanbanDir, 'sessions'));
    const sessions: Session[] = [];

    for (const file of files) {
      const session = await this.readJson<Session>(join(this.kanbanDir, 'sessions', file));
      if (session) {
        sessions.push(session);
      }
    }

    return sessions.sort((a, b) => new Date(b.startedAt).getTime() - new Date(a.startedAt).getTime());
  }

  // ═══════════════════════════════════════════════════════════════════
  // ID GENERATION
  // ═══════════════════════════════════════════════════════════════════

  async generateProblemId(): Promise<string> {
    const problems = await this.listProblems();
    const maxId = problems.reduce((max, p) => {
      const num = parseInt(p.id.replace('P', ''), 10);
      return num > max ? num : max;
    }, 0);
    return `P${String(maxId + 1).padStart(3, '0')}`;
  }

  async generateIssueId(): Promise<string> {
    const issues = await this.listIssues();
    const maxId = issues.reduce((max, i) => {
      const num = parseInt(i.id.replace('I', ''), 10);
      return num > max ? num : max;
    }, 0);
    return `I${String(maxId + 1).padStart(3, '0')}`;
  }

  async generateTaskId(): Promise<string> {
    const tasks = await this.listTasks();
    const maxId = tasks.reduce((max, t) => {
      const num = parseInt(t.id.replace('T', ''), 10);
      return num > max ? num : max;
    }, 0);
    return `T${String(maxId + 1).padStart(3, '0')}`;
  }

  async generateLessonId(): Promise<string> {
    const store = await this.getLessons();
    const maxId = store.lessons.reduce((max, l) => {
      const num = parseInt(l.id.replace('L', ''), 10);
      return num > max ? num : max;
    }, 0);
    return `L${String(maxId + 1).padStart(3, '0')}`;
  }

  async generateSessionId(): Promise<string> {
    const sessions = await this.listSessions();
    const maxId = sessions.reduce((max, s) => {
      const num = parseInt(s.id.replace('S', ''), 10);
      return num > max ? num : max;
    }, 0);
    return `S${String(maxId + 1).padStart(3, '0')}`;
  }

  // ═══════════════════════════════════════════════════════════════════
  // INITIALIZATION
  // ═══════════════════════════════════════════════════════════════════

  async initialize(): Promise<void> {
    const dirs = [
      this.kanbanDir,
      join(this.kanbanDir, 'problems'),
      join(this.kanbanDir, 'issues'),
      join(this.kanbanDir, 'tasks'),
      join(this.kanbanDir, 'memory'),
      join(this.kanbanDir, 'sessions'),
    ];

    for (const dir of dirs) {
      await this.ensureDir(dir);
    }

    // Initialize lessons.json if it doesn't exist
    const lessonsPath = join(this.kanbanDir, 'memory', 'lessons.json');
    const lessons = await this.readJson<LessonsStore>(lessonsPath);
    if (!lessons) {
      await this.writeJson(lessonsPath, { lessons: [] });
    }
  }
}
