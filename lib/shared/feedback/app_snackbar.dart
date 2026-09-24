import 'package:flutter/material.dart';

import 'package:environment/core/theme/app_colors.dart';
import 'package:environment/core/theme/app_radius.dart';
import 'app_feedback_type.dart';

class AppSnackBar {
  AppSnackBar._();

  static void show(
    BuildContext context, {
    required String message,
    AppFeedbackType type = AppFeedbackType.info,
    Duration duration = const Duration(seconds: 3),
  }) {
    final (color, icon) = switch (type) {
      AppFeedbackType.success => (AppColors.success, Icons.check_circle_outline),
      AppFeedbackType.error => (AppColors.error, Icons.error_outline),
      AppFeedbackType.warning => (AppColors.warning, Icons.warning_amber_outlined),
      AppFeedbackType.info => (AppColors.info, Icons.info_outline),
    };

    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: color,
        duration: duration,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
        ),
        content: Row(
          children: [
            Icon(icon, color: AppColors.onPrimary),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.onPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
