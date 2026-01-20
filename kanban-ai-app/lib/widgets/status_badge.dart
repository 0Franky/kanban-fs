import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Badge widget for displaying status
class StatusBadge extends StatelessWidget {
  final String status;
  final bool showIcon;

  const StatusBadge({
    super.key,
    required this.status,
    this.showIcon = true,
  });

  @override
  Widget build(BuildContext context) {
    final color = AppTheme.getStatusColor(status);
    final displayText = _formatStatus(status);
    final icon = _getStatusIcon(status);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showIcon) ...[
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 4),
          ],
          Text(
            displayText,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  String _formatStatus(String status) {
    // Convert snake_case to Title Case
    return status
        .replaceAll('_', ' ')
        .split(' ')
        .map((word) => word.isNotEmpty
            ? '${word[0].toUpperCase()}${word.substring(1)}'
            : '')
        .join(' ');
  }

  IconData _getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
      case 'draft':
        return Icons.schedule;
      case 'in_progress':
      case 'inprogress':
      case 'running':
      case 'analyzing':
        return Icons.play_circle_outline;
      case 'completed':
      case 'resolved':
      case 'done':
        return Icons.check_circle_outline;
      case 'failed':
      case 'rolled_back':
        return Icons.error_outline;
      case 'blocked':
      case 'waiting_approval':
        return Icons.pause_circle_outline;
      case 'ready':
        return Icons.rocket_launch_outlined;
      case 'issues_created':
        return Icons.account_tree_outlined;
      default:
        return Icons.help_outline;
    }
  }
}
