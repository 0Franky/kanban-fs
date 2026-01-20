import 'dart:convert';
import 'dart:io';
import 'package:path/path.dart' as p;
import '../models/models.dart';

/// Service for reading/writing JSON files in .kanban-ai directory
class JsonStorageService {
  final String kanbanDir;

  JsonStorageService(this.kanbanDir);

  // ═══════════════════════════════════════════════════════════════════
  // UTILITY METHODS
  // ═══════════════════════════════════════════════════════════════════

  Future<void> ensureDir(String path) async {
    final dir = Directory(path);
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
  }

  Future<T?> readJson<T>(String filePath, T Function(Map<String, dynamic>) fromJson) async {
    try {
      final file = File(filePath);
      if (!await file.exists()) {
        return null;
      }
      final content = await file.readAsString();
      final json = jsonDecode(content) as Map<String, dynamic>;
      return fromJson(json);
    } catch (e) {
      print('Error reading JSON from $filePath: $e');
      return null;
    }
  }

  Future<void> writeJson(String filePath, Map<String, dynamic> data) async {
    await ensureDir(p.dirname(filePath));
    final file = File(filePath);
    await file.writeAsString(
      const JsonEncoder.withIndent('  ').convert(data),
    );
  }

  Future<List<String>> listJsonFiles(String dir) async {
    try {
      final directory = Directory(dir);
      if (!await directory.exists()) {
        return [];
      }
      final files = await directory
          .list()
          .where((entity) => entity is File && entity.path.endsWith('.json'))
          .map((entity) => p.basename(entity.path))
          .toList();
      return files;
    } catch (e) {
      return [];
    }
  }

  // ═══════════════════════════════════════════════════════════════════
  // CONFIG OPERATIONS
  // ═══════════════════════════════════════════════════════════════════

  Future<KanbanConfig?> getConfig() async {
    return readJson(
      p.join(kanbanDir, 'config.json'),
      KanbanConfig.fromJson,
    );
  }

  Future<void> saveConfig(KanbanConfig config) async {
    await writeJson(
      p.join(kanbanDir, 'config.json'),
      config.toJson(),
    );
  }

  // ═══════════════════════════════════════════════════════════════════
  // PROBLEM OPERATIONS
  // ═══════════════════════════════════════════════════════════════════

  Future<Problem?> getProblem(String id) async {
    return readJson(
      p.join(kanbanDir, 'problems', '$id.json'),
      Problem.fromJson,
    );
  }

  Future<void> saveProblem(Problem problem) async {
    final updated = problem.copyWith(updated: DateTime.now().toIso8601String());
    await writeJson(
      p.join(kanbanDir, 'problems', '${problem.id}.json'),
      updated.toJson(),
    );
  }

  Future<List<Problem>> listProblems() async {
    final files = await listJsonFiles(p.join(kanbanDir, 'problems'));
    final problems = <Problem>[];

    for (final file in files) {
      final problem = await readJson(
        p.join(kanbanDir, 'problems', file),
        Problem.fromJson,
      );
      if (problem != null) {
        problems.add(problem);
      }
    }

    problems.sort((a, b) => b.created.compareTo(a.created));
    return problems;
  }

  Future<bool> deleteProblem(String id) async {
    try {
      final file = File(p.join(kanbanDir, 'problems', '$id.json'));
      if (await file.exists()) {
        await file.delete();
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  // ═══════════════════════════════════════════════════════════════════
  // ISSUE OPERATIONS
  // ═══════════════════════════════════════════════════════════════════

  Future<Issue?> getIssue(String id) async {
    return readJson(
      p.join(kanbanDir, 'issues', '$id.json'),
      Issue.fromJson,
    );
  }

  Future<void> saveIssue(Issue issue) async {
    final updated = issue.copyWith(updated: DateTime.now().toIso8601String());
    await writeJson(
      p.join(kanbanDir, 'issues', '${issue.id}.json'),
      updated.toJson(),
    );
  }

  Future<List<Issue>> listIssues() async {
    final files = await listJsonFiles(p.join(kanbanDir, 'issues'));
    final issues = <Issue>[];

    for (final file in files) {
      final issue = await readJson(
        p.join(kanbanDir, 'issues', file),
        Issue.fromJson,
      );
      if (issue != null) {
        issues.add(issue);
      }
    }

    issues.sort((a, b) => a.order.compareTo(b.order));
    return issues;
  }

  Future<List<Issue>> listIssuesByProblem(String problemId) async {
    final allIssues = await listIssues();
    return allIssues.where((i) => i.problemId == problemId).toList();
  }

  // ═══════════════════════════════════════════════════════════════════
  // TASK OPERATIONS
  // ═══════════════════════════════════════════════════════════════════

  Future<Task?> getTask(String id) async {
    return readJson(
      p.join(kanbanDir, 'tasks', '$id.json'),
      Task.fromJson,
    );
  }

  Future<void> saveTask(Task task) async {
    final updated = task.copyWith(updated: DateTime.now().toIso8601String());
    await writeJson(
      p.join(kanbanDir, 'tasks', '${task.id}.json'),
      updated.toJson(),
    );
  }

  Future<List<Task>> listTasks() async {
    final files = await listJsonFiles(p.join(kanbanDir, 'tasks'));
    final tasks = <Task>[];

    for (final file in files) {
      final task = await readJson(
        p.join(kanbanDir, 'tasks', file),
        Task.fromJson,
      );
      if (task != null) {
        tasks.add(task);
      }
    }

    tasks.sort((a, b) => a.created.compareTo(b.created));
    return tasks;
  }

  Future<List<Task>> listTasksByIssue(String issueId) async {
    final allTasks = await listTasks();
    return allTasks.where((t) => t.issueId == issueId).toList();
  }

  Future<List<Task>> listTasksByStatus(TaskStatus status) async {
    final allTasks = await listTasks();
    return allTasks.where((t) => t.status == status).toList();
  }

  // ═══════════════════════════════════════════════════════════════════
  // LESSONS OPERATIONS
  // ═══════════════════════════════════════════════════════════════════

  Future<LessonsStore> getLessons() async {
    final store = await readJson(
      p.join(kanbanDir, 'memory', 'lessons.json'),
      LessonsStore.fromJson,
    );
    return store ?? const LessonsStore(lessons: []);
  }

  Future<void> saveLessons(LessonsStore store) async {
    await writeJson(
      p.join(kanbanDir, 'memory', 'lessons.json'),
      store.toJson(),
    );
  }

  Future<void> addLesson(Lesson lesson) async {
    final store = await getLessons();
    final updated = store.copyWith(lessons: [...store.lessons, lesson]);
    await saveLessons(updated);
  }

  // ═══════════════════════════════════════════════════════════════════
  // ID GENERATION
  // ═══════════════════════════════════════════════════════════════════

  Future<String> generateProblemId() async {
    final problems = await listProblems();
    int maxId = 0;
    for (final p in problems) {
      final num = int.tryParse(p.id.replaceAll('P', '')) ?? 0;
      if (num > maxId) maxId = num;
    }
    return 'P${(maxId + 1).toString().padLeft(3, '0')}';
  }

  Future<String> generateIssueId() async {
    final issues = await listIssues();
    int maxId = 0;
    for (final i in issues) {
      final num = int.tryParse(i.id.replaceAll('I', '')) ?? 0;
      if (num > maxId) maxId = num;
    }
    return 'I${(maxId + 1).toString().padLeft(3, '0')}';
  }

  Future<String> generateTaskId() async {
    final tasks = await listTasks();
    int maxId = 0;
    for (final t in tasks) {
      final num = int.tryParse(t.id.replaceAll('T', '')) ?? 0;
      if (num > maxId) maxId = num;
    }
    return 'T${(maxId + 1).toString().padLeft(3, '0')}';
  }

  Future<String> generateLessonId() async {
    final store = await getLessons();
    int maxId = 0;
    for (final l in store.lessons) {
      final num = int.tryParse(l.id.replaceAll('L', '')) ?? 0;
      if (num > maxId) maxId = num;
    }
    return 'L${(maxId + 1).toString().padLeft(3, '0')}';
  }

  // ═══════════════════════════════════════════════════════════════════
  // SESSION OPERATIONS
  // ═══════════════════════════════════════════════════════════════════

  Future<List<Session>> getSessions() async {
    final sessionsDir = Directory(p.join(kanbanDir, 'sessions'));
    if (!await sessionsDir.exists()) return [];

    final sessions = <Session>[];
    await for (final entity in sessionsDir.list()) {
      if (entity is File && entity.path.endsWith('.json')) {
        try {
          final session = await readJson(entity.path, Session.fromJson);
          if (session != null) {
            sessions.add(session);
          }
        } catch (e) {
          // Skip invalid files
        }
      }
    }

    // Sort by startedAt descending (newest first)
    sessions.sort((a, b) => b.startedAt.compareTo(a.startedAt));
    return sessions;
  }

  Future<Session?> getSession(String id) async {
    final path = p.join(kanbanDir, 'sessions', '$id.json');
    return await readJson(path, Session.fromJson);
  }

  Future<Session?> getSessionForTask(String taskId) async {
    final sessions = await getSessions();
    try {
      return sessions.firstWhere((s) => s.taskId == taskId);
    } catch (e) {
      return null;
    }
  }

  Future<void> saveSession(Session session) async {
    final path = p.join(kanbanDir, 'sessions', '${session.id}.json');
    await writeJson(path, session.toJson());
  }

  Future<void> deleteSession(String id) async {
    final path = p.join(kanbanDir, 'sessions', '$id.json');
    final file = File(path);
    if (await file.exists()) {
      await file.delete();
    }
  }

  Future<String> generateSessionId() async {
    final sessions = await getSessions();
    int maxId = 0;
    for (final s in sessions) {
      final num = int.tryParse(s.id.replaceAll('S', '')) ?? 0;
      if (num > maxId) maxId = num;
    }
    return 'S${(maxId + 1).toString().padLeft(3, '0')}';
  }

  // ═══════════════════════════════════════════════════════════════════
  // INITIALIZATION
  // ═══════════════════════════════════════════════════════════════════

  Future<void> initialize() async {
    final dirs = [
      kanbanDir,
      p.join(kanbanDir, 'problems'),
      p.join(kanbanDir, 'issues'),
      p.join(kanbanDir, 'tasks'),
      p.join(kanbanDir, 'memory'),
      p.join(kanbanDir, 'sessions'),
    ];

    for (final dir in dirs) {
      await ensureDir(dir);
    }

    // Initialize lessons.json if it doesn't exist
    final lessonsPath = p.join(kanbanDir, 'memory', 'lessons.json');
    final lessonsFile = File(lessonsPath);
    if (!await lessonsFile.exists()) {
      await writeJson(lessonsPath, const LessonsStore(lessons: []).toJson());
    }
  }
}
