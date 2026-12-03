import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/basic_text.dart';

class TaskProblemCard extends StatelessWidget {
  const TaskProblemCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: colors.tertiary.withValues(alpha: .24),
        borderRadius: BorderRadius.circular(AppRadius.large.r),
        border: BorderDirectional(
          start: BorderSide(color: Colors.orange.shade700, width: 2),
        ),
      ),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(Icons.warning_amber_rounded, color: Colors.orange.shade700, size: 22.r),
        SizedBox(width: 12.w),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          BasicText(titleText: 'tasks.details.problemTitle', type: AppTextType.caption, fontSize: 16.sp, fontWeight: FontWeight.w700),
          SizedBox(height: 8.h),
          BasicText(titleText: 'tasks.details.problemDescription', type: AppTextType.caption, fontSize: 14.sp, maxLines: 3),
          SizedBox(height: 10.h),
          BasicText(titleText: 'tasks.details.customerNote', type: AppTextType.caption, fontSize: 14.sp, maxLines: 2),
        ])),
      ]),
    );
  }
}
