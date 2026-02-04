import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../theme/app_theme.dart';
import '../../widgets/status_badge.dart';
import '../../widgets/complexity_badge.dart';
import '../../widgets/terminal_widget.dart';
import 'problem_form_dialog.dart';

/// Provider to track terminal visibility per problem
final problemTerminalVisibleProvider = StateProvider.family<bool, String>((ref, problemId) => false);

/// Detail view for a single problem
class ProblemDetailScreen extends ConsumerWidget {
  final String problemId;

  const ProblemDetailScreen({super.key, required this.problemId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final problemAsync = ref.watch(problemProvider(problemId));
    final issuesAsync = ref.watch(issuesByProblemProvider(problemId));

    return Scaffold(
      backgroundColor: AppTheme.bgPrimary,
      appBar: AppBar(
        backgroundColor: AppTheme.bgSecondary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: problemAsync.when(
          data: (problem) => Text(problem?.title ?? 'Problem'),
          loading: () => const Text('Loading...'),
          error: (_, __) => const Text('Error'),
        ),
        actions: [
          problemAsync.when(
            data: (problem) {
              if (problem == null) return const SizedBox.shrink();
              return Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: () => _showEditDialog(context, problem),
                    tooltip: 'Edit',
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => _confirmDelete(context, ref, problem),
                    tooltip: 'Delete',
                  ),
                ],
              );
            },
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
          ),
        ],
      ),
      body: problemAsync.when(
        data: (problem) {
          if (problem == null) {
            return const Center(child: Text('Problem not found'));
          }
          return _buildContent(context, ref, problem, issuesAsync);
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Text(
            'Error: $error',
            style: const TextStyle(color: AppTheme.errorColor),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    WidgetRef ref,
    Problem problem,
    AsyncValue<List<Issue>> issuesAsync,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Main content
        Expanded(
          flex: 2,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header card
                _buildHeaderCard(problem),

                const Gap(24),

                // Spec section
                _buildSpecSection(problem),

                const Gap(24),

                // Analysis section
                if (problem.analysis != null) ...[
                  _buildAnalysisSection(problem.analysis!),
                  const Gap(24),
                ],

                // Risk warnings
                if (problem.riskWarnings.isNotEmpty) ...[
                  _buildRiskWarnings(problem.riskWarnings),
                  const Gap(24),
                ],

                // Actions
                _buildActionsSection(context, ref, problem),
              ],
            ),
          ),
        ),

        // Sidebar
        Container(
          width: 400,
          decoration: const BoxDecoration(
            color: AppTheme.bgSecondary,
            border: Border(left: BorderSide(color: AppTheme.bgTertiary)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Issues header
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    const Icon(Icons.account_tree, size: 20, color: AppTheme.textSecondary),
                    const Gap(8),
                    const Text(
                      'Issues',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const Spacer(),
                    issuesAsync.when(
                      data: (issues) => Text(
                        '${issues.length}',
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                      loading: () => const SizedBox.shrink(),
                      error: (_, __) => const SizedBox.shrink(),
                    ),
                  ],
                ),
              ),

              const Divider(height: 1),

              // Issues list
              Expanded(
                child: issuesAsync.when(
                  data: (issues) {
                    if (issues.isEmpty) {
                      return const Center(
                        child: Text(
                          'No issues yet.\nAnalyze the problem to create issues.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: AppTheme.textMuted),
                        ),
                      );
                    }
                    return ListView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: issues.length,
                      itemBuilder: (context, index) {
                        return _IssueCard(issue: issues[index]);
                      },
                    );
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
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHeaderCard(Problem problem) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppTheme.bgTertiary,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    problem.id,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textSecondary,
                      fontFamily: 'JetBrainsMono',
                    ),
                  ),
                ),
                const Gap(12),
                StatusBadge(status: problem.status.name),
                const Gap(12),
                ComplexityBadge(complexity: problem.metadata.estimatedComplexity.name),
                const Spacer(),
                Text(
                  'Risk: ${problem.metadata.riskScore}/10',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppTheme.getSeverityColor(
                      problem.metadata.riskScore > 7
                          ? 'critical'
                          : problem.metadata.riskScore > 4
                              ? 'medium'
                              : 'low',
                    ),
                  ),
                ),
              ],
            ),
            const Gap(16),
            Text(
              problem.title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimary,
              ),
            ),
            const Gap(12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ...problem.repos.map((repo) => Chip(
                      avatar: const Icon(Icons.folder, size: 16),
                      label: Text(repo),
                    )),
                ...problem.metadata.tags.map((tag) => Chip(
                      label: Text(tag),
                      backgroundColor: AppTheme.primaryColor.withOpacity(0.1),
                    )),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpecSection(Problem problem) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Problem Specification',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimary,
              ),
            ),
            const Gap(16),

            // What
            _buildSpecItem(
              icon: Icons.help_outline,
              label: 'What',
              content: problem.spec.what,
            ),

            // Expected
            if (problem.spec.expected.isNotEmpty) ...[
              const Gap(16),
              _buildSpecItem(
                icon: Icons.check_circle_outline,
                label: 'Expected',
                content: problem.spec.expected,
                color: AppTheme.successColor,
              ),
            ],

            // Actual
            if (problem.spec.actual.isNotEmpty) ...[
              const Gap(16),
              _buildSpecItem(
                icon: Icons.error_outline,
                label: 'Actual',
                content: problem.spec.actual,
                color: AppTheme.errorColor,
              ),
            ],

            // Acceptance
            if (problem.spec.acceptance.isNotEmpty) ...[
              const Gap(16),
              _buildSpecItem(
                icon: Icons.checklist,
                label: 'Acceptance Criteria',
                content: problem.spec.acceptance.map((c) => '• $c').join('\n'),
              ),
            ],

            // Constraints
            if (problem.spec.constraints.isNotEmpty) ...[
              const Gap(16),
              _buildSpecItem(
                icon: Icons.block,
                label: 'Constraints',
                content: problem.spec.constraints.map((c) => '• $c').join('\n'),
                color: AppTheme.warningColor,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSpecItem({
    required IconData icon,
    required String label,
    required String content,
    Color? color,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: color ?? AppTheme.textSecondary),
            const Gap(8),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: color ?? AppTheme.textSecondary,
              ),
            ),
          ],
        ),
        const Gap(8),
        Text(
          content,
          style: const TextStyle(
            fontSize: 14,
            color: AppTheme.textPrimary,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildAnalysisSection(ProblemAnalysis analysis) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.psychology, size: 20, color: AppTheme.primaryColor),
                Gap(8),
                Text(
                  'AI Analysis',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ],
            ),
            const Gap(16),

            // Relevant files
            if (analysis.filesRelevant.isNotEmpty) ...[
              const Text(
                'Relevant Files',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.textSecondary,
                ),
              ),
              const Gap(8),
              ...analysis.filesRelevant.map((f) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      children: [
                        const Icon(Icons.description, size: 16, color: AppTheme.textMuted),
                        const Gap(8),
                        Text(
                          '${f.repo}/${f.path}',
                          style: const TextStyle(
                            fontSize: 13,
                            fontFamily: 'JetBrainsMono',
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        const Gap(8),
                        Text(
                          f.reason,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppTheme.textMuted,
                          ),
                        ),
                      ],
                    ),
                  )),
              const Gap(16),
            ],

            // Root causes
            if (analysis.rootCauses.isNotEmpty) ...[
              const Text(
                'Root Causes',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.textSecondary,
                ),
              ),
              const Gap(8),
              ...analysis.rootCauses.map((cause) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('• ', style: TextStyle(color: AppTheme.errorColor)),
                        Expanded(
                          child: Text(
                            cause,
                            style: const TextStyle(color: AppTheme.textPrimary),
                          ),
                        ),
                      ],
                    ),
                  )),
              const Gap(16),
            ],

            // Suggested approach
            if (analysis.suggestedApproach.isNotEmpty) ...[
              const Text(
                'Suggested Approach',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.textSecondary,
                ),
              ),
              const Gap(8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppTheme.primaryColor.withOpacity(0.3)),
                ),
                child: Text(
                  analysis.suggestedApproach,
                  style: const TextStyle(color: AppTheme.textPrimary),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildRiskWarnings(List<RiskWarning> warnings) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.warning_amber, size: 20, color: AppTheme.warningColor),
                Gap(8),
                Text(
                  'Risk Warnings',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ],
            ),
            const Gap(16),
            ...warnings.map((w) => _RiskWarningItem(warning: w)),
          ],
        ),
      ),
    );
  }

  Widget _buildActionsSection(BuildContext context, WidgetRef ref, Problem problem) {
    final showTerminal = ref.watch(problemTerminalVisibleProvider(problem.id));
    final isTerminalRunning = ref.watch(terminalRunningProvider('problem-${problem.id}'));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Actions card
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Actions',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const Gap(16),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    if (problem.status == ProblemStatus.draft && !isTerminalRunning)
                      ElevatedButton.icon(
                        onPressed: () => _startAnalysis(context, ref, problem),
                        icon: const Icon(Icons.psychology),
                        label: const Text('Analyze with AI'),
                      ),
                    if (isTerminalRunning) ...[
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.successColor,
                        ),
                        onPressed: () {
                          ref.read(problemTerminalVisibleProvider(problem.id).notifier).state = !showTerminal;
                        },
                        icon: Icon(showTerminal ? Icons.visibility_off : Icons.visibility),
                        label: Text(showTerminal ? 'Hide Terminal' : 'Show Terminal'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => _stopAnalysis(ref, problem),
                        icon: const Icon(Icons.stop, color: AppTheme.errorColor),
                        label: const Text('Stop Analysis'),
                      ),
                    ],
                    if (problem.status == ProblemStatus.analyzing && !isTerminalRunning) ...[
                      const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                          Gap(8),
                          Text('Analyzing...', style: TextStyle(color: AppTheme.textSecondary)),
                        ],
                      ),
                      OutlinedButton.icon(
                        onPressed: () => _resetToDraft(context, ref, problem),
                        icon: const Icon(Icons.cancel_outlined),
                        label: const Text('Cancel'),
                      ),
                    ],
                    if (problem.status == ProblemStatus.issuesCreated ||
                        problem.status == ProblemStatus.draft)
                      OutlinedButton.icon(
                        onPressed: () {
                          ref.read(selectedProblemIdProvider.notifier).state = problem.id;
                          ref.read(currentViewProvider.notifier).state = AppView.issues;
                          Navigator.of(context).pop();
                        },
                        icon: const Icon(Icons.account_tree),
                        label: const Text('View Issues'),
                      ),
                    if (problem.status == ProblemStatus.inProgress)
                      OutlinedButton.icon(
                        onPressed: () {
                          ref.read(currentViewProvider.notifier).state = AppView.kanban;
                          Navigator.of(context).pop();
                        },
                        icon: const Icon(Icons.view_kanban),
                        label: const Text('View Kanban'),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),

        // Terminal panel (collapsible)
        if (showTerminal || isTerminalRunning) ...[
          const Gap(16),
          _buildTerminalPanel(context, ref, problem),
        ],
      ],
    );
  }

  Widget _buildTerminalPanel(BuildContext context, WidgetRef ref, Problem problem) {
    final sessionId = 'problem-${problem.id}';

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.terminal, size: 20, color: AppTheme.primaryColor),
                const Gap(8),
                const Text(
                  'Claude Analysis Terminal',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.close, size: 18),
                  onPressed: () {
                    ref.read(problemTerminalVisibleProvider(problem.id).notifier).state = false;
                  },
                  tooltip: 'Hide',
                ),
              ],
            ),
            const Gap(12),
            SizedBox(
              height: 400,
              child: TerminalWidget(
                sessionId: sessionId,
                showToolbar: true,
                showInputField: true,
                onStatusChanged: (status) {
                  if (status == TerminalStatus.completed) {
                    // Refresh problem and issues when analysis completes
                    ref.invalidate(problemProvider(problem.id));
                    ref.invalidate(issuesByProblemProvider(problem.id));
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _startAnalysis(BuildContext context, WidgetRef ref, Problem problem) async {
    // Update status to analyzing
    await ref.read(problemNotifierProvider.notifier).updateProblemStatus(
          problem.id,
          ProblemStatus.analyzing,
        );

    // Get config
    final storage = ref.read(jsonStorageProvider);
    final config = await storage.getConfig();

    if (config == null || config.repos.isEmpty) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('No repositories configured'),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
      return;
    }

    // Get working directory
    final workingDir = config.repos.values.first.path;
    final mcpConfigPath = ref.read(mcpConfigPathProvider);
    final problemJson = jsonEncode(problem.toJson());

    // Build analysis prompt
    final prompt = '''
You are analyzing a problem for the Kanban-FS system.
Read the problem details and analyze the codebase to:
1. Identify relevant files
2. Determine root causes
3. Suggest an approach
4. Create issues and tasks

Problem JSON:
$problemJson

Use the MCP tools (kanban_*) to:
1. Update the problem analysis
2. Create issues for each affected repository
3. Create tasks for each issue

Start by reading the relevant files and then create the issues and tasks.
''';

    // Create terminal config
    final terminalConfig = TerminalConfigFactory.forProblemAnalysis(
      problemId: problem.id,
      workingDirectory: workingDir,
      prompt: prompt,
      mcpConfigPath: mcpConfigPath,
    );

    // Start terminal session
    try {
      final manager = ref.read(terminalManagerProvider.notifier);
      await manager.startSession(terminalConfig);

      // Show terminal
      ref.read(problemTerminalVisibleProvider(problem.id).notifier).state = true;
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to start analysis: $e'),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
      // Reset status on failure
      await ref.read(problemNotifierProvider.notifier).updateProblemStatus(
            problem.id,
            ProblemStatus.draft,
          );
    }
  }

  Future<void> _stopAnalysis(WidgetRef ref, Problem problem) async {
    final manager = ref.read(terminalManagerProvider.notifier);
    await manager.stopSession('problem-${problem.id}');

    // Reset status
    await ref.read(problemNotifierProvider.notifier).updateProblemStatus(
          problem.id,
          ProblemStatus.draft,
        );

    // Refresh data
    ref.invalidate(problemProvider(problem.id));
    ref.invalidate(issuesByProblemProvider(problem.id));
  }

  void _showEditDialog(BuildContext context, Problem problem) {
    showDialog(
      context: context,
      builder: (context) => ProblemFormDialog(problem: problem),
    );
  }

  void _confirmDelete(BuildContext context, WidgetRef ref, Problem problem) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.bgSecondary,
        title: const Text('Delete Problem?'),
        content: Text('Are you sure you want to delete "${problem.title}"?\nThis action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.errorColor),
            onPressed: () async {
              Navigator.of(context).pop(); // Close dialog
              await ref.read(problemNotifierProvider.notifier).deleteProblem(problem.id);
              if (context.mounted) {
                Navigator.of(context).pop(); // Close detail screen
              }
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _resetToDraft(BuildContext context, WidgetRef ref, Problem problem) async {
    await ref.read(problemNotifierProvider.notifier).updateProblemStatus(
          problem.id,
          ProblemStatus.draft,
        );
    ref.invalidate(problemProvider(problem.id));
  }
}

class _IssueCard extends StatelessWidget {
  final Issue issue;

  const _IssueCard({required this.issue});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  issue.id,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textMuted,
                    fontFamily: 'JetBrainsMono',
                  ),
                ),
                const Spacer(),
                StatusBadge(status: issue.status.name, showIcon: false),
              ],
            ),
            const Gap(8),
            Text(
              issue.title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppTheme.textPrimary,
              ),
            ),
            const Gap(8),
            Row(
              children: [
                const Icon(Icons.folder, size: 14, color: AppTheme.textMuted),
                const Gap(4),
                Text(
                  issue.repo,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.textMuted,
                  ),
                ),
                const Gap(12),
                ComplexityBadge(complexity: issue.metadata.complexity.name),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _RiskWarningItem extends StatelessWidget {
  final RiskWarning warning;

  const _RiskWarningItem({required this.warning});

  @override
  Widget build(BuildContext context) {
    final color = AppTheme.getSeverityColor(warning.severity.name);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  warning.severity.name.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
              const Gap(8),
              Text(
                warning.type.name.replaceAll('_', ' ').toUpperCase(),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ],
          ),
          const Gap(8),
          Text(
            warning.reason,
            style: const TextStyle(
              fontSize: 13,
              color: AppTheme.textPrimary,
            ),
          ),
          const Gap(8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.lightbulb_outline, size: 16, color: AppTheme.textSecondary),
              const Gap(6),
              Expanded(
                child: Text(
                  warning.suggestion,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
