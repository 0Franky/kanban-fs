import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../theme/app_theme.dart';
import '../../widgets/status_badge.dart';
import '../../widgets/complexity_badge.dart';
import '../../widgets/dependency_graph.dart';

/// Screen showing issues with dependency graph
class IssuesListScreen extends ConsumerWidget {
  const IssuesListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedProblemId = ref.watch(selectedProblemIdProvider);
    final problemsAsync = ref.watch(problemNotifierProvider);

    return Scaffold(
      backgroundColor: AppTheme.bgPrimary,
      body: Column(
        children: [
          // Header with problem selector
          Container(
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
                  Icons.account_tree,
                  color: AppTheme.primaryColor,
                  size: 28,
                ),
                const Gap(12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Issues',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      Text(
                        'Manage issues and their dependencies',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),

                // Problem selector
                problemsAsync.when(
                  data: (problems) {
                    if (problems.isEmpty) {
                      return const Text(
                        'No problems',
                        style: TextStyle(color: AppTheme.textMuted),
                      );
                    }
                    return DropdownButton<String?>(
                      value: selectedProblemId,
                      hint: const Text('Select Problem'),
                      items: [
                        const DropdownMenuItem(
                          value: null,
                          child: Text('All Problems'),
                        ),
                        ...problems.map((p) => DropdownMenuItem(
                              value: p.id,
                              child: Text('${p.id}: ${p.title}'),
                            )),
                      ],
                      onChanged: (value) {
                        ref.read(selectedProblemIdProvider.notifier).state = value;
                      },
                    );
                  },
                  loading: () => const CircularProgressIndicator(),
                  error: (_, __) => const Text('Error'),
                ),
              ],
            ),
          ),

          // Content
          Expanded(
            child: selectedProblemId == null
                ? _AllIssuesView()
                : _ProblemIssuesView(problemId: selectedProblemId),
          ),
        ],
      ),
    );
  }
}

class _AllIssuesView extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final issuesAsync = ref.watch(issueNotifierProvider);

    return issuesAsync.when(
      data: (issues) {
        if (issues.isEmpty) {
          return _buildEmptyState();
        }
        return _IssuesList(issues: issues);
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => Center(
        child: Text(
          'Error: $error',
          style: const TextStyle(color: AppTheme.errorColor),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.account_tree_outlined,
            size: 64,
            color: AppTheme.textMuted,
          ),
          Gap(16),
          Text(
            'No issues yet',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
          Gap(8),
          Text(
            'Issues will appear here when you analyze problems',
            style: TextStyle(color: AppTheme.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _ProblemIssuesView extends ConsumerWidget {
  final String problemId;

  const _ProblemIssuesView({required this.problemId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final issuesAsync = ref.watch(issuesByProblemProvider(problemId));
    final problemAsync = ref.watch(problemProvider(problemId));

    return Row(
      children: [
        // Issues list
        Expanded(
          flex: 3,
          child: issuesAsync.when(
            data: (issues) {
              if (issues.isEmpty) {
                return _buildEmptyState();
              }
              return _IssuesList(issues: issues, problemId: problemId);
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, _) => Center(
              child: Text(
                'Error: $error',
                style: const TextStyle(color: AppTheme.errorColor),
              ),
            ),
          ),
        ),

        // Dependency graph sidebar
        Container(
          width: 400,
          decoration: const BoxDecoration(
            color: AppTheme.bgSecondary,
            border: Border(
              left: BorderSide(color: AppTheme.bgTertiary),
            ),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    const Icon(Icons.device_hub, size: 20, color: AppTheme.textSecondary),
                    const Gap(8),
                    const Text(
                      'Dependency Graph',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: issuesAsync.when(
                  data: (issues) => DependencyGraph(issues: issues),
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (_, __) => const SizedBox.shrink(),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.account_tree_outlined,
            size: 64,
            color: AppTheme.textMuted,
          ),
          Gap(16),
          Text(
            'No issues for this problem',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
          Gap(8),
          Text(
            'Analyze the problem to generate issues',
            style: TextStyle(color: AppTheme.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _IssuesList extends ConsumerWidget {
  final List<Issue> issues;
  final String? problemId;

  const _IssuesList({required this.issues, this.problemId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // If problemId is provided, enable reordering
    if (problemId != null) {
      return ReorderableListView.builder(
        padding: const EdgeInsets.all(24),
        itemCount: issues.length,
        buildDefaultDragHandles: false,
        onReorder: (oldIndex, newIndex) {
          if (newIndex > oldIndex) {
            newIndex -= 1;
          }
          ref.read(issueNotifierProvider.notifier).reorderIssues(
                problemId!,
                oldIndex,
                newIndex,
              );
        },
        itemBuilder: (context, index) {
          return _ReorderableIssueCard(
            key: ValueKey(issues[index].id),
            issue: issues[index],
            allIssues: issues,
            index: index,
          );
        },
      );
    }

    // Without problemId, show regular list
    return ListView.builder(
      padding: const EdgeInsets.all(24),
      itemCount: issues.length,
      itemBuilder: (context, index) {
        return _IssueCard(
          issue: issues[index],
          allIssues: issues,
        );
      },
    );
  }
}

class _ReorderableIssueCard extends ConsumerWidget {
  final Issue issue;
  final List<Issue> allIssues;
  final int index;

  const _ReorderableIssueCard({
    super.key,
    required this.issue,
    required this.allIssues,
    required this.index,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drag handle
          ReorderableDragStartListener(
            index: index,
            child: Container(
              width: 40,
              height: double.infinity,
              decoration: const BoxDecoration(
                color: AppTheme.bgTertiary,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12),
                  bottomLeft: Radius.circular(12),
                ),
              ),
              child: const Center(
                child: Icon(
                  Icons.drag_indicator,
                  color: AppTheme.textMuted,
                  size: 20,
                ),
              ),
            ),
          ),
          // Issue content
          Expanded(
            child: _IssueCardContent(issue: issue, allIssues: allIssues),
          ),
        ],
      ),
    );
  }
}

class _IssueCard extends StatelessWidget {
  final Issue issue;
  final List<Issue> allIssues;

  const _IssueCard({
    required this.issue,
    required this.allIssues,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: _IssueCardContent(issue: issue, allIssues: allIssues),
    );
  }
}

class _IssueCardContent extends ConsumerWidget {
  final Issue issue;
  final List<Issue> allIssues;

  const _IssueCardContent({
    required this.issue,
    required this.allIssues,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasksAsync = ref.watch(tasksByIssueProvider(issue.id));

    // Check if blocked by dependencies
    final isBlocked = issue.dependencies.any((depId) {
      final depIssue = allIssues.where((i) => i.id == depId).firstOrNull;
      return depIssue != null && depIssue.status != IssueStatus.completed;
    });

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.bgTertiary,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    issue.id,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textSecondary,
                      fontFamily: 'JetBrainsMono',
                    ),
                  ),
                ),
                const Gap(8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.accentColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.folder, size: 12, color: AppTheme.accentColor),
                      const Gap(4),
                      Text(
                        issue.repo,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: AppTheme.accentColor,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                if (isBlocked) ...[
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppTheme.warningColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.block, size: 12, color: AppTheme.warningColor),
                        Gap(4),
                        Text(
                          'Blocked',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: AppTheme.warningColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Gap(8),
                ],
                StatusBadge(status: issue.status.name),
              ],
            ),

            const Gap(12),

            // Title
            Text(
              issue.title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimary,
              ),
            ),

            // Description
            if (issue.description.isNotEmpty) ...[
              const Gap(8),
              Text(
                issue.description,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppTheme.textSecondary,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],

            const Gap(16),

            // Dependencies
            if (issue.dependencies.isNotEmpty) ...[
              Row(
                children: [
                  const Icon(Icons.arrow_back, size: 14, color: AppTheme.textMuted),
                  const Gap(4),
                  const Text(
                    'Depends on: ',
                    style: TextStyle(fontSize: 12, color: AppTheme.textMuted),
                  ),
                  ...issue.dependencies.map((depId) {
                    final depIssue = allIssues.where((i) => i.id == depId).firstOrNull;
                    final isCompleted = depIssue?.status == IssueStatus.completed;
                    return Container(
                      margin: const EdgeInsets.only(right: 6),
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: isCompleted
                            ? AppTheme.successColor.withOpacity(0.1)
                            : AppTheme.bgTertiary,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (isCompleted)
                            const Icon(Icons.check, size: 10, color: AppTheme.successColor)
                          else
                            const Icon(Icons.schedule, size: 10, color: AppTheme.textMuted),
                          const Gap(4),
                          Text(
                            depId,
                            style: TextStyle(
                              fontSize: 11,
                              color: isCompleted ? AppTheme.successColor : AppTheme.textMuted,
                              fontFamily: 'JetBrainsMono',
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
              const Gap(12),
            ],

            // Footer row
            Row(
              children: [
                // Target files
                if (issue.targetFiles.isNotEmpty) ...[
                  const Icon(Icons.description, size: 14, color: AppTheme.textMuted),
                  const Gap(4),
                  Text(
                    '${issue.targetFiles.length} files',
                    style: const TextStyle(fontSize: 12, color: AppTheme.textMuted),
                  ),
                  const Gap(16),
                ],

                // Tasks count
                tasksAsync.when(
                  data: (tasks) => Row(
                    children: [
                      const Icon(Icons.task_alt, size: 14, color: AppTheme.textMuted),
                      const Gap(4),
                      Text(
                        '${tasks.where((t) => t.status == TaskStatus.completed).length}/${tasks.length} tasks',
                        style: const TextStyle(fontSize: 12, color: AppTheme.textMuted),
                      ),
                    ],
                  ),
                  loading: () => const SizedBox.shrink(),
                  error: (_, __) => const SizedBox.shrink(),
                ),

                const Spacer(),

                ComplexityBadge(complexity: issue.metadata.complexity.name),

                const Gap(8),

                // Risk
                Text(
                  'Risk: ${issue.metadata.risk}/10',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppTheme.getSeverityColor(
                      issue.metadata.risk > 7
                          ? 'critical'
                          : issue.metadata.risk > 4
                              ? 'medium'
                              : 'low',
                    ),
                  ),
                ),
              ],
            ),

            // Risk warnings
            if (issue.riskWarnings.isNotEmpty) ...[
              const Gap(12),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppTheme.warningColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppTheme.warningColor.withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.warning_amber, size: 16, color: AppTheme.warningColor),
                    const Gap(8),
                    Expanded(
                      child: Text(
                        '${issue.riskWarnings.length} risk warning(s)',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppTheme.warningColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],

            // Actions
            const Gap(16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (issue.status == IssueStatus.pending && !isBlocked)
                  OutlinedButton.icon(
                    onPressed: () => _startIssue(ref),
                    icon: const Icon(Icons.play_arrow, size: 18),
                    label: const Text('Start'),
                  ),
                if (issue.status == IssueStatus.inProgress)
                  OutlinedButton.icon(
                    onPressed: () {
                      ref.read(currentViewProvider.notifier).state = AppView.kanban;
                    },
                    icon: const Icon(Icons.view_kanban, size: 18),
                    label: const Text('View Tasks'),
                  ),
              ],
            ),
          ],
        ),
    );
  }

  void _startIssue(WidgetRef ref) async {
    await ref.read(issueNotifierProvider.notifier).updateIssueStatus(
          issue.id,
          IssueStatus.inProgress,
        );
  }
}

