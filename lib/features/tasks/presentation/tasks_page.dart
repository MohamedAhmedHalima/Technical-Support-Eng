import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/core/theme/app_typography.dart';
import 'package:environment/shared/widgets/basic_container_circular_border.dart';
import 'package:environment/shared/widgets/basic_text.dart';
import 'package:environment/shared/widgets/basic_text_field.dart';

import 'widget/task_card.dart';
import 'widget/task_filter.dart';
import 'widget/task_helper.dart';

class TasksPage extends StatefulWidget {
  const TasksPage({super.key});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  int _selectedFilter = 1;



  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ListView(
      padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 16.h),
      children: [
        Row(
          children: [
            const Expanded(
              child: BasicTextField(
                hintTitle: 'Search ticket, clinic, device...',
                icon: Icons.search,
                heightInBottom: 0,
              ),
            ),
            SizedBox(width: 9.w),
            BasicContainerCircularBorder(
              width: 40.w,
              height: 42.h,
              horizontalPadding: 0,
              verticalPadding: 0,
              child: Icon(Icons.filter_alt_outlined, color: colors.primary),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        _TaskStatistics(),
        SizedBox(height: 8.h),
         TaskFilters(
          filters:  filters,
          selectedIndex: _selectedFilter,
          onChanged: (index) => setState(() => _selectedFilter = index),
        ),
        SizedBox(height: 10.h),
        ... tasks.map((task) =>  TaskCard(task: task)),
        SizedBox(height: 16.h),
      ],
    );
  }
}

class _TaskStatistics extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const statistics = [('3', 'New'), ('2', 'Active'), ('1', 'Waiting'), ('4', 'Today')];
    final colors = Theme.of(context).colorScheme;
    return BasicContainerCircularBorder(
      horizontalPadding: 0,
      verticalPadding: 0,
      child: IntrinsicHeight(
        child: Row(
          children: List.generate(statistics.length, (index) {
            final item = statistics[index];
            return Expanded(
              child: Container(
                decoration: BoxDecoration(
                  border: index == statistics.length - 1
                      ? null
                      : BorderDirectional(end: BorderSide(color: colors.outline)),
                ),
                padding: EdgeInsets.symmetric(vertical: 9.h, horizontal: 7.w),
                child: Column(
                  children: [
                    BasicText(titleText: item.$1, type: AppTextType.cardTitle, color: colors.primary),
                    SizedBox(height: 2.h),
                    BasicText(titleText: item.$2, type: AppTextType.caption),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}





