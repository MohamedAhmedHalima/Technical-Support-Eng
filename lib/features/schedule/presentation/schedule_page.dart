import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/mock/schedule_mock.dart';
import 'package:environment/shared/widgets/basic_text.dart';

import 'widget/schedule_day_summary.dart';
import 'widget/schedule_visit_timeline.dart';
import 'widget/schedule_week_picker.dart';

class SchedulePage extends StatefulWidget {
  const SchedulePage({super.key});

  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  DateTime? _selectedDay;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final firstDay = today.day - today.weekday % DateTime.daysPerWeek;
    final days = List.generate(
      DateTime.daysPerWeek,
      (index) => DateTime(today.year, today.month, firstDay + index),
    );
    final selectedDay = days.contains(_selectedDay) ? _selectedDay! : today;
    final visits = scheduleMock[selectedDay.weekday] ?? const [];
    final language = context.locale.languageCode;
    final dateLabel = DateFormat(
      language == 'en' ? 'EEEE, MMM d' : 'EEEE، d MMM',
      language,
    ).format(selectedDay);

    return ListView(
      padding: EdgeInsets.fromLTRB(18.w, 13.w, 18.w, 36.w),
      children: [
        ScheduleWeekPicker(
          days: days,
          today: today,
          selectedDay: selectedDay,
          onSelected: (day) => setState(() => _selectedDay = day),
        ),
        SizedBox(height: 29.w),
        ScheduleDaySummary(visitCount: visits.length, day: dateLabel),
        SizedBox(height: 33.w),
        if (visits.isEmpty)
          const BasicText(
            titleText: 'schedule.noVisits',
            textAlign: TextAlign.center,
          )
        else
          ScheduleVisitTimeline(visits: visits),
      ],
    );
  }
}
