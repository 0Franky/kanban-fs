import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../theme/app_theme.dart';
import '../../widgets/status_badge.dart';
import '../../widgets/complexity_badge.dart';
import 'problem_form_dialog.dart';
import 'problem_detail_screen.dart';

/// Screen showing list of all problems
class ProblemListScreen extends ConsumerWidget {
  const ProblemListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final problemsAsync = ref.watch(problemNotifierProvider);

    return Scaffold(
      backgroundColor: AppTheme.bgPrimary,
      body: Column(
        children: [
          // Header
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
                  Icons.lightbulb,
                  color: AppTheme.primaryColor,
                  size: 28,
                ),
                const Gap(12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Problems',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      Text(
                        'Define problems and let AI analyze them',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () => _showCreateDialog(context, ref),
                  icon: const Icon(Icons.add, size: 20),
                  label: const Text('New Problem'),
                ),
              ],
            ),
          ),

          // Content
          Expanded(
            child: problemsAsync.when(
              data: (problems) {
                if (problems.isEmpty) {
                  return _buildEmptyState(context, ref);
                }
                return _buildProblemList(context, ref, problems);
              },
              loading: () => const Center(
                child: CircularProgressIndicator(),
              ),
              error: (error, stack) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 48,
                      color: AppTheme.errorColor,
                    ),
                    const Gap(16),
                    Text(
                      'Error loading problems',
                      style: TextStyle(color: AppTheme.textSecondary),
                    ),
                    const Gap(8),
                    Text(
                      error.toString(),
                      style: TextStyle(
                        color: AppTheme.textMuted,
                        fontSize: 12,
                      ),
                    ),
                    const Gap(16),
                    OutlinedButton(
                      onPressed: () => ref.invalidate(problemNotifierProvider),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, WidgetRef ref) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppTheme.bgSecondary,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.lightbulb_outline,
              size: 40,
              color: AppTheme.textMuted,
            ),
          ),
          const Gap(24),
          const Text(
            'No problems yet',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
          const Gap(8),
          const Text(
            'Create your first problem to get started',
            style: TextStyle(color: AppTheme.textSecondary),
          ),
          const Gap(24),
          ElevatedButton.icon(
            onPressed: () => _showCreateDialog(context, ref),
            icon: const Icon(Icons.add),
            label: const Text('Create Problem'),
          ),
        ],
      ),
    );
  }

  Widget _buildProblemList(BuildContext context, WidgetRef ref, List<Problem> problems) {
    return ListView.builder(
      padding: const EdgeInsets.all(24),
      itemCount: problems.length,
      itemBuilder: (context, index) {
        final problem = problems[index];
        return _ProblemCard(problem: problem);
      },
    );
  }

  void _showCreateDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => const ProblemFormDialog(),
    );
  }
}

class _ProblemCard extends ConsumerWidget {
  final Problem problem;

  const _ProblemCard({required this.problem});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final issuesAsync = ref.watch(issuesByProblemProvider(problem.id));

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () {
          ref.read(selectedProblemIdProvider.notifier).state = problem.id;
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => ProblemDetailScreen(problemId: problem.id),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header row
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.bgTertiary,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      problem.id,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textSecondary,
                        fontFamily: 'JetBrainsMono',
                      ),
                    ),
                  ),
                  const Gap(12),
                  Expanded(
                    child: Text(
                      problem.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                  ),
                  StatusBadge(status: problem.status.name),
                ],
              ),

              const Gap(12),

              // Spec summary
              if (problem.spec.what.isNotEmpty)
                Text(
                  problem.spec.what,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppTheme.textSecondary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),

              const Gap(16),

              // Footer row
              Row(
                children: [
                  // Repos
                  if (problem.repos.isNotEmpty) ...[
                    const Icon(
                      Icons.folder_outlined,
                      size: 16,
                      color: AppTheme.textMuted,
                    ),
                    const Gap(4),
                    Text(
                      problem.repos.join(', '),
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppTheme.textMuted,
                      ),
                    ),
                    const Gap(16),
                  ],

                  // Issues count
                  issuesAsync.when(
                    data: (issues) => Row(
                      children: [
                        const Icon(
                          Icons.account_tree_outlined,
                          size: 16,
                          color: AppTheme.textMuted,
                        ),
                        const Gap(4),
                        Text(
                          '${issues.length} issues',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppTheme.textMuted,
                          ),
                        ),
                      ],
                    ),
                    loading: () => const SizedBox.shrink(),
                    error: (_, __) => const SizedBox.shrink(),
                  ),

                  const Spacer(),

                  // Complexity
                  ComplexityBadge(complexity: problem.metadata.estimatedComplexity.name),

                  const Gap(8),

                  // Tags
                  ...problem.metadata.tags.take(3).map((tag) => Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: Chip(
                          label: Text(tag),
                          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          visualDensity: VisualDensity.compact,
                        ),
                      )),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
