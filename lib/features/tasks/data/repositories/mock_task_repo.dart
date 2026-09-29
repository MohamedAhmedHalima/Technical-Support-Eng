import '../../../../mock/task_mock.dart';
import '../models/task_model.dart';
import 'task_repo.dart';

class MockTaskRepo implements TaskRepo {
  @override
  Future<List<TaskModel>> getAllTasks() async =>
      taskMock.map(TaskModel.fromMap).toList();
}
