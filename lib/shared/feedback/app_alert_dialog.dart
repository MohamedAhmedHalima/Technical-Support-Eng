import 'package:flutter/material.dart';

import 'package:environment/core/theme/app_colors.dart';
import 'app_feedback_type.dart';

class AppAlertDialog {
  AppAlertDialog._();

  static Future<void> show(
    BuildContext context, {
    required String message,
    AppFeedbackType type = AppFeedbackType.info,
    String? title,
    String? primaryActionLabel,
    VoidCallback? onPrimaryAction,
    Widget? content,
    bool barrierDismissible = false,
  }) {
    final (color, icon) = switch (type) {
      AppFeedbackType.success => (AppColors.success, Icons.check_circle_outline),
      AppFeedbackType.error => (AppColors.error, Icons.error_outline),
      AppFeedbackType.warning => (AppColors.warning, Icons.warning_amber_outlined),
      AppFeedbackType.info => (AppColors.info, Icons.info_outline),
    };

    return showDialog<void>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (dialogContext) => AlertDialog(
        icon: CircleAvatar(
          backgroundColor: color,
          child: Icon(icon, color: AppColors.onPrimary),
        ),
        title: title == null
            ? null
            : Text(
                title,
                style: Theme.of(dialogContext).textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
        content: content ??
            Text(
              message,
              style: Theme.of(dialogContext).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          SizedBox(
            width: 120,
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                onPrimaryAction?.call();
              },
              child: Text(primaryActionLabel ?? 'OK'),
            ),
          ),
        ],
      ),
    );
  }
}
