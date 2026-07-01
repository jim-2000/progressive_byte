enum TaskStatus { pending, completed }

class TaskEntity {
  final String id;
  final String title;
  final String description;
  final String dueTime;
  final TaskStatus status;

  const TaskEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.dueTime,
    required this.status,
  });

  bool get isCompleted => status == TaskStatus.completed;

  TaskEntity copyWith({TaskStatus? status}) {
    return TaskEntity(id: id, title: title, description: description, dueTime: dueTime, status: status ?? this.status);
  }
}
