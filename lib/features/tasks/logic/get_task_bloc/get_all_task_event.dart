part of 'get_all_task_bloc.dart';

@immutable
abstract class GetAllTasksEvent {}

class GetAllTasks extends GetAllTasksEvent {
  GetAllTasks({required this.type});

  final TaskType type;
}
