import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import '../services/services.dart';
import '../models/models.dart';

/// Provider for the kanban directory path
final kanbanDirProvider = StateProvider<String>((ref) {
  // Default to current working directory + .kanban-ai
  return p.join(Directory.current.path, '.kanban-ai');
});

/// Provider for the JSON storage service
final jsonStorageProvider = Provider<JsonStorageService>((ref) {
  final kanbanDir = ref.watch(kanbanDirProvider);
  return JsonStorageService(kanbanDir);
});

/// Provider for the file watcher service
final fileWatcherProvider = Provider<FileWatcherService>((ref) {
  final kanbanDir = ref.watch(kanbanDirProvider);
  final watcher = FileWatcherService(kanbanDir);
  ref.onDispose(() => watcher.dispose());
  return watcher;
});

/// Provider for the Claude launcher service
final claudeLauncherProvider = Provider<ClaudeLauncherService>((ref) {
  final kanbanDir = ref.watch(kanbanDirProvider);
  // MCP config is at kanban-ai project root (two levels up from .kanban-ai)
  // .kanban-ai is in kanban-ai-app, which is in kanban-ai (where .mcp.json is)
  final projectRoot = p.dirname(p.dirname(kanbanDir));
  final mcpConfigPath = p.join(projectRoot, '.mcp.json');
  return ClaudeLauncherService(mcpConfigPath: mcpConfigPath);
});

/// Provider for config
final configProvider = FutureProvider<KanbanConfig?>((ref) async {
  final storage = ref.watch(jsonStorageProvider);
  return storage.getConfig();
});

/// Provider for problems list
final problemsProvider = FutureProvider<List<Problem>>((ref) async {
  final storage = ref.watch(jsonStorageProvider);
  return storage.listProblems();
});

/// Provider for a single problem
final problemProvider = FutureProvider.family<Problem?, String>((ref, id) async {
  final storage = ref.watch(jsonStorageProvider);
  return storage.getProblem(id);
});

/// Provider for issues list
final issuesProvider = FutureProvider<List<Issue>>((ref) async {
  final storage = ref.watch(jsonStorageProvider);
  return storage.listIssues();
});

/// Provider for issues by problem
final issuesByProblemProvider = FutureProvider.family<List<Issue>, String>((ref, problemId) async {
  final storage = ref.watch(jsonStorageProvider);
  return storage.listIssuesByProblem(problemId);
});

/// Provider for a single issue
final issueProvider = FutureProvider.family<Issue?, String>((ref, id) async {
  final storage = ref.watch(jsonStorageProvider);
  return storage.getIssue(id);
});

/// Provider for tasks list
final tasksProvider = FutureProvider<List<Task>>((ref) async {
  final storage = ref.watch(jsonStorageProvider);
  return storage.listTasks();
});

/// Provider for tasks by issue
final tasksByIssueProvider = FutureProvider.family<List<Task>, String>((ref, issueId) async {
  final storage = ref.watch(jsonStorageProvider);
  return storage.listTasksByIssue(issueId);
});

/// Provider for tasks by status
final tasksByStatusProvider = FutureProvider.family<List<Task>, TaskStatus>((ref, status) async {
  final storage = ref.watch(jsonStorageProvider);
  return storage.listTasksByStatus(status);
});

/// Provider for a single task
final taskProvider = FutureProvider.family<Task?, String>((ref, id) async {
  final storage = ref.watch(jsonStorageProvider);
  return storage.getTask(id);
});

/// Provider for lessons
final lessonsProvider = FutureProvider<LessonsStore>((ref) async {
  final storage = ref.watch(jsonStorageProvider);
  return storage.getLessons();
});

/// Provider for Claude installation status
final claudeInstalledProvider = FutureProvider<bool>((ref) async {
  final launcher = ref.watch(claudeLauncherProvider);
  return launcher.isClaudeInstalled();
});

/// Provider for Claude version
final claudeVersionProvider = FutureProvider<String?>((ref) async {
  final launcher = ref.watch(claudeLauncherProvider);
  return launcher.getClaudeVersion();
});

/// Provider for sessions list
final sessionsProvider = FutureProvider<List<Session>>((ref) async {
  final storage = ref.watch(jsonStorageProvider);
  return storage.getSessions();
});

/// Provider for a single session
final sessionProvider = FutureProvider.family<Session?, String>((ref, id) async {
  final storage = ref.watch(jsonStorageProvider);
  return storage.getSession(id);
});

/// Provider for session by task ID
final sessionByTaskProvider = FutureProvider.family<Session?, String>((ref, taskId) async {
  final storage = ref.watch(jsonStorageProvider);
  return storage.getSessionForTask(taskId);
});
