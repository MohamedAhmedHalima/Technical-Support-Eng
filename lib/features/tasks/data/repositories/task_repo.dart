
import '../models/task_model.dart';

abstract interface class TaskRepo {
  Future<List<TaskModel>> getAllTasks();
}
