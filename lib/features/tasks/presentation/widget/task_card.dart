import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/app/routing/routes.dart';
import 'package:environment/core/theme/app_colors.dart';
import 'package:environment/core/theme/app_radius.dart';

class TaskCard extends StatelessWidget {
  const TaskCard({super.key, required this.task});

  final Map<String, String> task;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isWarning = task['statusTone'] == 'warning';
    final priorityColor = isWarning ? AppColors.destructiveLight : colors.primaryContainer;
    final priorityTextColor = isWarning ? const Color(0xFF9D1D1B) : colors.onPrimaryContainer;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => Navigator.of(context).pushNamed(Routes.taskDetailsPage),
        borderRadius: BorderRadius.circular(AppRadius.large.r),
        child: Ink(
          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 12.h),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(AppRadius.large.r),
            border: Border.all(color: colors.primary.withValues(alpha: .48), width: 1),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      task['id']!,
                      style: TextStyle(
                        color: colors.onSurface,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  _StatusChip(label: task['status']!),
                ],
              ),
              SizedBox(height: 10.h),
              Text(
                task['clinic']!,
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w800,
                  color: colors.onSurface,
                ),
              ),
              SizedBox(height: 11.h),
              Row(
                children: [
                  Icon(Icons.monitor_heart_outlined, size: 24.r, color: colors.primary),
                  Container(
                    height: 23.h,
                    width: 1.w,
                    margin: EdgeInsets.symmetric(horizontal: 11.w),
                    color: colors.outline,
                  ),
                  Expanded(
                    child: Text(
                      task['device']!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: colors.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF2D6),
                  borderRadius: BorderRadius.circular(AppRadius.medium.r),
                  border: Border(left: BorderSide(color: AppColors.warning, width: 4.w)),
                ),
                child: Row(
                  children: [
                    Icon(Icons.warning_amber_rounded, size: 23.r, color: AppColors.warning),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Text(
                        task['problem']!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13.sp,
                          height: 1.25,
                          fontWeight: FontWeight.w700,
                          color: colors.onSurface,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12.h),
              Row(
                children: [
                  Icon(Icons.calendar_month_outlined, size: 22.r, color: colors.primary),
                  SizedBox(width: 10.w),
                  Text(
                    '${task['date']}  •  ${task['time']}',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: colors.onSurface,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              Wrap(
                spacing: 10.w,
                children: [
                  _Tag(label: task['priority']!, color: priorityColor.withValues(alpha: .16), textColor: priorityTextColor),
                  _Tag(label: task['service']!, color: colors.primaryContainer, textColor: colors.onPrimaryContainer),
                ],
              ),
              SizedBox(height: 10.h),
              Center(
                child: Icon(Icons.keyboard_arrow_down_rounded, size: 24.r, color: colors.primary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(AppRadius.pill.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 8.r,
            width: 8.r,
            decoration: BoxDecoration(color: AppColors.success, shape: BoxShape.circle),
          ),
          SizedBox(width: 6.w),
          Text(label, style: TextStyle(fontSize: 11.sp, fontWeight: FontWeight.w700, color: colors.primary)),
        ],
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag({required this.label, required this.color, required this.textColor});
  final String label;
  final Color color;
  final Color textColor;

  @override
  Widget build(BuildContext context) => Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 7.h),
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(AppRadius.medium.r)),
        child: Text(label, style: TextStyle(fontSize: 11.sp, fontWeight: FontWeight.w700, color: textColor)),
      );
}
