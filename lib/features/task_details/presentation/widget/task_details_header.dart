import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/basic_text.dart';

class TaskDetailsHeader extends StatelessWidget {
  const TaskDetailsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
      decoration: BoxDecoration(
        color: colors.primary,
        borderRadius: BorderRadius.circular(AppRadius.large.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            BasicText(titleText: 'tasks.details.ticket', type: AppTextType.caption, fontWeight: FontWeight.w700, color: colors.onPrimary),
            const Spacer(),
            _StatusChip(color: colors.onPrimary),
          ]),
          SizedBox(height: 16.h),
          BasicText(titleText: 'tasks.details.clinic', type: AppTextType.cardTitle, fontSize: 22.sp, color: colors.onPrimary),
          SizedBox(height: 5.h),
          BasicText(titleText: 'tasks.details.device', type: AppTextType.caption, fontSize: 12.sp, color: colors.onPrimary.withValues(alpha: .88)),
          SizedBox(height: 16.h),
          Wrap(spacing: 9.w, runSpacing: 5.h, children: [
            _Meta(icon: Icons.location_on_outlined, label: 'tasks.details.branch', color: colors.onPrimary),
            _Meta(icon: Icons.calendar_today_outlined, label: 'tasks.details.visitDate', color: colors.onPrimary),
          ]),
        ],
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.color});
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
        padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 4.h),
        decoration: BoxDecoration(color: color.withValues(alpha: .18), borderRadius: BorderRadius.circular(AppRadius.pill.r)),
        child: BasicText(titleText: 'tasks.details.visitScheduled', type: AppTextType.caption, fontSize: 11.sp, fontWeight: FontWeight.w700, color: color),
      );
}

class _Meta extends StatelessWidget {
  const _Meta({required this.icon, required this.label, required this.color});
  final IconData icon;
  final String label;
  final Color color;
  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 15.r, color: color),
        SizedBox(width: 5.w),
        BasicText(titleText: label, type: AppTextType.caption, fontSize: 11.sp, color: color),
      ]);
}
