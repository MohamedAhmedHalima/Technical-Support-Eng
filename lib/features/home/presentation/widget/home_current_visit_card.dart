import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/basic_elevated_button.dart';
import '../../../../shared/widgets/basic_text.dart';

class HomeCurrentVisitCard extends StatelessWidget {
  const HomeCurrentVisitCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: EdgeInsets.all(18.w),
      decoration: BoxDecoration(
        color: colors.primary,
        borderRadius: BorderRadius.circular(AppRadius.large.r),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          BasicText(titleText: 'home.currentVisit', type: AppTextType.body, fontSize: 16.sp, fontWeight: FontWeight.w700, color: colors.onPrimary),
          const Spacer(),
          _StatusChip(color: colors.onPrimary),
        ]),
        SizedBox(height: 18.h),
        BasicText(titleText: 'home.currentClinic', type: AppTextType.sectionTitle, fontSize: 24.sp, color: colors.onPrimary),
        SizedBox(height: 10.h),
        _MetaRow(icon: Icons.monitor_heart_outlined, label: 'home.currentDevice', color: colors.onPrimary),
        SizedBox(height: 10.h),
        _MetaRow(icon: Icons.calendar_today_outlined, label: 'home.currentTime', color: colors.onPrimary),
        SizedBox(height: 18.h),
        BasicElevatedButton(
          onTap: () {},
          buttonText: 'home.continueInspection',
          icons: Icons.arrow_forward_ios,
          iconSize: 16.r,
          fontSize: 18.sp,
          height: 48.h,
          color: colors.surface,
          textColor: colors.primary,
          radius: AppRadius.large,
        ),
      ]),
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
        child: BasicText(titleText: 'home.inspectionProgress', type: AppTextType.caption, fontSize: 12.sp, fontWeight: FontWeight.w700, color: color),
      );
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({required this.icon, required this.label, required this.color});
  final IconData icon;
  final String label;
  final Color color;
  @override
  Widget build(BuildContext context) => Row(children: [
        Icon(icon, color: color, size: 22.r),
        SizedBox(width: 12.w),
        BasicText(titleText: label, type: AppTextType.body, fontSize: 18.sp, color: color),
      ]);
}
