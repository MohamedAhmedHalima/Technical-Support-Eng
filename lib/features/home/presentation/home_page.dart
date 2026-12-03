import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/core/theme/app_typography.dart';
import 'package:environment/shared/widgets/basic_text.dart';

import 'widget/home_current_visit_card.dart';
import 'widget/home_next_visit_card.dart';
import 'widget/home_pending_alert.dart';
import 'widget/today_pulse_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ListView(
      padding: EdgeInsets.fromLTRB(20.w, 18.h, 20.w, 20.h),
      children: [
        BasicText(
          titleText: 'home.greeting',
          type: AppTextType.pageTitle,
          fontSize: 22.sp,
          fontWeight: FontWeight.w700,
        ),
        SizedBox(height: 5.h),
        BasicText(
          titleText: 'home.date',
          type: AppTextType.body,
          fontSize: 14.sp,
          color: colors.onSurfaceVariant,
        ),
        SizedBox(height: 18.h),
        const TodayPulseCard(),
        SizedBox(height: 16.h),
        const HomeCurrentVisitCard(),
        SizedBox(height: 14.h),
        const HomeNextVisitCard(),
        SizedBox(height: 14.h),
        const HomePendingAlert(),
      ],
    );
  }
}
