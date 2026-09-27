import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/shared/widgets/basic_container_circular_border.dart';
import 'package:environment/shared/widgets/basic_elevated_button.dart';
import 'package:environment/shared/widgets/basic_text.dart';
import 'package:environment/core/theme/app_typography.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return ListView(
      padding: EdgeInsets.all(20.r),
      children: [
        BasicText(titleText: 'صباح الخير، أحمد', type: AppTextType.pageTitle),
        SizedBox(height: 4.h),
        BasicText(
          titleText: 'الأحد، 20 سبتمبر · جاهز للعمل الميداني',
          color: colors.onSurfaceVariant,
        ),
        SizedBox(height: 22.h),
        BasicContainerCircularBorder(
          color: colors.primary,
          borderColor: colors.primary,
          radius: 16,
          horizontalPadding: 18,
          verticalPadding: 18,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  BasicText(
                    titleText: 'الزيارة الحالية',
                    type: AppTextType.button,
                    color: colors.onPrimary,
                  ),
                  const Spacer(),
                  Icon(Icons.location_on_outlined, color: colors.onPrimary),
                ],
              ),
              SizedBox(height: 18.h),
              BasicText(
                titleText: 'مجمع كير بلس الطبي',
                type: AppTextType.sectionTitle,
                color: colors.onPrimary,
              ),
              SizedBox(height: 3.h),
              BasicText(
                titleText: 'Mindray BeneVision N22',
                color: colors.onPrimary.withValues(alpha: .82),
              ),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Icon(Icons.schedule, size: 16.r, color: colors.onPrimary),
                  SizedBox(width: 5.w),
                  BasicText(
                    titleText: 'اليوم، 03:30 م',
                    type: AppTextType.button,
                    color: colors.onPrimary,
                  ),
                  const Spacer(),
                  BasicElevatedButton(
                    onTap: () {},
                    buttonText: 'متابعة الفحص',
                    color: colors.onPrimary,
                    textColor: colors.primary,
                    width: 120.w,
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 24.h),
        Row(
          children: [
            const BasicText(
              titleText: 'زيارات اليوم',
              type: AppTextType.sectionTitle,
            ),
            const Spacer(),
            TextButton(
              onPressed: () {},
              child: const BasicText(titleText: 'عرض الجدول'),
            ),
          ],
        ),
        const _Visit(
          title: 'عيادة الشفاء',
          subtitle: 'Candela GentleMax Pro',
          time: '10:30 ص',
        ),
        const _Visit(
          title: 'مركز دلة الطبي',
          subtitle: 'GE LOGIQ E10',
          time: '09:00 ص',
        ),
        SizedBox(height: 22.h),
        const BasicText(
          titleText: 'ملخص اليوم',
          type: AppTextType.sectionTitle,
        ),
        SizedBox(height: 10.h),
        Row(
          children: [
            Expanded(
              child: _Stat(value: '3', label: 'زيارات اليوم'),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: _Stat(value: '2', label: 'مهام نشطة'),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: _Stat(value: '1', label: 'بانتظار'),
            ),
          ],
        ),
      ],
    );
  }
}

class _Visit extends StatelessWidget {
  const _Visit({
    required this.title,
    required this.subtitle,
    required this.time,
  });
  final String title, subtitle, time;
  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: 8.h),
    child: BasicContainerCircularBorder(
      child: ListTile(
        leading: CircleAvatar(
          child: BasicText(titleText: time.split(' ').first),
        ),
        title: BasicText(titleText: title, type: AppTextType.cardTitle),
        subtitle: BasicText(titleText: subtitle, type: AppTextType.bodySmall),
        trailing: const Icon(Icons.chevron_left),
      ),
    ),
  );
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label});
  final String value, label;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 4.w),
        child: Column(
          children: [
            Text(
              value,
              style: theme.textTheme.titleLarge?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
            SizedBox(height: 3.h),
            Text(
              label,
              textAlign: TextAlign.center,
              style: theme.textTheme.labelSmall,
            ),
          ],
        ),
      ),
    );
  }
}
