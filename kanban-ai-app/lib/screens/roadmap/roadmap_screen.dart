import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/providers.dart';
import '../../theme/app_theme.dart';
import '../../models/models.dart';

/// Roadmap screen showing development progress and coordination
class RoadmapScreen extends ConsumerWidget {
  const RoadmapScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final problemsAsync = ref.watch(problemNotifierProvider);
    final issuesAsync = ref.watch(issueNotifierProvider);
    final tasksAsync = ref.watch(taskNotifierProvider);

    return Scaffold(
      backgroundColor: AppTheme.bgPrimary,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.timeline,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Development Roadmap',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    Text(
                      'Track progress and coordinate work',
                      style: TextStyle(
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 32),

            // Quick Stats Row
            problemsAsync.when(
              loading: () => const _LoadingCard(),
              error: (e, _) => _ErrorCard(error: e.toString()),
              data: (problems) => issuesAsync.when(
                loading: () => const _LoadingCard(),
                error: (e, _) => _ErrorCard(error: e.toString()),
                data: (issues) => tasksAsync.when(
                  loading: () => const _LoadingCard(),
                  error: (e, _) => _ErrorCard(error: e.toString()),
                  data: (tasks) => _QuickStatsRow(
                    problems: problems,
                    issues: issues,
                    tasks: tasks,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Development Phases
            const _DevelopmentPhasesSection(),
            const SizedBox(height: 24),

            // Current Sprint
            const _CurrentSprintSection(),
            const SizedBox(height: 24),

            // Coordination Overview
            problemsAsync.when(
              loading: () => const _LoadingCard(),
              error: (e, _) => _ErrorCard(error: e.toString()),
              data: (problems) => issuesAsync.when(
                loading: () => const _LoadingCard(),
                error: (e, _) => _ErrorCard(error: e.toString()),
                data: (issues) => tasksAsync.when(
                  loading: () => const _LoadingCard(),
                  error: (e, _) => _ErrorCard(error: e.toString()),
                  data: (tasks) => _CoordinationSection(
                    problems: problems,
                    issues: issues,
                    tasks: tasks,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Quick stats row showing counts and completion percentages
class _QuickStatsRow extends StatelessWidget {
  final List<Problem> problems;
  final List<Issue> issues;
  final List<Task> tasks;

  const _QuickStatsRow({
    required this.problems,
    required this.issues,
    required this.tasks,
  });

  @override
  Widget build(BuildContext context) {
    final completedProblems = problems.where((p) => p.status == ProblemStatus.resolved).length;
    final completedIssues = issues.where((i) => i.status == IssueStatus.completed).length;
    final completedTasks = tasks.where((t) => t.status == TaskStatus.completed).length;

    return Row(
      children: [
        Expanded(
          child: _StatCard(
            title: 'Problems',
            count: problems.length,
            completedCount: completedProblems,
            icon: Icons.lightbulb_outline,
            color: AppTheme.primaryColor,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _StatCard(
            title: 'Issues',
            count: issues.length,
            completedCount: completedIssues,
            icon: Icons.account_tree_outlined,
            color: AppTheme.secondaryColor,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _StatCard(
            title: 'Tasks',
            count: tasks.length,
            completedCount: completedTasks,
            icon: Icons.task_outlined,
            color: AppTheme.successColor,
          ),
        ),
      ],
    );
  }
}

/// Individual stat card
class _StatCard extends StatelessWidget {
  final String title;
  final int count;
  final int completedCount;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.title,
    required this.count,
    required this.completedCount,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final percentage = count > 0 ? (completedCount / count * 100).round() : 0;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.bgTertiary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: color, size: 24),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '$percentage%',
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            '$completedCount / $count',
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: count > 0 ? completedCount / count : 0,
              backgroundColor: AppTheme.bgTertiary,
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 6,
            ),
          ),
        ],
      ),
    );
  }
}

/// Development phases section
class _DevelopmentPhasesSection extends StatelessWidget {
  const _DevelopmentPhasesSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.bgTertiary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.rocket_launch, color: AppTheme.primaryColor),
              SizedBox(width: 8),
              Text(
                'Development Phases',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _PhaseItem(
            phase: 1,
            title: 'MVP Foundation',
            status: PhaseStatus.current,
            progress: 0.85,
            items: const [
              'MCP Server (12 tools)',
              'Flutter Desktop App',
              'Data Models & Storage',
              'UI Screens',
            ],
          ),
          _PhaseItem(
            phase: 2,
            title: 'Testing & Stability',
            status: PhaseStatus.current,
            progress: 0.90,
            items: const [
              'MCP Server Tests (51 tests)',
              'Flutter App Tests (145 tests)',
              'Error Handling',
            ],
          ),
          _PhaseItem(
            phase: 3,
            title: 'RAG Knowledge Base',
            status: PhaseStatus.planned,
            progress: 0,
            items: const [
              'Qdrant Vector DB',
              'Code Embeddings',
              'Semantic Search',
            ],
          ),
          _PhaseItem(
            phase: 4,
            title: 'Advanced Features',
            status: PhaseStatus.planned,
            progress: 0,
            items: const [
              'Dependency Graph',
              'Session Recording',
              'Analytics Dashboard',
            ],
          ),
          _PhaseItem(
            phase: 5,
            title: 'Integrations',
            status: PhaseStatus.planned,
            progress: 0,
            items: const [
              'GitHub/GitLab',
              'Slack/Discord',
              'Multiple AI Agents',
            ],
          ),
          _PhaseItem(
            phase: 6,
            title: 'Production Ready',
            status: PhaseStatus.planned,
            progress: 0,
            items: const [
              'Performance',
              'Security',
              'Distribution',
            ],
            isLast: true,
          ),
        ],
      ),
    );
  }
}

enum PhaseStatus { completed, current, planned }

/// Individual phase item
class _PhaseItem extends StatelessWidget {
  final int phase;
  final String title;
  final PhaseStatus status;
  final double progress;
  final List<String> items;
  final bool isLast;

  const _PhaseItem({
    required this.phase,
    required this.title,
    required this.status,
    required this.progress,
    required this.items,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      PhaseStatus.completed => AppTheme.successColor,
      PhaseStatus.current => AppTheme.primaryColor,
      PhaseStatus.planned => AppTheme.textMuted,
    };

    final icon = switch (status) {
      PhaseStatus.completed => Icons.check_circle,
      PhaseStatus.current => Icons.play_circle_filled,
      PhaseStatus.planned => Icons.circle_outlined,
    };

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Timeline indicator
        Column(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: status == PhaseStatus.planned
                    ? AppTheme.bgTertiary
                    : color.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 80,
                color: status == PhaseStatus.completed
                    ? color
                    : AppTheme.bgTertiary,
              ),
          ],
        ),
        const SizedBox(width: 16),
        // Content
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Phase $phase: $title',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: status == PhaseStatus.planned
                            ? AppTheme.textSecondary
                            : AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    if (status == PhaseStatus.current)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          '${(progress * 100).round()}%',
                          style: TextStyle(
                            color: color,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    if (status == PhaseStatus.completed)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'DONE',
                          style: TextStyle(
                            color: color,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                if (status == PhaseStatus.current && progress > 0)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: progress,
                        backgroundColor: AppTheme.bgTertiary,
                        valueColor: AlwaysStoppedAnimation<Color>(color),
                        minHeight: 4,
                      ),
                    ),
                  ),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: items.map((item) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.bgTertiary,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        item,
                        style: TextStyle(
                          fontSize: 12,
                          color: status == PhaseStatus.planned
                              ? AppTheme.textMuted
                              : AppTheme.textSecondary,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Current sprint section
class _CurrentSprintSection extends StatelessWidget {
  const _CurrentSprintSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.bgTertiary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(Icons.flag, color: AppTheme.warningColor),
                  SizedBox(width: 8),
                  Text(
                    'Current Sprint: Testing & Stability',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppTheme.warningColor.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'IN PROGRESS',
                  style: TextStyle(
                    color: AppTheme.warningColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text(
            'Sprint Goals',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 12),
          _SprintGoalItem(
            title: 'Create development roadmap',
            completed: true,
          ),
          _SprintGoalItem(
            title: 'Create MCP Server tests (Vitest)',
            completed: true,
            detail: '51 tests passing',
          ),
          _SprintGoalItem(
            title: 'Create Flutter App tests',
            completed: true,
            detail: '145 tests passing',
          ),
          _SprintGoalItem(
            title: 'All tests passing',
            completed: true,
          ),
          _SprintGoalItem(
            title: 'Run Flutter app successfully',
            completed: true,
          ),
          _SprintGoalItem(
            title: 'Add Roadmap screen',
            completed: true,
          ),
        ],
      ),
    );
  }
}

/// Sprint goal item
class _SprintGoalItem extends StatelessWidget {
  final String title;
  final bool completed;
  final String? detail;

  const _SprintGoalItem({
    required this.title,
    required this.completed,
    this.detail,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(
            completed ? Icons.check_circle : Icons.radio_button_unchecked,
            color: completed ? AppTheme.successColor : AppTheme.textMuted,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                color: completed ? AppTheme.textPrimary : AppTheme.textSecondary,
                decoration: completed ? TextDecoration.lineThrough : null,
              ),
            ),
          ),
          if (detail != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: AppTheme.successColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                detail!,
                style: const TextStyle(
                  color: AppTheme.successColor,
                  fontSize: 12,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Coordination section showing problems/issues/tasks relationships
class _CoordinationSection extends StatelessWidget {
  final List<Problem> problems;
  final List<Issue> issues;
  final List<Task> tasks;

  const _CoordinationSection({
    required this.problems,
    required this.issues,
    required this.tasks,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.bgTertiary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.hub, color: AppTheme.secondaryColor),
              SizedBox(width: 8),
              Text(
                'Work Coordination',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          if (problems.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Column(
                  children: [
                    Icon(
                      Icons.inbox_outlined,
                      size: 48,
                      color: AppTheme.textMuted,
                    ),
                    SizedBox(height: 16),
                    Text(
                      'No problems yet',
                      style: TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Create a problem to start tracking work',
                      style: TextStyle(color: AppTheme.textMuted),
                    ),
                  ],
                ),
              ),
            )
          else
            ...problems.map((problem) {
              final problemIssues = issues.where((i) => i.problemId == problem.id).toList();
              final problemTasks = tasks.where((t) => t.problemId == problem.id).toList();

              return _ProblemCoordinationCard(
                problem: problem,
                issues: problemIssues,
                tasks: problemTasks,
              );
            }),
        ],
      ),
    );
  }
}

/// Problem coordination card showing hierarchy
class _ProblemCoordinationCard extends StatelessWidget {
  final Problem problem;
  final List<Issue> issues;
  final List<Task> tasks;

  const _ProblemCoordinationCard({
    required this.problem,
    required this.issues,
    required this.tasks,
  });

  @override
  Widget build(BuildContext context) {
    final completedIssues = issues.where((i) => i.status == IssueStatus.completed).length;
    final completedTasks = tasks.where((t) => t.status == TaskStatus.completed).length;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.bgSecondary,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppTheme.getStatusColor(problem.status.name),
          width: 2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  problem.id,
                  style: const TextStyle(
                    color: AppTheme.primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  problem.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.getStatusColor(problem.status.name).withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  problem.status.name.toUpperCase(),
                  style: TextStyle(
                    color: AppTheme.getStatusColor(problem.status.name),
                    fontWeight: FontWeight.bold,
                    fontSize: 10,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _CoordinationStat(
                label: 'Issues',
                completed: completedIssues,
                total: issues.length,
                color: AppTheme.secondaryColor,
              ),
              const SizedBox(width: 24),
              _CoordinationStat(
                label: 'Tasks',
                completed: completedTasks,
                total: tasks.length,
                color: AppTheme.successColor,
              ),
              const SizedBox(width: 24),
              _CoordinationStat(
                label: 'Repos',
                completed: problem.repos.length,
                total: problem.repos.length,
                color: AppTheme.warningColor,
              ),
            ],
          ),
          if (issues.isNotEmpty) ...[
            const SizedBox(height: 12),
            const Divider(color: AppTheme.bgTertiary),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: issues.map((issue) {
                final issueTasks = tasks.where((t) => t.issueId == issue.id).toList();
                final completed = issueTasks.where((t) => t.status == TaskStatus.completed).length;

                return _IssueChip(
                  issue: issue,
                  completedTasks: completed,
                  totalTasks: issueTasks.length,
                );
              }).toList(),
            ),
          ],
        ],
      ),
    );
  }
}

/// Coordination stat display
class _CoordinationStat extends StatelessWidget {
  final String label;
  final int completed;
  final int total;
  final Color color;

  const _CoordinationStat({
    required this.label,
    required this.completed,
    required this.total,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppTheme.textMuted,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 2),
        Row(
          children: [
            Text(
              '$completed',
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            Text(
              ' / $total',
              style: const TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Issue chip with task progress
class _IssueChip extends StatelessWidget {
  final Issue issue;
  final int completedTasks;
  final int totalTasks;

  const _IssueChip({
    required this.issue,
    required this.completedTasks,
    required this.totalTasks,
  });

  @override
  Widget build(BuildContext context) {
    final statusColor = AppTheme.getStatusColor(issue.status.name);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: statusColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: statusColor.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            issue.status == IssueStatus.completed
                ? Icons.check_circle
                : issue.status == IssueStatus.inProgress
                    ? Icons.play_circle_outline
                    : Icons.circle_outlined,
            color: statusColor,
            size: 14,
          ),
          const SizedBox(width: 6),
          Text(
            issue.id,
            style: TextStyle(
              color: statusColor,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
          if (totalTasks > 0) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
              decoration: BoxDecoration(
                color: AppTheme.bgTertiary,
                borderRadius: BorderRadius.circular(3),
              ),
              child: Text(
                '$completedTasks/$totalTasks',
                style: const TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 10,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Loading card placeholder
class _LoadingCard extends StatelessWidget {
  const _LoadingCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.bgTertiary),
      ),
      child: const Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryColor),
        ),
      ),
    );
  }
}

/// Error card
class _ErrorCard extends StatelessWidget {
  final String error;

  const _ErrorCard({required this.error});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.errorColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.errorColor),
      ),
      child: Row(
        children: [
          const Icon(Icons.error_outline, color: AppTheme.errorColor),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              error,
              style: const TextStyle(color: AppTheme.errorColor),
            ),
          ),
        ],
      ),
    );
  }
}
