import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/task_model.dart';
import '../../data/repositories/task_repo.dart';


part 'get_all_task_state.dart';
part 'get_all_task_event.dart';

class GetAllTasksBloc extends Bloc<GetAllTasksEvent, GetAllTasksState> {
  GetAllTasksBloc({required TaskRepo taskRepo})
      : _taskRepo = taskRepo,
        super(GetAllTasksInitial()) {
    on<GetAllTasks>(_GetAllTasks);
  }

  final TaskRepo _taskRepo;
  Future<void> _GetAllTasks(
    GetAllTasks event,
    Emitter<GetAllTasksState> emit,
  ) async {
    emit(GetAllTasksLoading());
    try {
      final tasks = await _taskRepo.getAllTasks();
      emit(GetAllTasksSuccess(
        allTasks: tasks,
        selectedType: event.type,
      ));
    } catch (_) {
      emit(GetAllTasksFailed(error: 'tasks.loadError'));
    }
  }
}
