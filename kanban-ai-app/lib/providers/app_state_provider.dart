import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/models.dart';
import '../services/services.dart';
import 'storage_provider.dart';

/// Current navigation view
enum AppView {
  problems,
  issues,
  kanban,
  roadmap,
  analytics,
  settings,
}

/// Selected problem for context
final selectedProblemIdProvider = StateProvider<String?>((ref) => null);

/// Current app view
final currentViewProvider = StateProvider<AppView>((ref) => AppView.problems);

/// Problem state notifier for mutations
class ProblemNotifier extends AsyncNotifier<List<Problem>> {
  @override
  Future<List<Problem>> build() async {
    final storage = ref.watch(jsonStorageProvider);
    return storage.listProblems();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final storage = ref.read(jsonStorageProvider);
      return storage.listProblems();
    });
  }

  Future<Problem> createProblem({
    required String title,
    required ProblemSpec spec,
    required List<String> repos,
    ProblemType type = ProblemType.bugFix,
    List<String> docs = const [],
    List<String> attachments = const [],
    List<String> tags = const [],
    Complexity complexity = Complexity.m,
  }) async {
    final storage = ref.read(jsonStorageProvider);
    final id = await storage.generateProblemId();

    final problem = Problem(
      id: id,
      title: title,
      created: DateTime.now().toIso8601String(),
      status: ProblemStatus.draft,
      type: type,
      spec: spec,
      repos: repos,
      docs: docs,
      attachments: attachments,
      issues: [],
      metadata: ProblemMetadata(
        estimatedComplexity: complexity,
        riskScore: 5,
        tags: tags,
      ),
    );

    await storage.saveProblem(problem);
    await refresh();

    return problem;
  }

  Future<void> updateProblem(Problem problem) async {
    final storage = ref.read(jsonStorageProvider);
    await storage.saveProblem(problem);
    await refresh();
  }

  Future<void> updateProblemStatus(String id, ProblemStatus status) async {
    final storage = ref.read(jsonStorageProvider);
    final problem = await storage.getProblem(id);
    if (problem != null) {
      await storage.saveProblem(problem.copyWith(status: status));
      await refresh();
    }
  }

  Future<void> deleteProblem(String id) async {
    final storage = ref.read(jsonStorageProvider);
    await storage.deleteProblem(id);
    await refresh();
  }
}

final problemNotifierProvider = AsyncNotifierProvider<ProblemNotifier, List<Problem>>(() {
  return ProblemNotifier();
});

/// Issue state notifier for mutations
class IssueNotifier extends AsyncNotifier<List<Issue>> {
  @override
  Future<List<Issue>> build() async {
    final storage = ref.watch(jsonStorageProvider);
    return storage.listIssues();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final storage = ref.read(jsonStorageProvider);
      return storage.listIssues();
    });
  }

  Future<Issue> createIssue({
    required String problemId,
    required String title,
    required String repo,
    required String description,
    List<String> targetFiles = const [],
    List<String> acceptanceCriteria = const [],
    List<String> dependencies = const [],
    Complexity complexity = Complexity.m,
  }) async {
    final storage = ref.read(jsonStorageProvider);
    final id = await storage.generateIssueId();

    final existingIssues = await storage.listIssuesByProblem(problemId);
    final maxOrder = existingIssues.fold(0, (max, i) => i.order > max ? i.order : max);

    final issue = Issue(
      id: id,
      problemId: problemId,
      title: title,
      status: IssueStatus.pending,
      repo: repo,
      targetFiles: targetFiles,
      description: description,
      acceptanceCriteria: acceptanceCriteria,
      dependencies: dependencies,
      dependents: [],
      order: maxOrder + 1,
      context: IssueContext(
        filesToRead: targetFiles,
        lessonsRelevant: [],
      ),
      tasks: [],
      metadata: IssueMetadata(
        complexity: complexity,
        risk: 5,
        estimatedFilesChanged: targetFiles.length,
      ),
      created: DateTime.now().toIso8601String(),
    );

    await storage.saveIssue(issue);

    // Update problem's issues list
    final problem = await storage.getProblem(problemId);
    if (problem != null) {
      await storage.saveProblem(
        problem.copyWith(issues: [...problem.issues, id]),
      );
    }

    await refresh();
    return issue;
  }

  Future<void> updateIssue(Issue issue) async {
    final storage = ref.read(jsonStorageProvider);
    await storage.saveIssue(issue);
    await refresh();
  }

  Future<void> updateIssueStatus(String id, IssueStatus status) async {
    final storage = ref.read(jsonStorageProvider);
    final issue = await storage.getIssue(id);
    if (issue != null) {
      await storage.saveIssue(issue.copyWith(status: status));
      await refresh();
    }
  }

  /// Reorder issues within a problem by updating their order values
  Future<void> reorderIssues(String problemId, int oldIndex, int newIndex) async {
    final storage = ref.read(jsonStorageProvider);
    final issues = await storage.listIssuesByProblem(problemId);

    if (oldIndex < 0 || oldIndex >= issues.length ||
        newIndex < 0 || newIndex >= issues.length) {
      return;
    }

    // Sort by current order
    issues.sort((a, b) => a.order.compareTo(b.order));

    // Remove item from old position and insert at new position
    final item = issues.removeAt(oldIndex);
    issues.insert(newIndex, item);

    // Update order values for all issues
    for (var i = 0; i < issues.length; i++) {
      final issue = issues[i];
      if (issue.order != i + 1) {
        await storage.saveIssue(issue.copyWith(order: i + 1));
      }
    }

    await refresh();
  }
}

final issueNotifierProvider = AsyncNotifierProvider<IssueNotifier, List<Issue>>(() {
  return IssueNotifier();
});

/// Task state notifier for mutations
class TaskNotifier extends AsyncNotifier<List<Task>> {
  @override
  Future<List<Task>> build() async {
    final storage = ref.watch(jsonStorageProvider);
    return storage.listTasks();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final storage = ref.read(jsonStorageProvider);
      return storage.listTasks();
    });
  }

  Future<Task> createTask({
    required String issueId,
    required String title,
    required String prompt,
    List<String> contextFiles = const [],
    List<String>? acceptanceCriteria,
    bool tddEnabled = false,
  }) async {
    final storage = ref.read(jsonStorageProvider);
    final issue = await storage.getIssue(issueId);
    if (issue == null) {
      throw Exception('Issue $issueId not found');
    }

    final config = await storage.getConfig();
    final repoConfig = config?.repos[issue.repo];

    final id = await storage.generateTaskId();
    final task = Task(
      id: id,
      issueId: issueId,
      problemId: issue.problemId,
      title: title,
      status: TaskStatus.pending,
      repo: issue.repo,
      workingDirectory: repoConfig?.path ?? '',
      prompt: prompt,
      contextFiles: contextFiles,
      acceptanceCriteria: acceptanceCriteria,
      tdd: tddEnabled
          ? const TDDInfo(enabled: true, testFilesCreated: [], fixAttempts: 0)
          : null,
      created: DateTime.now().toIso8601String(),
    );

    await storage.saveTask(task);

    // Update issue's tasks list
    await storage.saveIssue(
      issue.copyWith(tasks: [...issue.tasks, id]),
    );

    await refresh();
    return task;
  }

  Future<void> updateTask(Task task) async {
    final storage = ref.read(jsonStorageProvider);
    await storage.saveTask(task);
    await refresh();
  }

  Future<void> updateTaskStatus(String id, TaskStatus status) async {
    final storage = ref.read(jsonStorageProvider);
    final task = await storage.getTask(id);
    if (task != null) {
      final updated = task.copyWith(status: status);
      await storage.saveTask(updated);
      await refresh();
    }
  }
}

final taskNotifierProvider = AsyncNotifierProvider<TaskNotifier, List<Task>>(() {
  return TaskNotifier();
});
