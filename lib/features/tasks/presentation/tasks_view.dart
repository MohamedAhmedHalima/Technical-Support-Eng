import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../shared/widgets/basic_text.dart';
import '../../../shared/widgets/basic_text_field.dart';
import '../data/models/task_model.dart';
import '../logic/get_task_bloc/get_all_task_bloc.dart';
import 'widget/task_card.dart';
import 'widget/task_filter.dart';
import 'widget/task_statistics.dart';

class TasksView extends StatelessWidget {
  const TasksView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetAllTasksBloc, GetAllTasksState>(
      builder: (context, state) {
        if (state is GetAllTasksInitial || state is GetAllTasksLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is GetAllTasksFailed) {
          return Center(child: BasicText(titleText: state.error));
        }

        final tasks = state is GetAllTasksSuccess ? state.taskList : const [];
        final selectedType = state is GetAllTasksSuccess
            ? state.selectedType
            : TaskType.active;

        return ListView(
          padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 16.h),
          children: [
            const BasicTextField(
              hintTitle: 'tasks.searchHint',
              icon: Icons.search,
              heightInBottom: 0,
            ),
            SizedBox(height: 8.h),
            TaskStatistics(tasks: state is GetAllTasksSuccess ? state : null),
            SizedBox(height: 8.h),
            TaskFilters(
              types: TaskType.values,
              selectedType: selectedType,
              onChanged: (type) => context
                  .read<GetAllTasksBloc>()
                  .add(GetAllTasks(type: type)),
            ),
            SizedBox(height: 10.h),
            ...tasks.map((task) => TaskCard(task: task)),
            SizedBox(height: 16.h),
          ],
        );
      },
    );
  }
}
