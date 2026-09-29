import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:environment/features/tasks/data/repositories/task_repo_factory.dart';
import 'package:environment/features/tasks/logic/get_task_bloc/get_all_task_bloc.dart';
import 'package:environment/features/tasks/data/models/task_model.dart';

import 'tasks_view.dart';

class TasksPage extends StatelessWidget {
  const TasksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetAllTasksBloc(taskRepo: TaskRepoFactory.create())
        ..add(GetAllTasks(type: TaskType.active)),
      child: const TasksView(),
    );
  }
}
