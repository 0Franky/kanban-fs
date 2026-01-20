import 'dart:io';
import 'package:path/path.dart' as p;
import '../models/models.dart';

/// Service for exporting sessions to various formats
class SessionExportService {
  /// Export a session to Markdown format
  String exportToMarkdown(Session session) {
    final buffer = StringBuffer();

    // Header
    buffer.writeln('# Session: ${session.title}');
    buffer.writeln();
    buffer.writeln('**Session ID:** `${session.id}`');
    buffer.writeln('**Task ID:** `${session.taskId}`');
    if (session.problemId != null) {
      buffer.writeln('**Problem ID:** `${session.problemId}`');
    }
    if (session.issueId != null) {
      buffer.writeln('**Issue ID:** `${session.issueId}`');
    }
    buffer.writeln();

    // Status and timing
    buffer.writeln('## Overview');
    buffer.writeln();
    buffer.writeln('| Property | Value |');
    buffer.writeln('|----------|-------|');
    buffer.writeln('| Status | ${_formatStatus(session.status)} |');
    buffer.writeln('| Agent | ${session.agent} |');
    buffer.writeln('| Started | ${_formatDateTime(session.startedAt)} |');
    if (session.completedAt != null) {
      buffer.writeln('| Completed | ${_formatDateTime(session.completedAt!)} |');
    }
    if (session.durationSeconds != null) {
      buffer.writeln('| Duration | ${_formatDuration(session.durationSeconds!)} |');
    }
    buffer.writeln();

    // Test results
    if (session.testResults != null) {
      buffer.writeln('## Test Results');
      buffer.writeln();
      buffer.writeln('| Metric | Value |');
      buffer.writeln('|--------|-------|');
      buffer.writeln('| Passed | ${session.testResults!.passed} |');
      buffer.writeln('| Failed | ${session.testResults!.failed} |');
      buffer.writeln('| Skipped | ${session.testResults!.skipped} |');
      buffer.writeln('| Total | ${session.testResults!.total} |');
      if (session.testResults!.durationMs != null) {
        buffer.writeln('| Duration | ${session.testResults!.durationMs}ms |');
      }
      buffer.writeln();

      if (session.testResults!.failedTests.isNotEmpty) {
        buffer.writeln('### Failed Tests');
        buffer.writeln();
        for (final test in session.testResults!.failedTests) {
          buffer.writeln('- `$test`');
        }
        buffer.writeln();
      }
    }

    // Files gathered
    if (session.filesGathered.isNotEmpty) {
      buffer.writeln('## Context Files');
      buffer.writeln();
      for (final file in session.filesGathered) {
        buffer.writeln('- `$file`');
      }
      buffer.writeln();
    }

    // Timeline
    if (session.events.isNotEmpty) {
      buffer.writeln('## Timeline');
      buffer.writeln();
      buffer.writeln('| Time | Event | Description |');
      buffer.writeln('|------|-------|-------------|');
      for (final event in session.events) {
        final time = _formatTimeOffset(event.offsetSeconds);
        final type = _formatEventType(event.type);
        final desc = event.description.replaceAll('|', '\\|').replaceAll('\n', ' ');
        buffer.writeln('| $time | $type | $desc |');
      }
      buffer.writeln();
    }

    // Transcript
    if (session.transcript.isNotEmpty) {
      buffer.writeln('## Transcript');
      buffer.writeln();
      for (final message in session.transcript) {
        buffer.writeln('### ${message.role.toUpperCase()} (${message.timestamp})');
        buffer.writeln();
        buffer.writeln(message.content);
        buffer.writeln();
        if (message.toolCalls.isNotEmpty) {
          buffer.writeln('**Tool Calls:** ${message.toolCalls.join(', ')}');
          buffer.writeln();
        }
      }
    }

    // File changes
    if (session.fileChanges.isNotEmpty) {
      buffer.writeln('## File Changes');
      buffer.writeln();
      for (final change in session.fileChanges) {
        buffer.writeln('### ${change.action.toUpperCase()}: `${change.path}`');
        buffer.writeln();
        buffer.writeln('- Lines added: **+${change.linesAdded}**');
        buffer.writeln('- Lines removed: **-${change.linesRemoved}**');
        buffer.writeln();
        if (change.diff != null && change.diff!.isNotEmpty) {
          buffer.writeln('```diff');
          buffer.writeln(change.diff);
          buffer.writeln('```');
          buffer.writeln();
        }
      }
    }

    // Summary
    if (session.summary != null) {
      buffer.writeln('## Summary');
      buffer.writeln();
      buffer.writeln(session.summary);
      buffer.writeln();
    }

    // Error
    if (session.error != null) {
      buffer.writeln('## Error');
      buffer.writeln();
      buffer.writeln('```');
      buffer.writeln(session.error);
      buffer.writeln('```');
      buffer.writeln();
    }

    // Footer
    buffer.writeln('---');
    buffer.writeln();
    buffer.writeln('*Exported from Kanban-FS on ${DateTime.now().toIso8601String()}*');

    return buffer.toString();
  }

  /// Save markdown export to file
  Future<String> saveMarkdownToFile(Session session, String directory) async {
    final markdown = exportToMarkdown(session);
    final filename = 'session-${session.id}-${_sanitizeFilename(session.title)}.md';
    final filepath = p.join(directory, filename);

    await File(filepath).writeAsString(markdown);
    return filepath;
  }

  String _formatStatus(SessionStatus status) {
    switch (status) {
      case SessionStatus.recording:
        return '🔴 Recording';
      case SessionStatus.completed:
        return '✅ Completed';
      case SessionStatus.failed:
        return '❌ Failed';
      case SessionStatus.cancelled:
        return '⚪ Cancelled';
    }
  }

  String _formatDateTime(String isoString) {
    try {
      final dt = DateTime.parse(isoString);
      return '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')} '
          '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}:${dt.second.toString().padLeft(2, '0')}';
    } catch (_) {
      return isoString;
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

  String _sanitizeFilename(String name) {
    return name
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
        .replaceAll(RegExp(r'-+'), '-')
        .replaceAll(RegExp(r'^-|-$'), '');
  }
}
