import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ScheduleDaySummary extends StatelessWidget {
  const ScheduleDaySummary({
    super.key,
    required this.visitCount,
    required this.day,
  });

  final int visitCount;
  final String day;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final countLabel = visitCount == 1
        ? 'schedule.oneVisit'.tr()
        : 'schedule.visitCount'.tr(args: ['$visitCount']);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 17.w),
      decoration: BoxDecoration(
        color: colors.secondary,
        borderRadius: BorderRadius.circular(17.r),
        border: Border.all(color: colors.outline),
      ),
      child: Row(
        children: [
          Icon(
            Icons.calendar_month_outlined,
            size: 49.r,
            color: colors.primary,
          ),
          Container(
            height: 60.w,
            width: 1.5.w,
            margin: EdgeInsetsDirectional.only(start: 19.w, end: 26.w),
            color: colors.outline,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  countLabel,
                  style: TextStyle(
                    fontSize: 29.sp,
                    fontWeight: FontWeight.w800,
                    color: colors.onSurface,
                    height: 1.2,
                  ),
                ),
                SizedBox(height: 4.w),
                Text(
                  day,
                  style: TextStyle(
                    fontSize: 21.sp,
                    color: colors.primary,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
