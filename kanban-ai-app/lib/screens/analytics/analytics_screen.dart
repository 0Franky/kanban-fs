import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../theme/app_theme.dart';

/// Analytics dashboard showing project metrics and statistics
class AnalyticsScreen extends ConsumerWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final problemsAsync = ref.watch(problemNotifierProvider);
    final issuesAsync = ref.watch(issueNotifierProvider);
    final tasksAsync = ref.watch(taskNotifierProvider);

    return Scaffold(
      backgroundColor: AppTheme.bgPrimary,
      body: CustomScrollView(
        slivers: [
          // Header
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: AppTheme.bgSecondary,
                border: Border(
                  bottom: BorderSide(color: AppTheme.bgTertiary),
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.analytics_outlined,
                    color: AppTheme.primaryColor,
                    size: 28,
                  ),
                  const Gap(12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Analytics',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        Text(
                          'Project metrics and progress tracking',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Time range selector (for future use)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppTheme.bgTertiary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.calendar_today, size: 16, color: AppTheme.textSecondary),
                        Gap(8),
                        Text(
                          'All Time',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Content
          SliverPadding(
            padding: const EdgeInsets.all(24),
            sliver: SliverToBoxAdapter(
              child: problemsAsync.when(
                data: (problems) => issuesAsync.when(
                  data: (issues) => tasksAsync.when(
                    data: (tasks) => _AnalyticsContent(
                      problems: problems,
                      issues: issues,
                      tasks: tasks,
                    ),
                    loading: () => const _LoadingState(),
                    error: (e, _) => _ErrorState(error: e.toString()),
                  ),
                  loading: () => const _LoadingState(),
                  error: (e, _) => _ErrorState(error: e.toString()),
                ),
                loading: () => const _LoadingState(),
                error: (e, _) => _ErrorState(error: e.toString()),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LoadingState extends StatelessWidget {
  const _LoadingState();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          Gap(16),
          Text(
            'Loading analytics...',
            style: TextStyle(color: AppTheme.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String error;

  const _ErrorState({required this.error});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 48, color: AppTheme.errorColor),
          const Gap(16),
          Text(
            'Error loading analytics',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
          const Gap(8),
          Text(
            error,
            style: const TextStyle(color: AppTheme.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _AnalyticsContent extends StatelessWidget {
  final List<Problem> problems;
  final List<Issue> issues;
  final List<Task> tasks;

  const _AnalyticsContent({
    required this.problems,
    required this.issues,
    required this.tasks,
  });

  @override
  Widget build(BuildContext context) {
    // Calculate metrics
    final metrics = _calculateMetrics();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Summary cards row
        Row(
          children: [
            Expanded(child: _SummaryCard(
              icon: Icons.report_problem_outlined,
              title: 'Problems',
              value: '${metrics.totalProblems}',
              subtitle: '${metrics.resolvedProblems} resolved',
              color: AppTheme.primaryColor,
            )),
            const Gap(16),
            Expanded(child: _SummaryCard(
              icon: Icons.account_tree_outlined,
              title: 'Issues',
              value: '${metrics.totalIssues}',
              subtitle: '${metrics.completedIssues} completed',
              color: AppTheme.secondaryColor,
            )),
            const Gap(16),
            Expanded(child: _SummaryCard(
              icon: Icons.task_alt,
              title: 'Tasks',
              value: '${metrics.totalTasks}',
              subtitle: '${metrics.completedTasks} completed',
              color: AppTheme.accentColor,
            )),
            const Gap(16),
            Expanded(child: _SummaryCard(
              icon: Icons.speed,
              title: 'Success Rate',
              value: '${metrics.successRate.toStringAsFixed(0)}%',
              subtitle: '${metrics.failedTasks} failed tasks',
              color: metrics.successRate >= 80
                  ? AppTheme.successColor
                  : metrics.successRate >= 50
                      ? AppTheme.warningColor
                      : AppTheme.errorColor,
            )),
          ],
        ),

        const Gap(24),

        // Progress section
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Problems progress
            Expanded(
              child: _ProgressCard(
                title: 'Problem Status',
                items: [
                  _ProgressItem('Draft', metrics.problemsByStatus['draft'] ?? 0, AppTheme.textMuted),
                  _ProgressItem('Analyzing', metrics.problemsByStatus['analyzing'] ?? 0, AppTheme.warningColor),
                  _ProgressItem('In Progress', metrics.problemsByStatus['in_progress'] ?? 0, AppTheme.primaryColor),
                  _ProgressItem('Resolved', metrics.problemsByStatus['resolved'] ?? 0, AppTheme.successColor),
                ],
                total: metrics.totalProblems,
              ),
            ),
            const Gap(16),
            // Issues progress
            Expanded(
              child: _ProgressCard(
                title: 'Issue Status',
                items: [
                  _ProgressItem('Pending', metrics.issuesByStatus['pending'] ?? 0, AppTheme.textMuted),
                  _ProgressItem('In Progress', metrics.issuesByStatus['in_progress'] ?? 0, AppTheme.primaryColor),
                  _ProgressItem('Completed', metrics.issuesByStatus['completed'] ?? 0, AppTheme.successColor),
                  _ProgressItem('Failed', metrics.issuesByStatus['failed'] ?? 0, AppTheme.errorColor),
                ],
                total: metrics.totalIssues,
              ),
            ),
            const Gap(16),
            // Tasks progress
            Expanded(
              child: _ProgressCard(
                title: 'Task Status',
                items: [
                  _ProgressItem('Pending', metrics.tasksByStatus['pending'] ?? 0, AppTheme.textMuted),
                  _ProgressItem('Running', metrics.tasksByStatus['running'] ?? 0, AppTheme.warningColor),
                  _ProgressItem('Completed', metrics.tasksByStatus['completed'] ?? 0, AppTheme.successColor),
                  _ProgressItem('Failed', metrics.tasksByStatus['failed'] ?? 0, AppTheme.errorColor),
                ],
                total: metrics.totalTasks,
              ),
            ),
          ],
        ),

        const Gap(24),

        // Repo distribution & Complexity breakdown
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Repo distribution
            Expanded(
              child: _DistributionCard(
                title: 'Tasks by Repository',
                items: metrics.tasksByRepo.entries
                    .map((e) => _DistributionItem(e.key, e.value))
                    .toList(),
                total: metrics.totalTasks,
              ),
            ),
            const Gap(16),
            // Complexity distribution
            Expanded(
              child: _DistributionCard(
                title: 'Issues by Complexity',
                items: [
                  _DistributionItem('XS', metrics.issuesByComplexity['xs'] ?? 0),
                  _DistributionItem('S', metrics.issuesByComplexity['s'] ?? 0),
                  _DistributionItem('M', metrics.issuesByComplexity['m'] ?? 0),
                  _DistributionItem('L', metrics.issuesByComplexity['l'] ?? 0),
                  _DistributionItem('XL', metrics.issuesByComplexity['xl'] ?? 0),
                ],
                total: metrics.totalIssues,
              ),
            ),
            const Gap(16),
            // Risk distribution
            Expanded(
              child: _RiskCard(
                title: 'Risk Distribution',
                lowRisk: metrics.issuesLowRisk,
                mediumRisk: metrics.issuesMediumRisk,
                highRisk: metrics.issuesHighRisk,
                total: metrics.totalIssues,
              ),
            ),
          ],
        ),

        const Gap(24),

        // Recent activity (simplified without charts library)
        _RecentActivityCard(
          problems: problems,
          issues: issues,
          tasks: tasks,
        ),
      ],
    );
  }

  _Metrics _calculateMetrics() {
    // Problem metrics
    final totalProblems = problems.length;
    final resolvedProblems = problems.where((p) => p.status == ProblemStatus.resolved).length;
    final problemsByStatus = <String, int>{};
    for (final p in problems) {
      final status = p.status.name;
      problemsByStatus[status] = (problemsByStatus[status] ?? 0) + 1;
    }

    // Issue metrics
    final totalIssues = issues.length;
    final completedIssues = issues.where((i) => i.status == IssueStatus.completed).length;
    final issuesByStatus = <String, int>{};
    for (final i in issues) {
      final status = i.status.name;
      issuesByStatus[status] = (issuesByStatus[status] ?? 0) + 1;
    }

    // Complexity
    final issuesByComplexity = <String, int>{};
    for (final i in issues) {
      final complexity = i.metadata.complexity.name;
      issuesByComplexity[complexity] = (issuesByComplexity[complexity] ?? 0) + 1;
    }

    // Risk
    final issuesLowRisk = issues.where((i) => i.metadata.risk <= 3).length;
    final issuesMediumRisk = issues.where((i) => i.metadata.risk > 3 && i.metadata.risk <= 7).length;
    final issuesHighRisk = issues.where((i) => i.metadata.risk > 7).length;

    // Task metrics
    final totalTasks = tasks.length;
    final completedTasks = tasks.where((t) => t.status == TaskStatus.completed).length;
    final failedTasks = tasks.where((t) => t.status == TaskStatus.failed).length;
    final tasksByStatus = <String, int>{};
    for (final t in tasks) {
      final status = t.status.name;
      tasksByStatus[status] = (tasksByStatus[status] ?? 0) + 1;
    }

    // Repo distribution
    final tasksByRepo = <String, int>{};
    for (final t in tasks) {
      tasksByRepo[t.repo] = (tasksByRepo[t.repo] ?? 0) + 1;
    }

    // Success rate
    final finishedTasks = completedTasks + failedTasks;
    final successRate = finishedTasks > 0 ? (completedTasks / finishedTasks) * 100 : 100.0;

    return _Metrics(
      totalProblems: totalProblems,
      resolvedProblems: resolvedProblems,
      problemsByStatus: problemsByStatus,
      totalIssues: totalIssues,
      completedIssues: completedIssues,
      issuesByStatus: issuesByStatus,
      issuesByComplexity: issuesByComplexity,
      issuesLowRisk: issuesLowRisk,
      issuesMediumRisk: issuesMediumRisk,
      issuesHighRisk: issuesHighRisk,
      totalTasks: totalTasks,
      completedTasks: completedTasks,
      failedTasks: failedTasks,
      tasksByStatus: tasksByStatus,
      tasksByRepo: tasksByRepo,
      successRate: successRate,
    );
  }
}

class _Metrics {
  final int totalProblems;
  final int resolvedProblems;
  final Map<String, int> problemsByStatus;
  final int totalIssues;
  final int completedIssues;
  final Map<String, int> issuesByStatus;
  final Map<String, int> issuesByComplexity;
  final int issuesLowRisk;
  final int issuesMediumRisk;
  final int issuesHighRisk;
  final int totalTasks;
  final int completedTasks;
  final int failedTasks;
  final Map<String, int> tasksByStatus;
  final Map<String, int> tasksByRepo;
  final double successRate;

  _Metrics({
    required this.totalProblems,
    required this.resolvedProblems,
    required this.problemsByStatus,
    required this.totalIssues,
    required this.completedIssues,
    required this.issuesByStatus,
    required this.issuesByComplexity,
    required this.issuesLowRisk,
    required this.issuesMediumRisk,
    required this.issuesHighRisk,
    required this.totalTasks,
    required this.completedTasks,
    required this.failedTasks,
    required this.tasksByStatus,
    required this.tasksByRepo,
    required this.successRate,
  });
}

class _SummaryCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final String subtitle;
  final Color color;

  const _SummaryCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.subtitle,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.bgSecondary,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.bgTertiary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const Spacer(),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppTheme.textSecondary,
                ),
              ),
            ],
          ),
          const Gap(16),
          Text(
            value,
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const Gap(4),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 12,
              color: AppTheme.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProgressItem {
  final String label;
  final int count;
  final Color color;

  _ProgressItem(this.label, this.count, this.color);
}

class _ProgressCard extends StatelessWidget {
  final String title;
  final List<_ProgressItem> items;
  final int total;

  const _ProgressCard({
    required this.title,
    required this.items,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.bgSecondary,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.bgTertiary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
          const Gap(16),
          // Progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: SizedBox(
              height: 8,
              child: total > 0
                  ? Row(
                      children: items.where((i) => i.count > 0).map((item) {
                        return Expanded(
                          flex: item.count,
                          child: Container(color: item.color),
                        );
                      }).toList(),
                    )
                  : Container(color: AppTheme.bgTertiary),
            ),
          ),
          const Gap(16),
          // Legend
          ...items.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: item.color,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const Gap(8),
                    Text(
                      item.label,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${item.count}',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const Gap(4),
                    Text(
                      total > 0 ? '(${(item.count / total * 100).toStringAsFixed(0)}%)' : '(0%)',
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppTheme.textMuted,
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}

class _DistributionItem {
  final String label;
  final int count;

  _DistributionItem(this.label, this.count);
}

class _DistributionCard extends StatelessWidget {
  final String title;
  final List<_DistributionItem> items;
  final int total;

  const _DistributionCard({
    required this.title,
    required this.items,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final sortedItems = List.of(items)..sort((a, b) => b.count.compareTo(a.count));
    final maxCount = sortedItems.isNotEmpty ? sortedItems.first.count : 1;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.bgSecondary,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.bgTertiary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
          const Gap(16),
          if (items.isEmpty || total == 0)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  'No data available',
                  style: TextStyle(color: AppTheme.textMuted),
                ),
              ),
            )
          else
            ...sortedItems.take(6).map((item) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            item.label,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                          Text(
                            '${item.count}',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.textPrimary,
                            ),
                          ),
                        ],
                      ),
                      const Gap(4),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(2),
                        child: LinearProgressIndicator(
                          value: maxCount > 0 ? item.count / maxCount : 0,
                          backgroundColor: AppTheme.bgTertiary,
                          valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryColor),
                          minHeight: 4,
                        ),
                      ),
                    ],
                  ),
                )),
        ],
      ),
    );
  }
}

class _RiskCard extends StatelessWidget {
  final String title;
  final int lowRisk;
  final int mediumRisk;
  final int highRisk;
  final int total;

  const _RiskCard({
    required this.title,
    required this.lowRisk,
    required this.mediumRisk,
    required this.highRisk,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.bgSecondary,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.bgTertiary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
          const Gap(16),
          if (total == 0)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  'No data available',
                  style: TextStyle(color: AppTheme.textMuted),
                ),
              ),
            )
          else
            Row(
              children: [
                Expanded(
                  child: _RiskIndicator(
                    label: 'Low',
                    count: lowRisk,
                    total: total,
                    color: AppTheme.successColor,
                    icon: Icons.check_circle_outline,
                  ),
                ),
                const Gap(12),
                Expanded(
                  child: _RiskIndicator(
                    label: 'Medium',
                    count: mediumRisk,
                    total: total,
                    color: AppTheme.warningColor,
                    icon: Icons.warning_amber_outlined,
                  ),
                ),
                const Gap(12),
                Expanded(
                  child: _RiskIndicator(
                    label: 'High',
                    count: highRisk,
                    total: total,
                    color: AppTheme.errorColor,
                    icon: Icons.error_outline,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _RiskIndicator extends StatelessWidget {
  final String label;
  final int count;
  final int total;
  final Color color;
  final IconData icon;

  const _RiskIndicator({
    required this.label,
    required this.count,
    required this.total,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final percentage = total > 0 ? (count / total * 100).toStringAsFixed(0) : '0';

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const Gap(8),
          Text(
            '$count',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: AppTheme.textSecondary,
            ),
          ),
          Text(
            '$percentage%',
            style: TextStyle(
              fontSize: 10,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _RecentActivityCard extends StatelessWidget {
  final List<Problem> problems;
  final List<Issue> issues;
  final List<Task> tasks;

  const _RecentActivityCard({
    required this.problems,
    required this.issues,
    required this.tasks,
  });

  @override
  Widget build(BuildContext context) {
    // Get recent activities (last 10)
    final activities = <_Activity>[];

    for (final p in problems) {
      activities.add(_Activity(
        type: 'Problem',
        title: p.title,
        status: p.status.name,
        timestamp: p.updated ?? p.created,
        icon: Icons.report_problem_outlined,
        color: AppTheme.primaryColor,
      ));
    }

    for (final i in issues) {
      activities.add(_Activity(
        type: 'Issue',
        title: i.title,
        status: i.status.name,
        timestamp: i.updated ?? i.created,
        icon: Icons.account_tree_outlined,
        color: AppTheme.secondaryColor,
      ));
    }

    for (final t in tasks) {
      activities.add(_Activity(
        type: 'Task',
        title: t.title,
        status: t.status.name,
        timestamp: t.updated ?? t.created,
        icon: Icons.task_alt,
        color: AppTheme.accentColor,
      ));
    }

    // Sort by timestamp descending
    activities.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    final recentActivities = activities.take(10).toList();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.bgSecondary,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.bgTertiary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.history, size: 18, color: AppTheme.textSecondary),
              Gap(8),
              Text(
                'Recent Activity',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                ),
              ),
            ],
          ),
          const Gap(16),
          if (recentActivities.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  'No recent activity',
                  style: TextStyle(color: AppTheme.textMuted),
                ),
              ),
            )
          else
            ...recentActivities.map((activity) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: activity.color.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Icon(activity.icon, size: 14, color: activity.color),
                      ),
                      const Gap(12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: AppTheme.bgTertiary,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    activity.type,
                                    style: const TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                      color: AppTheme.textMuted,
                                    ),
                                  ),
                                ),
                                const Gap(8),
                                Expanded(
                                  child: Text(
                                    activity.title,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppTheme.textPrimary,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const Gap(12),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppTheme.getStatusColor(activity.status).withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          activity.status,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                            color: AppTheme.getStatusColor(activity.status),
                          ),
                        ),
                      ),
                    ],
                  ),
                )),
        ],
      ),
    );
  }
}

class _Activity {
  final String type;
  final String title;
  final String status;
  final String timestamp;
  final IconData icon;
  final Color color;

  _Activity({
    required this.type,
    required this.title,
    required this.status,
    required this.timestamp,
    required this.icon,
    required this.color,
  });
}
