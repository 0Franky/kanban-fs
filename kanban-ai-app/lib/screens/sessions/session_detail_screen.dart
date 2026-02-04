import 'dart:async';
import 'dart:io';
// import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import '../../models/models.dart';
import '../../services/session_export_service.dart';
import '../../theme/app_theme.dart';

/// Session detail view showing timeline, transcript, and file changes
class SessionDetailScreen extends ConsumerStatefulWidget {
  final Session session;

  const SessionDetailScreen({
    super.key,
    required this.session,
  });

  @override
  ConsumerState<SessionDetailScreen> createState() => _SessionDetailScreenState();
}

class _SessionDetailScreenState extends ConsumerState<SessionDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedEventIndex = -1;

  // Replay state
  bool _isReplaying = false;
  int _replayIndex = -1;
  Timer? _replayTimer;
  double _replaySpeed = 1.0;

  final SessionExportService _exportService = SessionExportService();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _replayTimer?.cancel();
    _tabController.dispose();
    super.dispose();
  }

  void _startReplay() {
    if (widget.session.events.isEmpty) return;

    setState(() {
      _isReplaying = true;
      _replayIndex = 0;
      _selectedEventIndex = 0;
      _tabController.index = 0; // Switch to timeline tab
    });

    _scheduleNextReplayStep();
  }

  void _pauseReplay() {
    _replayTimer?.cancel();
    setState(() {
      _isReplaying = false;
    });
  }

  void _resumeReplay() {
    if (_replayIndex < widget.session.events.length - 1) {
      setState(() {
        _isReplaying = true;
      });
      _scheduleNextReplayStep();
    }
  }

  void _stopReplay() {
    _replayTimer?.cancel();
    setState(() {
      _isReplaying = false;
      _replayIndex = -1;
      _selectedEventIndex = -1;
    });
  }

  void _replayStepForward() {
    if (_replayIndex < widget.session.events.length - 1) {
      setState(() {
        _replayIndex++;
        _selectedEventIndex = _replayIndex;
      });
    }
  }

  void _replayStepBackward() {
    if (_replayIndex > 0) {
      setState(() {
        _replayIndex--;
        _selectedEventIndex = _replayIndex;
      });
    }
  }

  void _scheduleNextReplayStep() {
    if (!_isReplaying || _replayIndex >= widget.session.events.length - 1) {
      setState(() {
        _isReplaying = false;
      });
      return;
    }

    // Calculate time to next event
    final currentOffset = widget.session.events[_replayIndex].offsetSeconds;
    final nextOffset = widget.session.events[_replayIndex + 1].offsetSeconds;
    final diffSeconds = (nextOffset - currentOffset) / _replaySpeed;

    // Cap at 5 seconds max between steps for better UX
    final delayMs = (diffSeconds.clamp(0.5, 5.0) * 1000).toInt();

    _replayTimer = Timer(Duration(milliseconds: delayMs), () {
      if (_isReplaying && mounted) {
        setState(() {
          _replayIndex++;
          _selectedEventIndex = _replayIndex;
        });
        _scheduleNextReplayStep();
      }
    });
  }

  Future<void> _exportToMarkdown() async {
    // try {
      // Let user pick directory
    //   final result = await FilePicker.platform.getDirectoryPath(
    //     dialogTitle: 'Select export location',
    //   );

    //   if (result == null) return;

    //   // Save the markdown
    //   final filepath = await _exportService.saveMarkdownToFile(
    //     widget.session,
    //     result,
    //   );

    //   if (mounted) {
    //     ScaffoldMessenger.of(context).showSnackBar(
    //       SnackBar(
    //         content: Text('Exported to: $filepath'),
    //         backgroundColor: AppTheme.successColor,
    //         action: SnackBarAction(
    //           label: 'Open Folder',
    //           textColor: Colors.white,
    //           onPressed: () async {
    //             // Open folder in file explorer
    //             if (Platform.isWindows) {
    //               await Process.run('explorer', [result]);
    //             } else if (Platform.isMacOS) {
    //               await Process.run('open', [result]);
    //             } else if (Platform.isLinux) {
    //               await Process.run('xdg-open', [result]);
    //             }
    //           },
    //         ),
    //       ),
    //     );
    //   }
    // } catch (e) {
    //   if (mounted) {
    //     ScaffoldMessenger.of(context).showSnackBar(
    //       SnackBar(
    //         content: Text('Export failed: $e'),
    //         backgroundColor: AppTheme.errorColor,
    //       ),
    //     );
    //   }
    // }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgPrimary,
      body: Column(
        children: [
          // Header
          _buildHeader(),
          const Divider(height: 1),

          // Stats bar
          _buildStatsBar(),
          const Divider(height: 1),

          // Tab bar
          Container(
            color: AppTheme.bgSecondary,
            child: TabBar(
              controller: _tabController,
              indicatorColor: AppTheme.primaryColor,
              labelColor: AppTheme.textPrimary,
              unselectedLabelColor: AppTheme.textMuted,
              tabs: const [
                Tab(icon: Icon(Icons.timeline, size: 18), text: 'Timeline'),
                Tab(icon: Icon(Icons.chat, size: 18), text: 'Transcript'),
                Tab(icon: Icon(Icons.code, size: 18), text: 'Changes'),
              ],
            ),
          ),

          // Tab content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildTimelineView(),
                _buildTranscriptView(),
                _buildChangesView(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    final status = widget.session.status;
    final statusColor = _getStatusColor(status);

    return Container(
      padding: const EdgeInsets.all(20),
      color: AppTheme.bgSecondary,
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.arrow_back),
            style: IconButton.styleFrom(
              foregroundColor: AppTheme.textSecondary,
            ),
          ),
          const Gap(12),
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.play_circle_outline,
              color: statusColor,
              size: 28,
            ),
          ),
          const Gap(16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      widget.session.id,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 12,
                        color: AppTheme.textMuted,
                      ),
                    ),
                    const Gap(12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: statusColor.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        status.name.toUpperCase(),
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: statusColor,
                        ),
                      ),
                    ),
                  ],
                ),
                const Gap(4),
                Text(
                  widget.session.title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const Gap(16),
          // Replay controls
          if (widget.session.events.isNotEmpty) ...[
            if (_replayIndex >= 0) ...[
              // Replay control bar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppTheme.primaryColor.withValues(alpha: 0.3)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: _stopReplay,
                      icon: const Icon(Icons.stop, size: 18),
                      tooltip: 'Stop',
                      style: IconButton.styleFrom(foregroundColor: AppTheme.primaryColor),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                    ),
                    IconButton(
                      onPressed: _replayStepBackward,
                      icon: const Icon(Icons.skip_previous, size: 18),
                      tooltip: 'Previous step',
                      style: IconButton.styleFrom(foregroundColor: AppTheme.primaryColor),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                    ),
                    IconButton(
                      onPressed: _isReplaying ? _pauseReplay : _resumeReplay,
                      icon: Icon(_isReplaying ? Icons.pause : Icons.play_arrow, size: 18),
                      tooltip: _isReplaying ? 'Pause' : 'Resume',
                      style: IconButton.styleFrom(foregroundColor: AppTheme.primaryColor),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                    ),
                    IconButton(
                      onPressed: _replayStepForward,
                      icon: const Icon(Icons.skip_next, size: 18),
                      tooltip: 'Next step',
                      style: IconButton.styleFrom(foregroundColor: AppTheme.primaryColor),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                    ),
                    const Gap(8),
                    // Speed selector
                    DropdownButton<double>(
                      value: _replaySpeed,
                      underline: const SizedBox(),
                      isDense: true,
                      items: const [
                        DropdownMenuItem(value: 0.5, child: Text('0.5x')),
                        DropdownMenuItem(value: 1.0, child: Text('1x')),
                        DropdownMenuItem(value: 2.0, child: Text('2x')),
                        DropdownMenuItem(value: 4.0, child: Text('4x')),
                      ],
                      onChanged: (value) {
                        setState(() {
                          _replaySpeed = value!;
                        });
                      },
                    ),
                    const Gap(8),
                    Text(
                      '${_replayIndex + 1}/${widget.session.events.length}',
                      style: const TextStyle(
                        fontSize: 12,
                        fontFamily: 'monospace',
                        color: AppTheme.primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
              const Gap(12),
            ] else ...[
              OutlinedButton.icon(
                onPressed: _startReplay,
                icon: const Icon(Icons.replay, size: 18),
                label: const Text('Replay'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppTheme.primaryColor,
                  side: const BorderSide(color: AppTheme.primaryColor),
                ),
              ),
              const Gap(8),
            ],
          ],
          // Export button
          OutlinedButton.icon(
            onPressed: _exportToMarkdown,
            icon: const Icon(Icons.download, size: 18),
            label: const Text('Export'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppTheme.textSecondary,
              side: const BorderSide(color: AppTheme.bgTertiary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsBar() {
    final duration = widget.session.durationSeconds ?? 0;
    final events = widget.session.events.length;
    final files = widget.session.fileChanges.length;
    final testResults = widget.session.testResults;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      color: AppTheme.bgPrimary,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _buildStatItem(Icons.timer_outlined, _formatDuration(duration), 'Duration'),
            const Gap(24),
            _buildStatItem(Icons.event, '$events', 'Events'),
            const Gap(24),
            _buildStatItem(Icons.insert_drive_file_outlined, '$files', 'Files Changed'),
            if (testResults != null) ...[
              const Gap(24),
              _buildStatItem(
                testResults.failed > 0 ? Icons.error_outline : Icons.check_circle_outline,
                '${testResults.passed}/${testResults.total}',
                'Tests Passed',
                color: testResults.failed > 0 ? AppTheme.errorColor : AppTheme.successColor,
              ),
            ],
            const Gap(24),
            _buildStatItem(Icons.smart_toy_outlined, widget.session.agent, 'Agent'),
            const Gap(32),
            Text(
              'Task: ${widget.session.taskId}',
              style: const TextStyle(
                fontFamily: 'monospace',
                fontSize: 12,
                color: AppTheme.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(IconData icon, String value, String label, {Color? color}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: color ?? AppTheme.textMuted),
        const Gap(8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: color ?? AppTheme.textPrimary,
              ),
            ),
            Text(
              label,
              style: const TextStyle(
                fontSize: 10,
                color: AppTheme.textMuted,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTimelineView() {
    if (widget.session.events.isEmpty) {
      return _buildEmptyState(
        Icons.timeline,
        'No events recorded',
        'Events will appear here as the session progresses',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: widget.session.events.length,
      itemBuilder: (context, index) {
        final event = widget.session.events[index];
        final isSelected = index == _selectedEventIndex;
        final isLast = index == widget.session.events.length - 1;

        return _buildTimelineItem(event, isSelected, isLast, index);
      },
    );
  }

  Widget _buildTimelineItem(SessionEvent event, bool isSelected, bool isLast, int index) {
    final eventColor = _getEventColor(event.type);
    final eventIcon = _getEventIcon(event.type);

    return InkWell(
      onTap: () {
        setState(() {
          _selectedEventIndex = isSelected ? -1 : index;
        });
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline line and dot
          SizedBox(
            width: 60,
            child: Column(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? eventColor
                        : eventColor.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: eventColor,
                      width: 2,
                    ),
                  ),
                  child: Icon(
                    eventIcon,
                    size: 16,
                    color: isSelected ? Colors.white : eventColor,
                  ),
                ),
                if (!isLast)
                  Container(
                    width: 2,
                    height: isSelected ? 120 : 48,
                    color: AppTheme.bgTertiary,
                  ),
              ],
            ),
          ),

          // Event content
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isSelected
                    ? eventColor.withValues(alpha: 0.1)
                    : AppTheme.bgSecondary,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected ? eventColor : AppTheme.bgTertiary,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        _formatEventType(event.type),
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: eventColor,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        _formatTimeOffset(event.offsetSeconds),
                        style: const TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 12,
                          color: AppTheme.textMuted,
                        ),
                      ),
                    ],
                  ),
                  const Gap(8),
                  Text(
                    event.description,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                  if (event.file != null) ...[
                    const Gap(8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppTheme.bgTertiary,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.insert_drive_file, size: 14, color: AppTheme.textMuted),
                          const Gap(4),
                          Flexible(
                            child: Text(
                              event.file!,
                              style: const TextStyle(
                                fontFamily: 'monospace',
                                fontSize: 11,
                                color: AppTheme.textSecondary,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  if (isSelected && event.diff != null) ...[
                    const Gap(12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppTheme.bgPrimary,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        event.diff!,
                        style: const TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 11,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTranscriptView() {
    if (widget.session.transcript.isEmpty) {
      return _buildEmptyState(
        Icons.chat_bubble_outline,
        'No transcript available',
        'Agent conversation will appear here',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: widget.session.transcript.length,
      itemBuilder: (context, index) {
        final message = widget.session.transcript[index];
        return _buildTranscriptMessage(message);
      },
    );
  }

  Widget _buildTranscriptMessage(TranscriptMessage message) {
    final isAssistant = message.role == 'assistant';
    final isSystem = message.role == 'system';

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: isSystem
                  ? AppTheme.warningColor.withValues(alpha: 0.2)
                  : isAssistant
                      ? AppTheme.primaryColor.withValues(alpha: 0.2)
                      : AppTheme.secondaryColor.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              isSystem
                  ? Icons.settings
                  : isAssistant
                      ? Icons.smart_toy
                      : Icons.person,
              size: 20,
              color: isSystem
                  ? AppTheme.warningColor
                  : isAssistant
                      ? AppTheme.primaryColor
                      : AppTheme.secondaryColor,
            ),
          ),
          const Gap(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      message.role.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textMuted,
                      ),
                    ),
                    const Gap(8),
                    Text(
                      message.timestamp,
                      style: const TextStyle(
                        fontSize: 10,
                        color: AppTheme.textMuted,
                      ),
                    ),
                  ],
                ),
                const Gap(4),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.bgSecondary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: SelectableText(
                    message.content,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppTheme.textPrimary,
                      height: 1.5,
                    ),
                  ),
                ),
                if (message.toolCalls.isNotEmpty) ...[
                  const Gap(8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: message.toolCalls.map((tool) {
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.build, size: 12, color: AppTheme.primaryColor),
                            const Gap(4),
                            Text(
                              tool,
                              style: const TextStyle(
                                fontFamily: 'monospace',
                                fontSize: 10,
                                color: AppTheme.primaryColor,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChangesView() {
    if (widget.session.fileChanges.isEmpty) {
      return _buildEmptyState(
        Icons.code,
        'No file changes',
        'Modified files will appear here',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: widget.session.fileChanges.length,
      itemBuilder: (context, index) {
        final change = widget.session.fileChanges[index];
        return _buildFileChangeCard(change);
      },
    );
  }

  Widget _buildFileChangeCard(SessionFileChange change) {
    final actionColor = _getActionColor(change.action);
    final actionIcon = _getActionIcon(change.action);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: AppTheme.bgSecondary,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.bgTertiary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: AppTheme.bgTertiary),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: actionColor.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(actionIcon, size: 18, color: actionColor),
                ),
                const Gap(12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        change.path.split('/').last,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      Text(
                        change.path,
                        style: const TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 11,
                          color: AppTheme.textMuted,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const Gap(12),
                // Line stats
                if (change.linesAdded > 0 || change.linesRemoved > 0)
                  Row(
                    children: [
                      Text(
                        '+${change.linesAdded}',
                        style: const TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 12,
                          color: AppTheme.successColor,
                        ),
                      ),
                      const Gap(8),
                      Text(
                        '-${change.linesRemoved}',
                        style: const TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 12,
                          color: AppTheme.errorColor,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),

          // Diff preview
          if (change.diff != null)
            Container(
              padding: const EdgeInsets.all(16),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.bgPrimary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: SelectableText(
                  change.diff!.length > 500
                      ? '${change.diff!.substring(0, 500)}...'
                      : change.diff!,
                  style: const TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 11,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(IconData icon, String title, String subtitle) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 48, color: AppTheme.textMuted),
          const Gap(16),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.textSecondary,
            ),
          ),
          const Gap(8),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 13,
              color: AppTheme.textMuted,
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(SessionStatus status) {
    switch (status) {
      case SessionStatus.recording:
        return AppTheme.warningColor;
      case SessionStatus.completed:
        return AppTheme.successColor;
      case SessionStatus.failed:
        return AppTheme.errorColor;
      case SessionStatus.cancelled:
        return AppTheme.textMuted;
    }
  }

  Color _getEventColor(SessionEventType type) {
    switch (type) {
      case SessionEventType.contextGathered:
        return AppTheme.primaryColor;
      case SessionEventType.analysisStarted:
      case SessionEventType.analysisComplete:
        return AppTheme.secondaryColor;
      case SessionEventType.solutionProposed:
        return AppTheme.accentColor;
      case SessionEventType.codeGenerated:
      case SessionEventType.fileModified:
      case SessionEventType.fileCreated:
        return AppTheme.successColor;
      case SessionEventType.fileDeleted:
        return AppTheme.errorColor;
      case SessionEventType.testsStarted:
      case SessionEventType.testsCompleted:
        return AppTheme.warningColor;
      case SessionEventType.fixApplied:
        return AppTheme.successColor;
      case SessionEventType.errorOccurred:
        return AppTheme.errorColor;
      case SessionEventType.checkpointReached:
        return AppTheme.warningColor;
      case SessionEventType.userInput:
        return AppTheme.textSecondary;
      case SessionEventType.agentMessage:
        return AppTheme.primaryColor;
    }
  }

  IconData _getEventIcon(SessionEventType type) {
    switch (type) {
      case SessionEventType.contextGathered:
        return Icons.source;
      case SessionEventType.analysisStarted:
        return Icons.search;
      case SessionEventType.analysisComplete:
        return Icons.check_circle;
      case SessionEventType.solutionProposed:
        return Icons.lightbulb;
      case SessionEventType.codeGenerated:
        return Icons.code;
      case SessionEventType.fileModified:
        return Icons.edit;
      case SessionEventType.fileCreated:
        return Icons.add_circle;
      case SessionEventType.fileDeleted:
        return Icons.delete;
      case SessionEventType.testsStarted:
        return Icons.play_arrow;
      case SessionEventType.testsCompleted:
        return Icons.done_all;
      case SessionEventType.fixApplied:
        return Icons.build;
      case SessionEventType.errorOccurred:
        return Icons.error;
      case SessionEventType.checkpointReached:
        return Icons.flag;
      case SessionEventType.userInput:
        return Icons.person;
      case SessionEventType.agentMessage:
        return Icons.smart_toy;
    }
  }

  String _formatEventType(SessionEventType type) {
    return type.name
        .replaceAllMapped(
          RegExp(r'([A-Z])'),
          (match) => ' ${match.group(1)}',
        )
        .trim()
        .split(' ')
        .map((word) => word[0].toUpperCase() + word.substring(1).toLowerCase())
        .join(' ');
  }

  Color _getActionColor(String action) {
    switch (action.toLowerCase()) {
      case 'created':
        return AppTheme.successColor;
      case 'modified':
        return AppTheme.primaryColor;
      case 'deleted':
        return AppTheme.errorColor;
      default:
        return AppTheme.textMuted;
    }
  }

  IconData _getActionIcon(String action) {
    switch (action.toLowerCase()) {
      case 'created':
        return Icons.add_circle;
      case 'modified':
        return Icons.edit;
      case 'deleted':
        return Icons.delete;
      default:
        return Icons.insert_drive_file;
    }
  }

  String _formatDuration(int seconds) {
    if (seconds < 60) return '${seconds}s';
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    if (minutes < 60) return '${minutes}m ${remainingSeconds}s';
    final hours = minutes ~/ 60;
    final remainingMinutes = minutes % 60;
    return '${hours}h ${remainingMinutes}m';
  }

  String _formatTimeOffset(int seconds) {
    final minutes = seconds ~/ 60;
    final secs = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }
}
