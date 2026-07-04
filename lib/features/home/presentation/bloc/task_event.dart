import 'package:progressive_byte/features/home/domain/entities/task_entity.dart';

abstract class TaskEvent {}

class TaskStartedEvent extends TaskEvent {}

class TaskRefreshRequested extends TaskEvent {}

class TaskToggled extends TaskEvent {
  final String taskId;
  final bool isCompleted;
  TaskToggled({required this.taskId, required this.isCompleted});
}

class TaskFilterChanged extends TaskEvent {
  final TaskFilter filter;
  TaskFilterChanged(this.filter);
}

class TaskSyncRequested extends TaskEvent {}
