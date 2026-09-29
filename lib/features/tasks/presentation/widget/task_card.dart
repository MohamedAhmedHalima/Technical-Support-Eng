import 'package:environment/app/routing/routes.dart';
import 'package:environment/core/theme/app_colors.dart';
import 'package:environment/core/utils/navigator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/basic_container_circular_border.dart';
import '../../../../shared/widgets/basic_elevated_button.dart';
import '../../../../shared/widgets/basic_text.dart';
import '../../data/models/task_model.dart';

class TaskCard extends StatelessWidget {
  const  TaskCard({required this.task});
  final TaskModel task;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final statusColor = task.statusTone == TaskStatusTone.warning ? Colors.orange.shade800 : Colors.lightBlue.shade700;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5.h),
      child: BasicContainerCircularBorder(
        borderColor: colors.primary.withValues(alpha: .62),
        radius: AppRadius.large,
        horizontalPadding: 15 ,
        verticalPadding: 10 ,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                BasicText(titleText: task.id, type: AppTextType.caption, fontWeight: FontWeight.w700, color: colors.primary),
                const Spacer(),
                _StatusBadge(label: task.status, color: statusColor),
              ],
            ),
            SizedBox(height: 6.h),
            BasicText(titleText: task.clinic, type: AppTextType.cardTitle),
            BasicText(titleText: task.branch, type: AppTextType.caption),
            SizedBox(height: 8.h),
            Row(children: [Icon(Icons.build_outlined, size: 16.r, color: colors.onSurface), SizedBox(width: 5.w), Expanded(child: BasicText(titleText: task.device, type: AppTextType.body, fontWeight: FontWeight.w700))]),
            SizedBox(height: 8.h),
            Row(
              children: [
                Expanded(
                  child: BasicContainerCircularBorder(
                    color: colors.secondaryContainer,
                    borderColor: Colors.transparent,
                    horizontalPadding: 8,
                    verticalPadding: 6,
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      BasicText(titleText: 'tasks.card.problem', type: AppTextType.caption, fontWeight: FontWeight.w700, color: colors.primary),
                      SizedBox(height: 3.h),
                      BasicText(titleText: task.problem, type: AppTextType.caption),
                    ]),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Row(children: [Icon(Icons.calendar_today_outlined, size: 13.r, color: colors.onSurfaceVariant), SizedBox(width: 4.w), BasicText(titleText: task.date, type: AppTextType.caption), SizedBox(width: 10.w), Icon(Icons.schedule_outlined, size: 13.r, color: colors.onSurfaceVariant), SizedBox(width: 4.w), BasicText(titleText: task.time, type: AppTextType.caption)]),
            SizedBox(height: 8.h),
            Wrap(spacing: 6.w, runSpacing: 6.h, children: [ Tag(label: task.priority, color: statusColor),  Tag(label: task.service, color: colors.primary)]),
            SizedBox(height: 10.h),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: BasicElevatedButton(
                onTap: ()=>pushName(context, Routes.taskDetailsPage),
                buttonText: task.action,
                icons: Icons.arrow_back_ios,
                textColor: task.action == 'Start Trip' ? null: AppColors.black,
                color:task.action == 'Start Trip' ? null: AppColors.secondaryLight,
                width: task.action == 'Start Trip' ? 138.w : 188.w,
                height: 30.h,
                radius: AppRadius.medium,
                fontSize: 11.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.label, required this.color});
  final String label;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 4.h),
    decoration: BoxDecoration(color: color.withValues(alpha: .13), borderRadius: BorderRadius.circular(20.r)),
    child: BasicText(titleText: label, type: AppTextType.caption, fontSize: 8.sp, fontWeight: FontWeight.w700, color: color),
  );
}
class  Tag extends StatelessWidget {
  const  Tag({required this.label, required this.color});
  final String label;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 4.h),
    decoration: BoxDecoration(color: color.withValues(alpha: .12), borderRadius: BorderRadius.circular(12.r)),
    child: BasicText(titleText: label, type: AppTextType.caption, fontSize: 8.sp, fontWeight: FontWeight.w700, color: color),
  );
}
