import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/basic_container_circular_border.dart';
import '../../../../shared/widgets/basic_text.dart';

class TaskNextActionCard extends StatelessWidget {
  const TaskNextActionCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return BasicContainerCircularBorder(
      color: colors.primaryContainer.withValues(alpha: .55),
      borderColor: colors.primary.withValues(alpha: .62),
      radius: AppRadius.medium,
      horizontalPadding: 18,
      verticalPadding: 16,
      child: Row(children: [
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          BasicText(titleText: 'tasks.details.nextAction', type: AppTextType.caption, fontSize: 11.sp, fontWeight: FontWeight.w700, color: colors.primary),
          SizedBox(height: 7.h),
          BasicText(titleText: 'tasks.details.startTrip', type: AppTextType.body, fontSize: 16.sp),
          SizedBox(height: 6.h),
          BasicText(titleText: 'tasks.details.nextActionHint', type: AppTextType.caption, fontSize: 11.sp),
        ])),
        Container(width: 48.r, height: 48.r, decoration: BoxDecoration(color: colors.primary, borderRadius: BorderRadius.circular(AppRadius.medium.r)), child: Icon(Icons.near_me_outlined, color: colors.onPrimary, size: 26.r)),
      ]),
    );
  }
}
