import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/basic_text.dart';

class TaskQuickActions extends StatelessWidget {
  const TaskQuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Column(children: [
      Row(children: [
        Expanded(child: _ActionButton(icon: Icons.inventory_2_outlined, title: 'tasks.details.spareParts', color: colors.primaryContainer)),
        SizedBox(width: 10.w),
        Expanded(child: _ActionButton(icon: Icons.near_me_outlined, title: 'tasks.details.transportation', color: colors.primaryContainer)),
      ]),
      SizedBox(height: 10.h),
      _ActionButton(icon: Icons.calendar_today_outlined, title: 'tasks.details.followUp', color: colors.primaryContainer),
    ]);
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({required this.icon, required this.title, required this.color});
  final IconData icon;
  final String title;
  final Color color;
  @override
  Widget build(BuildContext context) => SizedBox(
        width: double.infinity,
        height: 34.h,
        child: TextButton.icon(
          onPressed: () {},
          icon: Icon(icon, size: 15.r),
          label: BasicText(titleText: title, type: AppTextType.caption, fontSize: 16.sp, fontWeight: FontWeight.w700),
          style: TextButton.styleFrom(backgroundColor: color, foregroundColor: Theme.of(context).colorScheme.onPrimaryContainer, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.medium.r))),
        ),
      );
}
