import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ScheduleWeekPicker extends StatelessWidget {
  const ScheduleWeekPicker({
    super.key,
    required this.days,
    required this.today,
    required this.selectedDay,
    required this.onSelected,
  });

  final List<DateTime> days;
  final DateTime today;
  final DateTime selectedDay;
  final ValueChanged<DateTime> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final weekday = DateFormat.E(context.locale.languageCode);
    final dayNumber = DateFormat.d(context.locale.languageCode);

    return Row(
      spacing: 6.w,
      children: [
        for (final day in days)
          Expanded(
            flex: day == selectedDay ? 106 : 100,
            child: Semantics(
              selected: day == selectedDay,
              button: true,
              child: Material(
                color: day == selectedDay ? colors.primary : Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                  side: BorderSide(
                    color: day == selectedDay ? colors.primary : colors.outline,
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => onSelected(day),
                  child: DefaultTextStyle(
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: day == selectedDay
                          ? colors.onPrimary
                          : colors.onSurface,
                      height: 1.15,
                    ),
                    textAlign: TextAlign.center,
                    child: Container(
                      constraints: BoxConstraints(minHeight: 92.w),
                      padding: EdgeInsets.symmetric(vertical: 10.w),
                      child: Column(
                        children: [
                          Text(
                            weekday.format(day),
                            style: TextStyle(fontSize: 16.sp),
                          ),
                          SizedBox(height: 3.w),
                          Text(
                            dayNumber.format(day),
                            style: TextStyle(
                              fontSize: (day == selectedDay ? 30 : 27).sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          if (day == today)
                            Text(
                              'schedule.today'.tr(),
                              style: TextStyle(
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
