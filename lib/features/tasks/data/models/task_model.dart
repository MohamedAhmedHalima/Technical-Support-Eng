enum TaskStatusTone { warning, info }

enum TaskType {
  newTask('tasks.filters.new'),
  active('tasks.filters.active'),
  waiting('tasks.filters.waiting'),
  completed('tasks.filters.completed');

  const TaskType(this.labelKey);

  final String labelKey;

  static TaskType fromValue(String value) => TaskType.values.firstWhere(
        (type) => type.name == value,
        orElse: () => TaskType.newTask,
      );
}

class TaskModel {
  const TaskModel({
    required this.id,
    required this.status,
    required this.clinic,
    required this.branch,
    required this.device,
    required this.problem,
    required this.date,
    required this.time,
    required this.service,
    required this.priority,
    required this.action,
    required this.statusTone,
    required this.type,
  });

  final String id;
  final String status;
  final String clinic;
  final String branch;
  final String device;
  final String problem;
  final String date;
  final String time;
  final String service;
  final String priority;
  final String action;
  final TaskStatusTone statusTone;
  final TaskType type;

  factory TaskModel.fromMap(Map<String, dynamic> map) {
    return TaskModel(
      id: map['id'] as String,
      status: map['status'] as String,
      clinic: map['clinic'] as String,
      branch: map['branch'] as String,
      device: map['device'] as String,
      problem: map['problem'] as String,
      date: map['date'] as String,
      time: map['time'] as String,
      service: map['service'] as String,
      priority: map['priority'] as String,
      action: map['action'] as String,
      statusTone: map['statusTone'] == 'warning'
          ? TaskStatusTone.warning
          : TaskStatusTone.info,
      type: TaskType.fromValue(map['type'] as String),
    );
  }
}
