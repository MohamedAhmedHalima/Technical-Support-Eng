import '../../../../core/config/app_config.dart';
import 'api_task_repo.dart';
import 'mock_task_repo.dart';
import 'task_repo.dart';

class TaskRepoFactory {
  const TaskRepoFactory._();

  static TaskRepo create() =>
      AppConfig.useMockData ? MockTaskRepo() : ApiTaskRepo();
}
