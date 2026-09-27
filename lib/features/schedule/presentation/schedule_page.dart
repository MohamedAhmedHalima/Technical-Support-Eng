import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/core/theme/app_typography.dart';
import 'package:environment/shared/widgets/basic_container_circular_border.dart';
import 'package:environment/shared/widgets/basic_text.dart';

class SchedulePage extends StatelessWidget {
  const SchedulePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    const days = ['أحد', 'اثنين', 'ثلاثاء', 'أربعاء', 'خميس', 'جمعة', 'سبت'];
    const dates = ['20', '21', '22', '23', '24', '25', '26'];

    return ListView(
      padding: EdgeInsets.all(20.r),
      children: [
        const BasicText(titleText: 'الجدول', type: AppTextType.pageTitle),
        SizedBox(height: 4.h),
        BasicText(titleText: 'سبتمبر 2026', color: colors.onSurfaceVariant),
        SizedBox(height: 20.h),
        BasicContainerCircularBorder(
          horizontalPadding: 12,
          verticalPadding: 12,
          child: Row(
              children: List.generate(days.length, (index) {
                final selected = index == 0;
                return Expanded(
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 2.w),
                    padding: EdgeInsets.symmetric(vertical: 8.h),
                    decoration: BoxDecoration(
                      color: selected ? colors.primary : Colors.transparent,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Column(
                      children: [
                        Text(days[index], style: theme.textTheme.labelSmall?.copyWith(color: selected ? colors.onPrimary : colors.onSurfaceVariant)),
                        SizedBox(height: 4.h),
                        Text(dates[index], style: theme.textTheme.titleMedium?.copyWith(color: selected ? colors.onPrimary : null)),
                        if (index == 0 || index == 2 || index == 4)
                          Container(margin: EdgeInsets.only(top: 4.h), width: 4.r, height: 4.r, decoration: BoxDecoration(color: selected ? colors.onPrimary : colors.primary, shape: BoxShape.circle)),
                      ],
                    ),
                  ),
                );
              }),
            ),
        ),
        SizedBox(height: 24.h),
        const BasicText(titleText: 'زيارات اليوم', type: AppTextType.sectionTitle),
        SizedBox(height: 10.h),
        const _VisitCard(time: '10:30 ص', clinic: 'عيادة الشفاء', device: 'Candela GentleMax Pro', status: 'زيارة مجدولة'),
        const _VisitCard(time: '03:30 م', clinic: 'مجمع كير بلس الطبي', device: 'Mindray BeneVision N22', status: 'الفحص جارٍ'),
      ],
    );
  }
}

class _VisitCard extends StatelessWidget {
  const _VisitCard({required this.time, required this.clinic, required this.device, required this.status});
  final String time;
  final String clinic;
  final String device;
  final String status;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: BasicContainerCircularBorder(
        child: Row(
          children: [
            SizedBox(width: 58.w, child: Text(time, textAlign: TextAlign.center, style: theme.textTheme.titleMedium)),
            Container(width: 1, height: 42.h, color: theme.dividerColor),
            SizedBox(width: 12.w),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(clinic, style: theme.textTheme.titleMedium), Text(device, style: theme.textTheme.bodySmall)])),
            const Icon(Icons.chevron_left),
          ],
        ),
      ),
    );
  }
}
