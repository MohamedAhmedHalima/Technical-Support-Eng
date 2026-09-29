part of 'get_all_task_bloc.dart';


@immutable
abstract class GetAllTasksState {}

class GetAllTasksInitial extends GetAllTasksState {}

class GetAllTasksLoading extends GetAllTasksState {}

class GetAllTasksSuccess extends GetAllTasksState {
  GetAllTasksSuccess({
    required this.allTasks,
    required this.selectedType,
  });

  final List<TaskModel> allTasks;
  final TaskType selectedType;

  List<TaskModel> get taskList =>
      allTasks.where((task) => task.type == selectedType).toList();

  int countFor(TaskType type) =>
      allTasks.where((task) => task.type == type).length;

  int get todayCount =>
      allTasks.where((task) => task.date.startsWith('Today')).length;
}

class GetAllTasksFailed extends GetAllTasksState {
  final String error;
  GetAllTasksFailed({required this.error});
}

class GetAllTasksConnectionError extends GetAllTasksState {
  final String error;
  GetAllTasksConnectionError({required this.error});
}
