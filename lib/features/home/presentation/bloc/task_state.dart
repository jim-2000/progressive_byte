import 'package:progressive_byte/features/home/domain/entities/task_entity.dart';

abstract class TaskState {}

class TaskLoading extends TaskState {}

class TaskLoaded extends TaskState {
  final List<TaskEntity> tasks;
  final TaskFilter filter;
  final bool hasPendingSync;
  final bool isSyncing;

  TaskLoaded({
    required this.tasks,
    this.filter = TaskFilter.all,
    this.hasPendingSync = false,
    this.isSyncing = false,
  });

  List<TaskEntity> get filteredTasks {
    switch (filter) {
      case TaskFilter.all:
        return tasks;
      case TaskFilter.pending:
        return tasks.where((t) => !t.isCompleted).toList();
      case TaskFilter.completed:
        return tasks.where((t) => t.isCompleted).toList();
    }
  }

  TaskLoaded copyWith({
    List<TaskEntity>? tasks,
    TaskFilter? filter,
    bool? hasPendingSync,
    bool? isSyncing,
  }) {
    return TaskLoaded(
      tasks: tasks ?? this.tasks,
      filter: filter ?? this.filter,
      hasPendingSync: hasPendingSync ?? this.hasPendingSync,
      isSyncing: isSyncing ?? this.isSyncing,
    );
  }
}

class TaskError extends TaskState {
  final String message;
  TaskError(this.message);
}
