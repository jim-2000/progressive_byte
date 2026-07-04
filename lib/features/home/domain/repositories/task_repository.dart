import 'package:progressive_byte/features/home/domain/entities/task_entity.dart';

abstract class TaskRepository {
  Future<List<TaskEntity>> getTasks();
  Future<TaskEntity> updateTask(String taskId, bool isCompleted);
  Future<void> syncPendingTasks();
  bool get hasPendingSync;
}
