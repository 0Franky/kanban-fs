import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Shows a confirmation dialog before closing a form/dialog
/// Returns true if the user confirms exit, false otherwise
Future<bool> showExitConfirmation(BuildContext context, {
  String title = 'Discard changes?',
  String message = 'You have unsaved changes. Are you sure you want to exit?',
  String confirmText = 'Discard',
  String cancelText = 'Keep editing',
}) async {
  final result = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (context) => AlertDialog(
      backgroundColor: AppTheme.bgSecondary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      title: Row(
        children: [
          Icon(Icons.warning_amber_rounded, color: AppTheme.warningColor, size: 24),
          const SizedBox(width: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
        ],
      ),
      content: Text(
        message,
        style: const TextStyle(color: AppTheme.textSecondary),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(
            cancelText,
            style: const TextStyle(color: AppTheme.textSecondary),
          ),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(true),
          style: TextButton.styleFrom(foregroundColor: AppTheme.errorColor),
          child: Text(confirmText),
        ),
      ],
    ),
  );
  return result ?? false;
}

/// A wrapper widget that intercepts close attempts and shows a confirmation dialog
/// Use this to wrap dialog content that has unsaved changes
class ConfirmExitWrapper extends StatelessWidget {
  final Widget child;
  final bool hasUnsavedChanges;
  final String title;
  final String message;
  final VoidCallback? onConfirmExit;

  const ConfirmExitWrapper({
    super.key,
    required this.child,
    this.hasUnsavedChanges = true,
    this.title = 'Discard changes?',
    this.message = 'You have unsaved changes. Are you sure you want to exit?',
    this.onConfirmExit,
  });

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !hasUnsavedChanges,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;

        if (hasUnsavedChanges) {
          final shouldExit = await showExitConfirmation(
            context,
            title: title,
            message: message,
          );
          if (shouldExit && context.mounted) {
            onConfirmExit?.call();
            Navigator.of(context).pop();
          }
        }
      },
      child: child,
    );
  }
}

/// Extension on BuildContext for easy dialog closing with confirmation
extension DialogConfirmExtension on BuildContext {
  /// Attempts to close the current dialog, showing confirmation if there are unsaved changes
  Future<void> closeDialogWithConfirmation({
    bool hasUnsavedChanges = true,
    String title = 'Discard changes?',
    String message = 'You have unsaved changes. Are you sure you want to exit?',
  }) async {
    if (!hasUnsavedChanges) {
      Navigator.of(this).pop();
      return;
    }

    final shouldExit = await showExitConfirmation(
      this,
      title: title,
      message: message,
    );
    if (shouldExit && mounted) {
      Navigator.of(this).pop();
    }
  }
}
