/**
 * Kanban-FS Core Types
 * Defines all data structures for Problems, Issues, Tasks, and related entities
 */

// ═══════════════════════════════════════════════════════════════════
// ENUMS & CONSTANTS
// ═══════════════════════════════════════════════════════════════════

export type ProblemStatus = 'draft' | 'analyzing' | 'issues_created' | 'in_progress' | 'resolved' | 'closed';
export type ProblemType = 'new_implementation' | 'bug_fix';
export type IssueStatus = 'pending' | 'ready' | 'in_progress' | 'completed' | 'failed' | 'blocked';
export type TaskStatus = 'pending' | 'running' | 'completed' | 'failed' | 'rolled_back' | 'waiting_approval';
export type Complexity = 'XS' | 'S' | 'M' | 'L' | 'XL';
export type Severity = 'low' | 'medium' | 'high' | 'critical';
export type RepoType = 'service' | 'library' | 'docs' | 'infrastructure' | 'frontend' | 'mobile';

export type RiskType =
  | 'regression_risk'
  | 'service_rewrite'
  | 'core_dependency_change'
  | 'low_test_coverage'
  | 'breaking_api_change'
  | 'security_sensitive'
  | 'performance_critical'
  | 'multi_repo_impact'
  | 'database_schema_change'
  | 'external_api_dependency';

// ═══════════════════════════════════════════════════════════════════
// REPOSITORY CONFIGURATION
// ═══════════════════════════════════════════════════════════════════

export interface RepoConfig {
  path: string;
  tags: string[];
  type: RepoType;
  description: string;
  descriptionUpdated: string; // ISO date
  criticalFiles?: string[];
  testCommand?: string;
  buildCommand?: string;
  readonly?: boolean;
}

export interface ReposConfig {
  repos: Record<string, RepoConfig>;
}

// ═══════════════════════════════════════════════════════════════════
// PROBLEM
// ═══════════════════════════════════════════════════════════════════

export interface ProblemSpec {
  what: string;
  expected: string;
  actual: string;
  acceptance: string[];
  constraints: string[];
}

export interface FileReference {
  repo: string;
  path: string;
  reason: string;
}

export interface ProblemAnalysis {
  filesRelevant: FileReference[];
  rootCauses: string[];
  suggestedApproach: string;
}

export interface ProblemMetadata {
  estimatedComplexity: Complexity;
  riskScore: number; // 0-10
  tags: string[];
}

export interface Problem {
  id: string;
  title: string;
  created: string; // ISO date
  updated?: string; // ISO date
  status: ProblemStatus;
  type: ProblemType;
  spec: ProblemSpec;
  repos: string[];
  docs: string[];
  attachments: string[];
  analysis?: ProblemAnalysis;
  issues: string[]; // Issue IDs
  metadata: ProblemMetadata;
}

// ═══════════════════════════════════════════════════════════════════
// RISK WARNING
// ═══════════════════════════════════════════════════════════════════

export interface RiskWarning {
  type: RiskType;
  severity: Severity;
  file?: string;
  reason: string;
  suggestion: string;
  affectedRepos?: string[];
}

// ═══════════════════════════════════════════════════════════════════
// ISSUE
// ═══════════════════════════════════════════════════════════════════

export interface IssueContext {
  filesToRead: string[];
  lessonsRelevant: string[]; // Lesson IDs
}

export interface IssueMetadata {
  complexity: Complexity;
  risk: number; // 0-10
  estimatedFilesChanged: number;
}

export interface Issue {
  id: string;
  problemId: string;
  title: string;
  status: IssueStatus;
  repo: string;
  targetFiles: string[];
  description: string;
  acceptanceCriteria: string[];
  dependencies: string[]; // Issue IDs this depends on
  dependents: string[]; // Issue IDs that depend on this
  order: number;
  context: IssueContext;
  tasks: string[]; // Task IDs
  metadata: IssueMetadata;
  riskWarnings?: RiskWarning[];
  created: string; // ISO date
  updated?: string; // ISO date
}

// ═══════════════════════════════════════════════════════════════════
// TASK
// ═══════════════════════════════════════════════════════════════════

export interface TDDInfo {
  enabled: boolean;
  testFilesCreated: string[];
  testResults?: {
    initialRun?: { passed: number; failed: number; total: number };
    afterImplementation?: { passed: number; failed: number; total: number };
    fullSuite?: { passed: number; failed: number; total: number };
  };
  fixAttempts: number;
}

export interface TaskExecution {
  startedAt?: string; // ISO date
  completedAt?: string; // ISO date
  durationSeconds?: number;
  agent: string;
  sessionFile?: string;
}

export interface FileModification {
  path: string;
  diff?: string;
  action: 'created' | 'modified' | 'deleted';
}

export interface TaskResult {
  success: boolean;
  filesModified: FileModification[];
  testsRun?: number;
  testsPassed?: number;
  commitHash?: string;
  error?: string;
}

export interface TaskRollback {
  available: boolean;
  filesBackup: string[];
}

export interface StructuralChangeWarning {
  type:
    | 'core_dependency_change'
    | 'service_rewrite'
    | 'critical_file_modification'
    | 'schema_migration'
    | 'api_breaking_change'
    | 'security_component_change';
  severity: 'high' | 'critical';
  description: string;
  affectedFiles: string[];
  suggestedApproach: string;
}

export interface Task {
  id: string;
  issueId: string;
  problemId: string;
  title: string;
  status: TaskStatus;
  repo: string;
  workingDirectory: string;
  prompt: string;
  contextFiles: string[];
  acceptanceCriteria?: string[];
  tdd?: TDDInfo;
  execution?: TaskExecution;
  result?: TaskResult;
  rollback?: TaskRollback;
  structuralWarning?: StructuralChangeWarning;
  created: string; // ISO date
  updated?: string; // ISO date
}

// ═══════════════════════════════════════════════════════════════════
// LESSONS LEARNED
// ═══════════════════════════════════════════════════════════════════

export interface Lesson {
  id: string;
  date: string; // ISO date
  problem: string;
  solution: string;
  repos: string[];
  tags: string[];
}

export interface LessonsStore {
  lessons: Lesson[];
}

// ═══════════════════════════════════════════════════════════════════
// SESSION RECORDING
// ═══════════════════════════════════════════════════════════════════

export interface SessionEvent {
  timestamp: string; // ISO date
  type: 'context_gathered' | 'analysis_complete' | 'solution_proposed' | 'code_generated' | 'tests_run' | 'fix_applied' | 'completed' | 'failed';
  description: string;
  data?: Record<string, unknown>;
}

export interface Session {
  id: string;
  taskId: string;
  startedAt: string; // ISO date
  completedAt?: string; // ISO date
  events: SessionEvent[];
  transcript?: string;
}

// ═══════════════════════════════════════════════════════════════════
// CONFIGURATION
// ═══════════════════════════════════════════════════════════════════

export interface CheckpointConfig {
  stage: string;
  requireApproval: boolean;
  description?: string;
  trigger?: string;
  showWarning?: boolean;
  condition?: string;
  roles?: string[];
}

export interface KanbanConfig {
  version: string;
  projectName: string;
  repos: Record<string, RepoConfig>;
  checkpoints: CheckpointConfig[];
  kanbanColumns: string[];
  defaultAgent: string;
}

// ═══════════════════════════════════════════════════════════════════
// MCP TOOL RESPONSES
// ═══════════════════════════════════════════════════════════════════

export interface GetNextTaskResponse {
  task: Task | null;
  message: string;
}

export interface GetTaskResponse {
  task: Task;
  context: {
    problem: Problem;
    issue: Issue;
    relevantLessons: Lesson[];
    repoConfig: RepoConfig;
  };
}

export interface UpdateTaskStatusInput {
  taskId: string;
  status: TaskStatus;
  result?: Partial<TaskResult>;
  error?: string;
}

export interface AddLessonInput {
  problem: string;
  solution: string;
  repos?: string[];
  tags?: string[];
}

// ═══════════════════════════════════════════════════════════════════
// RAG CONFIGURATION
// ═══════════════════════════════════════════════════════════════════

export type EmbeddingProvider = 'ollama' | 'openai' | 'lmstudio' | 'custom';
export type CollectionType = 'codebase' | 'documentation' | 'lessons';
export type SourceType = 'code' | 'markdown' | 'json' | 'yaml' | 'text';

export interface EmbeddingConfig {
  provider: EmbeddingProvider;
  baseUrl: string;
  apiKey?: string;
  model: string;
  dimensions: number;
}

export interface VectorDbConfig {
  type: 'qdrant';
  url: string;
}

export interface IndexingConfig {
  chunkSize: number;
  chunkOverlap: number;
  excludePatterns: string[];
  includeExtensions: string[];
}

export interface RagConfig {
  enabled: boolean;
  embedding: EmbeddingConfig;
  vectorDb: VectorDbConfig;
  indexing: IndexingConfig;
}

// ═══════════════════════════════════════════════════════════════════
// RAG DATA STRUCTURES
// ═══════════════════════════════════════════════════════════════════

export interface ChunkMetadata {
  repo: string;
  filePath: string;
  sourceType: SourceType;
  language?: string;
  functionName?: string;
  className?: string;
  lineStart?: number;
  lineEnd?: number;
  lastModified?: string;
  tags: string[];
}

export interface IndexedChunk {
  id: string;
  collection: CollectionType;
  content: string;
  metadata: ChunkMetadata;
  embeddingModel?: string;
  indexedAt?: string;
}

export interface SearchResult {
  id: string;
  score: number;
  content: string;
  metadata: ChunkMetadata;
  highlights?: string[];
}

export interface RagQuery {
  query: string;
  collections?: CollectionType[];
  limit?: number;
  minScore?: number;
  filterRepos?: string[];
  filterLanguages?: string[];
  filterTags?: string[];
}

export interface RagSearchResponse {
  query: string;
  results: SearchResult[];
  totalFound: number;
  searchTimeMs?: number;
}

export interface CollectionStats {
  collection: CollectionType;
  chunkCount: number;
  fileCount: number;
  repoCount: number;
  lastIndexed?: string;
  sizeBytes?: number;
}

export interface IndexProgress {
  repo: string;
  totalFiles: number;
  processedFiles: number;
  skippedFiles: number;
  currentFile?: string;
  status: 'pending' | 'indexing' | 'completed' | 'error';
  error?: string;
}

// ═══════════════════════════════════════════════════════════════════
// TERMINAL STREAMING
// ═══════════════════════════════════════════════════════════════════

export type TerminalMode = 'native' | 'docker' | 'wsl';

export interface TerminalConfig {
  mode: TerminalMode;
  executable?: string;         // Custom executable path
  arguments?: string[];        // Additional arguments
  workingDirectory?: string;   // Working directory
  environment?: Record<string, string>; // Environment variables
  cols?: number;               // Terminal columns (default 120)
  rows?: number;               // Terminal rows (default 24)
}

export interface TerminalSession {
  id: string;
  pid: number;
  mode: TerminalMode;
  startedAt: string;           // ISO date
  config: TerminalConfig;
}

// WebSocket message types
export type TerminalMessageType =
  | 'start'      // Client -> Server: Start terminal
  | 'input'      // Client -> Server: User input
  | 'resize'     // Client -> Server: Terminal resize
  | 'kill'       // Client -> Server: Kill terminal
  | 'output'     // Server -> Client: Terminal output
  | 'started'    // Server -> Client: Terminal started
  | 'exit'       // Server -> Client: Terminal exited
  | 'error';     // Server -> Client: Error occurred

export interface TerminalMessage {
  type: TerminalMessageType;
  sessionId?: string;
  timestamp: string;           // ISO date
}

export interface TerminalStartRequest extends TerminalMessage {
  type: 'start';
  config: TerminalConfig;
}

export interface TerminalInputMessage extends TerminalMessage {
  type: 'input';
  sessionId: string;
  data: string;                // User input text
}

export interface TerminalResizeMessage extends TerminalMessage {
  type: 'resize';
  sessionId: string;
  cols: number;
  rows: number;
}

export interface TerminalKillMessage extends TerminalMessage {
  type: 'kill';
  sessionId: string;
}

export interface TerminalOutputMessage extends TerminalMessage {
  type: 'output';
  sessionId: string;
  data: string;                // Terminal output (may contain ANSI codes)
}

export interface TerminalStartedMessage extends TerminalMessage {
  type: 'started';
  sessionId: string;
  session: TerminalSession;
}

export interface TerminalExitMessage extends TerminalMessage {
  type: 'exit';
  sessionId: string;
  exitCode: number;
}

export interface TerminalErrorMessage extends TerminalMessage {
  type: 'error';
  sessionId?: string;
  error: string;
  code?: string;
}
