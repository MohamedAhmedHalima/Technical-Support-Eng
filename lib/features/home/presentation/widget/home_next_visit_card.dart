import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/basic_container_circular_border.dart';
import '../../../../shared/widgets/basic_text.dart';

class HomeNextVisitCard extends StatelessWidget {
  const HomeNextVisitCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return BasicContainerCircularBorder(
      color: colors.primaryContainer.withValues(alpha: .5),
      borderColor: colors.primary.withValues(alpha: .55),
      radius: AppRadius.large,
      horizontalPadding: 16,
      verticalPadding: 12,
      child: Row(children: [
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          BasicText(titleText: 'home.nextVisit', type: AppTextType.caption, fontSize: 13.sp, fontWeight: FontWeight.w700, color: colors.primary),
          SizedBox(height: 6.h),
          BasicText(titleText: 'home.nextClinic', type: AppTextType.cardTitle, fontSize: 20.sp, fontWeight: FontWeight.w700),
        ])),
        Icon(Icons.calendar_today_outlined, color: colors.primary, size: 22.r),
        SizedBox(width: 9.w),
        BasicText(titleText: 'home.nextTime', type: AppTextType.body, fontSize: 18.sp, fontWeight: FontWeight.w600),
        SizedBox(width: 10.w),
        Icon(Icons.chevron_right, color: colors.onSurface, size: 24.r),
      ]),
    );
  }
}
