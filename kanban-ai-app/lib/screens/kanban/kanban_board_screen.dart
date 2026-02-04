import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../theme/app_theme.dart';
import '../../widgets/status_badge.dart';
import '../../widgets/terminal_widget.dart';

/// Kanban board screen with columns
class KanbanBoardScreen extends ConsumerWidget {
  const KanbanBoardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasksAsync = ref.watch(taskNotifierProvider);
    final configAsync = ref.watch(configProvider);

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
                  Icons.view_kanban,
                  color: AppTheme.primaryColor,
                  size: 28,
                ),
                const Gap(12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Kanban Board',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      Text(
                        'Manage and execute tasks',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () => ref.invalidate(taskNotifierProvider),
                  icon: const Icon(Icons.refresh, size: 18),
                  label: const Text('Refresh'),
                ),
              ],
            ),
          ),

          // Kanban columns
          Expanded(
            child: configAsync.when(
              data: (config) {
                final columns = config?.kanbanColumns ??
                    ['Backlog', 'Todo', 'In Progress', 'Review', 'Done'];

                return tasksAsync.when(
                  data: (tasks) => _KanbanBoard(
                    columns: columns,
                    tasks: tasks,
                  ),
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (error, _) => Center(
                    child: Text(
                      'Error: $error',
                      style: const TextStyle(color: AppTheme.errorColor),
                    ),
                  ),
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (_, __) => _KanbanBoard(
                columns: const ['Backlog', 'Todo', 'In Progress', 'Review', 'Done'],
                tasks: const [],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _KanbanBoard extends ConsumerWidget {
  final List<String> columns;
  final List<Task> tasks;

  const _KanbanBoard({
    required this.columns,
    required this.tasks,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (tasks.isEmpty) {
      return _buildEmptyState();
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.all(24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: columns.map((column) {
          final columnTasks = _getTasksForColumn(column);
          return _KanbanColumn(
            title: column,
            tasks: columnTasks,
            onTaskDrop: (task, newColumn) => _moveTask(ref, task, newColumn),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.view_kanban_outlined,
            size: 64,
            color: AppTheme.textMuted,
          ),
          Gap(16),
          Text(
            'No tasks yet',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
          Gap(8),
          Text(
            'Tasks will appear when issues are analyzed',
            style: TextStyle(color: AppTheme.textSecondary),
          ),
        ],
      ),
    );
  }

  List<Task> _getTasksForColumn(String column) {
    final columnLower = column.toLowerCase();

    return tasks.where((task) {
      switch (task.status) {
        case TaskStatus.pending:
          return columnLower == 'backlog' || columnLower == 'todo';
        case TaskStatus.running:
          return columnLower == 'in progress';
        case TaskStatus.waitingApproval:
          return columnLower == 'review';
        case TaskStatus.completed:
          return columnLower == 'done';
        case TaskStatus.failed:
        case TaskStatus.rolledBack:
          return columnLower == 'backlog';
      }
    }).toList();
  }

  void _moveTask(WidgetRef ref, Task task, String newColumn) async {
    TaskStatus newStatus;
    final columnLower = newColumn.toLowerCase();

    if (columnLower == 'backlog' || columnLower == 'todo') {
      newStatus = TaskStatus.pending;
    } else if (columnLower == 'in progress') {
      newStatus = TaskStatus.running;
    } else if (columnLower == 'review') {
      newStatus = TaskStatus.waitingApproval;
    } else if (columnLower == 'done') {
      newStatus = TaskStatus.completed;
    } else {
      return;
    }

    await ref.read(taskNotifierProvider.notifier).updateTaskStatus(task.id, newStatus);
  }
}

class _KanbanColumn extends StatelessWidget {
  final String title;
  final List<Task> tasks;
  final void Function(Task task, String newColumn) onTaskDrop;

  const _KanbanColumn({
    required this.title,
    required this.tasks,
    required this.onTaskDrop,
  });

  @override
  Widget build(BuildContext context) {
    final color = _getColumnColor();

    return DragTarget<Task>(
      onAcceptWithDetails: (details) {
        onTaskDrop(details.data, title);
      },
      builder: (context, candidateData, rejectedData) {
        final isHovering = candidateData.isNotEmpty;

        return Container(
          width: 320,
          margin: const EdgeInsets.only(right: 16),
          decoration: BoxDecoration(
            color: isHovering
                ? AppTheme.primaryColor.withOpacity(0.1)
                : AppTheme.bgSecondary,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isHovering ? AppTheme.primaryColor : AppTheme.bgTertiary,
              width: isHovering ? 2 : 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Column header
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: AppTheme.bgTertiary),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const Gap(10),
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppTheme.bgTertiary,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${tasks.length}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Tasks list
              Expanded(
                child: tasks.isEmpty
                    ? const Center(
                        child: Padding(
                          padding: EdgeInsets.all(20),
                          child: Text(
                            'No tasks',
                            style: TextStyle(
                              color: AppTheme.textMuted,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(12),
                        itemCount: tasks.length,
                        itemBuilder: (context, index) {
                          return _TaskCard(task: tasks[index]);
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  Color _getColumnColor() {
    final lower = title.toLowerCase();
    if (lower == 'backlog') return AppTheme.textMuted;
    if (lower == 'todo') return AppTheme.statusPending;
    if (lower == 'in progress') return AppTheme.statusInProgress;
    if (lower == 'review') return AppTheme.warningColor;
    if (lower == 'done') return AppTheme.statusCompleted;
    return AppTheme.textMuted;
  }
}

class _TaskCard extends ConsumerWidget {
  final Task task;

  const _TaskCard({required this.task});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Draggable<Task>(
      data: task,
      feedback: Material(
        elevation: 8,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: 300,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.bgSecondary,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppTheme.primaryColor, width: 2),
          ),
          child: Text(
            task.title,
            style: const TextStyle(
              color: AppTheme.textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
      childWhenDragging: Opacity(
        opacity: 0.5,
        child: _buildCard(context, ref),
      ),
      child: _buildCard(context, ref),
    );
  }

  Widget _buildCard(BuildContext context, WidgetRef ref) {
    final hasWarning = task.structuralWarning != null;
    final hasTdd = task.tdd?.enabled ?? false;

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: () => _showTaskDetail(context, ref),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Text(
                    task.id,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textMuted,
                      fontFamily: 'JetBrainsMono',
                    ),
                  ),
                  const Spacer(),
                  if (hasWarning)
                    Tooltip(
                      message: 'Structural Change Warning',
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: AppTheme.warningColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Icon(
                          Icons.warning_amber,
                          size: 14,
                          color: AppTheme.warningColor,
                        ),
                      ),
                    ),
                  if (hasTdd) ...[
                    const Gap(4),
                    Tooltip(
                      message: 'TDD Enabled',
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: AppTheme.successColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Icon(
                          Icons.bug_report,
                          size: 14,
                          color: AppTheme.successColor,
                        ),
                      ),
                    ),
                  ],
                ],
              ),

              const Gap(8),

              // Title
              Text(
                task.title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.textPrimary,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),

              const Gap(10),

              // Footer
              Row(
                children: [
                  // Repo
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppTheme.accentColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      task.repo,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: AppTheme.accentColor,
                      ),
                    ),
                  ),
                  const Spacer(),

                  // Test results if available
                  if (task.tdd?.testResults?.fullSuite != null) ...[
                    const Icon(Icons.check_circle, size: 12, color: AppTheme.successColor),
                    const Gap(4),
                    Text(
                      '${task.tdd!.testResults!.fullSuite!.passed}/${task.tdd!.testResults!.fullSuite!.total}',
                      style: const TextStyle(
                        fontSize: 10,
                        color: AppTheme.successColor,
                      ),
                    ),
                  ] else if (task.result != null) ...[
                    Icon(
                      task.result!.success ? Icons.check_circle : Icons.error,
                      size: 12,
                      color: task.result!.success ? AppTheme.successColor : AppTheme.errorColor,
                    ),
                  ],
                ],
              ),

              // Execution time if available
              if (task.execution?.durationSeconds != null) ...[
                const Gap(8),
                Row(
                  children: [
                    const Icon(Icons.timer_outlined, size: 12, color: AppTheme.textMuted),
                    const Gap(4),
                    Text(
                      _formatDuration(task.execution!.durationSeconds!),
                      style: const TextStyle(
                        fontSize: 10,
                        color: AppTheme.textMuted,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String _formatDuration(int seconds) {
    if (seconds < 60) return '${seconds}s';
    if (seconds < 3600) return '${seconds ~/ 60}m ${seconds % 60}s';
    return '${seconds ~/ 3600}h ${(seconds % 3600) ~/ 60}m';
  }

  void _showTaskDetail(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => _TaskDetailDialog(task: task),
    );
  }
}

/// Provider for terminal visibility in task detail dialog
final _taskTerminalVisibleProvider = StateProvider.family<bool, String>((ref, taskId) => false);

class _TaskDetailDialog extends ConsumerStatefulWidget {
  final Task task;

  const _TaskDetailDialog({required this.task});

  @override
  ConsumerState<_TaskDetailDialog> createState() => _TaskDetailDialogState();
}

class _TaskDetailDialogState extends ConsumerState<_TaskDetailDialog> {
  Task get task => widget.task;

  @override
  Widget build(BuildContext context) {
    final isTerminalVisible = ref.watch(_taskTerminalVisibleProvider(task.id));
    final isRunning = ref.watch(terminalRunningProvider('task-${task.id}'));

    return Dialog(
      backgroundColor: AppTheme.bgSecondary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        width: isTerminalVisible ? 900 : 600,
        constraints: BoxConstraints(maxHeight: isTerminalVisible ? 900 : 700),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: AppTheme.bgTertiary),
                ),
              ),
              child: Row(
                children: [
                  Text(
                    task.id,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textSecondary,
                      fontFamily: 'JetBrainsMono',
                    ),
                  ),
                  const Gap(12),
                  StatusBadge(status: task.status.name),
                  if (isRunning) ...[
                    const Gap(8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: 12,
                            height: 12,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.green,
                            ),
                          ),
                          Gap(6),
                          Text(
                            'EXECUTING',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close),
                    color: AppTheme.textSecondary,
                  ),
                ],
              ),
            ),

            // Content
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      task.title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                      ),
                    ),

                    const Gap(16),

                    // Repo
                    Row(
                      children: [
                        const Icon(Icons.folder, size: 16, color: AppTheme.textMuted),
                        const Gap(8),
                        Text(
                          task.repo,
                          style: const TextStyle(color: AppTheme.textSecondary),
                        ),
                        const Gap(16),
                        const Icon(Icons.code, size: 16, color: AppTheme.textMuted),
                        const Gap(8),
                        Text(
                          '${task.contextFiles.length} context files',
                          style: const TextStyle(color: AppTheme.textSecondary),
                        ),
                      ],
                    ),

                    const Gap(24),

                    // Prompt
                    const Text(
                      'Instructions',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                    const Gap(8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppTheme.bgPrimary,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        task.prompt,
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppTheme.textPrimary,
                          fontFamily: 'JetBrainsMono',
                          height: 1.5,
                        ),
                      ),
                    ),

                    // Acceptance criteria
                    if (task.acceptanceCriteria != null &&
                        task.acceptanceCriteria!.isNotEmpty) ...[
                      const Gap(24),
                      const Text(
                        'Acceptance Criteria',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                      const Gap(8),
                      ...task.acceptanceCriteria!.map((c) => Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('• ', style: TextStyle(color: AppTheme.successColor)),
                                Expanded(
                                  child: Text(
                                    c,
                                    style: const TextStyle(color: AppTheme.textPrimary),
                                  ),
                                ),
                              ],
                            ),
                          )),
                    ],

                    // TDD info
                    if (task.tdd?.enabled ?? false) ...[
                      const Gap(24),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppTheme.successColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppTheme.successColor.withOpacity(0.3)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Row(
                              children: [
                                Icon(Icons.bug_report, size: 18, color: AppTheme.successColor),
                                Gap(8),
                                Text(
                                  'Test-Driven Development',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: AppTheme.successColor,
                                  ),
                                ),
                              ],
                            ),
                            if (task.tdd!.testResults != null) ...[
                              const Gap(12),
                              if (task.tdd!.testResults!.fullSuite != null)
                                Text(
                                  'Full Suite: ${task.tdd!.testResults!.fullSuite!.passed}/${task.tdd!.testResults!.fullSuite!.total} passed',
                                  style: const TextStyle(color: AppTheme.textPrimary),
                                ),
                              if (task.tdd!.fixAttempts > 0)
                                Text(
                                  'Fix attempts: ${task.tdd!.fixAttempts}',
                                  style: const TextStyle(color: AppTheme.textSecondary),
                                ),
                            ],
                          ],
                        ),
                      ),
                    ],

                    // Structural warning
                    if (task.structuralWarning != null) ...[
                      const Gap(24),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppTheme.warningColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppTheme.warningColor.withOpacity(0.3)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.warning_amber, size: 18, color: AppTheme.warningColor),
                                const Gap(8),
                                Text(
                                  task.structuralWarning!.type.toUpperCase().replaceAll('_', ' '),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: AppTheme.warningColor,
                                  ),
                                ),
                              ],
                            ),
                            const Gap(8),
                            Text(
                              task.structuralWarning!.description,
                              style: const TextStyle(color: AppTheme.textPrimary),
                            ),
                            const Gap(8),
                            Row(
                              children: [
                                const Icon(Icons.lightbulb_outline, size: 14, color: AppTheme.textSecondary),
                                const Gap(6),
                                Expanded(
                                  child: Text(
                                    task.structuralWarning!.suggestedApproach,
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
                      ),
                    ],

                    // Result
                    if (task.result != null) ...[
                      const Gap(24),
                      const Text(
                        'Execution Result',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                      const Gap(8),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: task.result!.success
                              ? AppTheme.successColor.withOpacity(0.1)
                              : AppTheme.errorColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  task.result!.success ? Icons.check_circle : Icons.error,
                                  color: task.result!.success
                                      ? AppTheme.successColor
                                      : AppTheme.errorColor,
                                ),
                                const Gap(8),
                                Text(
                                  task.result!.success ? 'Success' : 'Failed',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: task.result!.success
                                        ? AppTheme.successColor
                                        : AppTheme.errorColor,
                                  ),
                                ),
                              ],
                            ),
                            if (task.result!.filesModified.isNotEmpty) ...[
                              const Gap(8),
                              Text(
                                '${task.result!.filesModified.length} files modified',
                                style: const TextStyle(color: AppTheme.textSecondary),
                              ),
                            ],
                            if (task.result!.error != null) ...[
                              const Gap(8),
                              Text(
                                task.result!.error!,
                                style: const TextStyle(
                                  color: AppTheme.errorColor,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),

            // Terminal Panel (when executing)
            if (isTerminalVisible) ...[
              const Divider(color: AppTheme.bgTertiary),
              Container(
                height: 350,
                padding: const EdgeInsets.all(16),
                child: TerminalWidget(
                  sessionId: 'task-${task.id}',
                  config: _buildTerminalConfig(),
                  autoStart: true,
                  showToolbar: true,
                  showInputField: true,
                  onStatusChanged: (status) {
                    if (status == TerminalStatus.completed ||
                        status == TerminalStatus.failed ||
                        status == TerminalStatus.killed) {
                      // Refresh tasks when terminal completes
                      ref.invalidate(taskNotifierProvider);
                    }
                  },
                  onCompleted: (exitCode) async {
                    // Update task status based on exit code
                    final newStatus = exitCode == 0
                        ? TaskStatus.waitingApproval
                        : TaskStatus.failed;
                    await ref.read(taskNotifierProvider.notifier).updateTaskStatus(
                          task.id,
                          newStatus,
                        );
                  },
                ),
              ),
            ],

            // Actions
            Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(color: AppTheme.bgTertiary),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // Toggle terminal visibility
                  if (isTerminalVisible)
                    OutlinedButton.icon(
                      onPressed: () {
                        ref.read(_taskTerminalVisibleProvider(task.id).notifier).state = false;
                      },
                      icon: const Icon(Icons.terminal, size: 18),
                      label: const Text('Hide Terminal'),
                    )
                  else if (isRunning)
                    OutlinedButton.icon(
                      onPressed: () {
                        ref.read(_taskTerminalVisibleProvider(task.id).notifier).state = true;
                      },
                      icon: const Icon(Icons.terminal, size: 18),
                      label: const Text('Show Terminal'),
                    ),
                  const Gap(12),

                  // Stop button when running
                  if (isRunning) ...[
                    OutlinedButton.icon(
                      onPressed: () => _stopExecution(),
                      icon: const Icon(Icons.stop, color: AppTheme.warningColor, size: 18),
                      label: const Text('Stop', style: TextStyle(color: AppTheme.warningColor)),
                    ),
                    const Gap(12),
                  ],

                  // Execute button when not running
                  if (!isRunning && (task.status == TaskStatus.pending ||
                      task.status == TaskStatus.failed))
                    ElevatedButton.icon(
                      onPressed: () => _executeTask(),
                      icon: const Icon(Icons.play_arrow),
                      label: const Text('Execute'),
                    ),

                  // Approval buttons
                  if (task.status == TaskStatus.waitingApproval) ...[
                    OutlinedButton.icon(
                      onPressed: () => _rejectTask(context),
                      icon: const Icon(Icons.close, color: AppTheme.errorColor),
                      label: const Text('Reject', style: TextStyle(color: AppTheme.errorColor)),
                    ),
                    const Gap(12),
                    ElevatedButton.icon(
                      onPressed: () => _approveTask(context),
                      icon: const Icon(Icons.check),
                      label: const Text('Approve'),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  TerminalConfig _buildTerminalConfig() {
    final mcpPath = ref.read(mcpConfigPathProvider);

    // Build prompt for Claude
    final prompt = '''Execute task ${task.id}: ${task.title}

Repository: ${task.repo}
Working Directory: ${task.workingDirectory}

Instructions:
${task.prompt}

${task.acceptanceCriteria != null && task.acceptanceCriteria!.isNotEmpty ? '''
Acceptance Criteria:
${task.acceptanceCriteria!.map((c) => '- $c').join('\n')}
''' : ''}

Context Files:
${task.contextFiles.map((f) => '- $f').join('\n')}

When complete, update the task status using the kanban_update_task_status MCP tool.''';

    return TerminalConfigFactory.forTaskExecution(
      taskId: task.id,
      workingDirectory: task.workingDirectory,
      prompt: prompt,
      mcpConfigPath: mcpPath,
      yoloMode: false, // Safe mode by default
      useDocker: false,
    );
  }

  Future<void> _executeTask() async {
    // Update status to running
    await ref.read(taskNotifierProvider.notifier).updateTaskStatus(
          task.id,
          TaskStatus.running,
        );

    // Show terminal
    ref.read(_taskTerminalVisibleProvider(task.id).notifier).state = true;
  }

  Future<void> _stopExecution() async {
    final manager = ref.read(terminalManagerProvider.notifier);
    await manager.stopSession('task-${task.id}');

    // Update task status back to pending
    await ref.read(taskNotifierProvider.notifier).updateTaskStatus(
          task.id,
          TaskStatus.pending,
        );

    ref.read(_taskTerminalVisibleProvider(task.id).notifier).state = false;
  }

  Future<void> _approveTask(BuildContext context) async {
    await ref.read(taskNotifierProvider.notifier).updateTaskStatus(
          task.id,
          TaskStatus.completed,
        );
    if (context.mounted) Navigator.of(context).pop();
  }

  Future<void> _rejectTask(BuildContext context) async {
    await ref.read(taskNotifierProvider.notifier).updateTaskStatus(
          task.id,
          TaskStatus.failed,
        );
    if (context.mounted) Navigator.of(context).pop();
  }
}
