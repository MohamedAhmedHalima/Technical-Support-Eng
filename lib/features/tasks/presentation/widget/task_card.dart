import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/app/routing/routes.dart';
import 'package:environment/core/theme/app_colors.dart';

class TaskCard extends StatelessWidget {
  const TaskCard({super.key, required this.task});

  final Map<String, String> task;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final text = theme.textTheme;
    final radius = BorderRadius.circular(19.r);
    final warning = AppColors.warningFor(colors.brightness);
    final highPriority = task['priorityCode'] == 'high';

    return Material(
      color: Color.alphaBlend(
        colors.primaryContainer.withValues(alpha: .38),
        theme.scaffoldBackgroundColor,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(color: colors.primary.withValues(alpha: .45)),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.of(context).pushNamed(Routes.taskDetailsPage),
        child: Padding(
          padding: EdgeInsets.fromLTRB(22.w, 14.w, 16.w, 18.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      task['id']!,
                      style: text.labelLarge?.copyWith(
                        fontSize: 20.sp,
                        height: 1.15,
                        color: colors.onSurface,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
              //    SizedBox(width: 8.w),
                  Flexible(
                    flex: 2,
                    child: _TaskBadge(
                      label: task['status']!,
                      color: colors.primaryContainer,
                      textColor: colors.onPrimaryContainer,
                      dotColor: AppColors.successFor(colors.brightness),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10.w),
              Text(
                task['clinic']!,
                style: text.titleLarge?.copyWith(
                  color: colors.onSurface,
                  fontSize: 28.sp,
                  height: 1.11,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 12.w),
              _TaskLine(
                icon: Icons.monitor_heart_outlined,
                label: task['device']!,
                showDivider: true,
              ),
              SizedBox(height: 19.w),
              DecoratedBox(
                decoration: BoxDecoration(
                  color: Color.alphaBlend(
                    colors.tertiary.withValues(alpha: .72),
                    theme.scaffoldBackgroundColor,
                  ),
                  borderRadius: BorderRadius.circular(13.r),
                  border: BorderDirectional(
                    start: BorderSide(color: warning, width: 4.w),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 10.w,
                  ),
                  child: _TaskLine(
                    icon: Icons.warning_amber_rounded,
                    label: task['problem']!,
                    iconColor: warning,
                    weight: FontWeight.w700,
                  ),
                ),
              ),
              SizedBox(height: 14.w),
              _TaskLine(
                icon: Icons.calendar_month_outlined,
                label: "${task['date']} • ${task['time']}",
              ),
              SizedBox(height: 14.w),
              Wrap(
                spacing: 14.w,
                runSpacing: 12.w,
                children: [
                  _TaskBadge(
                    label: task['priority']!,
                    color: highPriority
                        ? colors.error.withValues(alpha: .16)
                        : colors.primaryContainer,
                    textColor: highPriority
                        ? colors.error
                        : colors.onPrimaryContainer,
                  ),
                  _TaskBadge(
                    label: task['service']!,
                    color: colors.primaryContainer,
                    textColor: colors.onPrimaryContainer,
                  ),
                ],
              ),
              SizedBox(height: 12.w),
              Center(
                child: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  size: 28.r,
                  color: colors.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TaskLine extends StatelessWidget {
  const _TaskLine({
    required this.icon,
    required this.label,
    this.iconColor,
    this.weight,
    this.showDivider = false,
  });

  final IconData icon;
  final String label;
  final Color? iconColor;
  final FontWeight? weight;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Icon(icon, size: 28.r, color: iconColor ?? theme.colorScheme.primary),
        if (showDivider)
          Container(
            width: 1,
            height: 28.w,
            margin: EdgeInsets.symmetric(horizontal: 22.w),
            color: theme.colorScheme.outline,
          )
        else
          SizedBox(width: 18.w),
        Expanded(
          child: Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface,
              fontWeight: weight,
              fontSize: 20.sp,
              height: 1.2,
            ),
          ),
        ),
      ],
    );
  }
}

class _TaskBadge extends StatelessWidget {
  const _TaskBadge({
    required this.label,
    required this.color,
    required this.textColor,
    this.dotColor,
  });

  final String label;
  final Color color;
  final Color textColor;
  final Color? dotColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.w),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(13.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (dotColor != null) ...[
            Icon(Icons.circle, size: 8.r, color: dotColor),
            SizedBox(width: 6.w),
          ],
          Flexible(
            child: Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: textColor,
                fontWeight: FontWeight.w700,
                fontSize: 17.sp,
                height: 1.15,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
