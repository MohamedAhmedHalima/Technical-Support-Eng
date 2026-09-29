import '../models/task_model.dart';
import 'task_repo.dart';

class ApiTaskRepo implements TaskRepo {
  @override
  Future<List<TaskModel>> getAllTasks() {
    throw UnimplementedError('Tasks API endpoint has not been connected yet.');
  }
}
