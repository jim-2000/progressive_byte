enum TaskStatus { pending, completed }

enum TaskFilter { all, pending, completed }

class TaskEntity {
  final String id;
  final String title;
  final String description;
  final String dueTime;
  final TaskStatus status;
  final bool isPendingSync;

  const TaskEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.dueTime,
    required this.status,
    this.isPendingSync = false,
  });

  bool get isCompleted => status == TaskStatus.completed;

  TaskEntity copyWith({TaskStatus? status, bool? isPendingSync}) {
    return TaskEntity(
      id: id,
      title: title,
      description: description,
      dueTime: dueTime,
      status: status ?? this.status,
      isPendingSync: isPendingSync ?? this.isPendingSync,
    );
  }
}
