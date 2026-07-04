import 'package:progressive_byte/features/home/data/datasources/task_local_data_source.dart';
import 'package:progressive_byte/features/home/data/datasources/task_remote_data_source.dart';
import 'package:progressive_byte/features/home/data/model/task_model.dart';
import 'package:progressive_byte/features/home/domain/entities/task_entity.dart';
import 'package:progressive_byte/features/home/domain/repositories/task_repository.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskRemoteDataSource _remote;
  final TaskLocalDataSource _local;

  TaskRepositoryImpl({required TaskRemoteDataSource remote, required TaskLocalDataSource local})
      : _remote = remote,
        _local = local;

  @override
  Future<List<TaskEntity>> getTasks() async {
    try {
      final tasks = await _remote.getTasks();
      // Apply any locally-pending changes on top of fresh API data
      final pending = _local.getPendingUpdates();
      final pendingMap = {for (final e in pending) e['todo_id'] as String: e['is_completed'] as bool};
      final merged = tasks.map((t) {
        if (!pendingMap.containsKey(t.id)) return t;
        return TaskModel(
          id: t.id,
          title: t.title,
          description: t.description,
          dueTime: t.dueTime,
          status: pendingMap[t.id]! ? TaskStatus.completed : TaskStatus.pending,
          isPendingSync: true,
        );
      }).toList();
      await _local.cacheTasks(merged);
      return merged;
    } catch (_) {
      final cached = _local.getCachedTasks();
      if (cached != null) return cached;
      rethrow;
    }
  }

  @override
  Future<TaskEntity> updateTask(String taskId, bool isCompleted) async {
    try {
      final updated = await _remote.updateTask(taskId, isCompleted);
      await _local.removePendingUpdate(taskId);
      await _local.updateCachedTask(taskId, isCompleted);
      return updated;
    } catch (_) {
      // Offline — persist locally and queue for later sync
      await _local.updateCachedTask(taskId, isCompleted, isPendingSync: true);
      await _local.addPendingUpdate(taskId, isCompleted);
      final cached = _local.getCachedTasks();
      final task = cached?.firstWhere((t) => t.id == taskId,
          orElse: () => throw Exception('Task not found in cache'));
      if (task != null) return task;
      throw Exception('Task not found');
    }
  }

  @override
  Future<void> syncPendingTasks() async {
    final pending = _local.getPendingUpdates();
    if (pending.isEmpty) return;
    await _remote.syncTasks(pending);
    await _local.clearPendingUpdates();
  }

  @override
  bool get hasPendingSync => _local.getPendingUpdates().isNotEmpty;
}
