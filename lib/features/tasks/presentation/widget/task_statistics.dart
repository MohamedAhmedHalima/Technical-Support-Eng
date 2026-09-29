
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/basic_container_circular_border.dart';
import '../../../../shared/widgets/basic_text.dart';
import '../../data/models/task_model.dart';
import '../../logic/get_task_bloc/get_all_task_bloc.dart';

class TaskStatistics extends StatelessWidget {
  const TaskStatistics({this.tasks});

  final GetAllTasksSuccess? tasks;

  @override
  Widget build(BuildContext context) {
    final statistics = [
      ('${tasks?.countFor(TaskType.newTask) ?? 0}', 'tasks.stats.new'),
      ('${tasks?.countFor(TaskType.active) ?? 0}', 'tasks.stats.active'),
      ('${tasks?.countFor(TaskType.waiting) ?? 0}', 'tasks.stats.waiting'),
      ('${tasks?.todayCount ?? 0}', 'tasks.stats.today'),
    ];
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
