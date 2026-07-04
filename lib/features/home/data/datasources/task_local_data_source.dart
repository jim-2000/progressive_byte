import 'dart:convert';

import 'package:progressive_byte/features/home/data/model/task_model.dart';
import 'package:progressive_byte/features/home/domain/entities/task_entity.dart';
import 'package:progressive_byte/service/local_storage_key.dart';
import 'package:progressive_byte/service/local_storage_service.dart';

abstract class TaskLocalDataSource {
  Future<void> cacheTasks(List<TaskModel> tasks);
  List<TaskModel>? getCachedTasks();
  Future<void> updateCachedTask(String taskId, bool isCompleted, {bool isPendingSync});
  Future<void> addPendingUpdate(String taskId, bool isCompleted);
  Future<void> removePendingUpdate(String taskId);
  List<Map<String, dynamic>> getPendingUpdates();
  Future<void> clearPendingUpdates();
}

class TaskLocalDataSourceImpl implements TaskLocalDataSource {
  final LocalStorageService _storage;
  TaskLocalDataSourceImpl(this._storage);

  @override
  Future<void> cacheTasks(List<TaskModel> tasks) async {
    await _storage.setString(
      LocalStorageKey.tasks,
      jsonEncode(tasks.map((t) => t.toCacheJson()).toList()),
    );
  }

  @override
  List<TaskModel>? getCachedTasks() {
    final raw = _storage.getString(LocalStorageKey.tasks);
    if (raw == null) return null;
    return (jsonDecode(raw) as List).map((e) => TaskModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  @override
  Future<void> updateCachedTask(
    String taskId,
    bool isCompleted, {
    bool isPendingSync = false,
  }) async {
    final cached = getCachedTasks();
    if (cached == null) return;
    final updated = cached.map((t) {
      if (t.id != taskId) return t;
      return TaskModel(
        id: t.id,
        title: t.title,
        description: t.description,
        dueTime: t.dueTime,
        status: isCompleted ? TaskStatus.completed : TaskStatus.pending,
        isPendingSync: isPendingSync,
      );
    }).toList();
    await cacheTasks(updated);
  }

  @override
  Future<void> addPendingUpdate(String taskId, bool isCompleted) async {
    final pending = getPendingUpdates();
    pending.removeWhere((e) => e['todo_id'] == taskId);
    pending.add({
      'todo_id': taskId,
      'is_completed': isCompleted,
      'updated_at': DateTime.now().toUtc().toIso8601String(),
    });
    await _storage.setString(LocalStorageKey.pendingTaskUpdates, jsonEncode(pending));
  }

  @override
  Future<void> removePendingUpdate(String taskId) async {
    final pending = getPendingUpdates()..removeWhere((e) => e['todo_id'] == taskId);
    if (pending.isEmpty) {
      await _storage.remove(LocalStorageKey.pendingTaskUpdates);
    } else {
      await _storage.setString(LocalStorageKey.pendingTaskUpdates, jsonEncode(pending));
    }
  }

  @override
  List<Map<String, dynamic>> getPendingUpdates() {
    final raw = _storage.getString(LocalStorageKey.pendingTaskUpdates);
    if (raw == null) return [];
    return (jsonDecode(raw) as List).cast<Map<String, dynamic>>();
  }

  @override
  Future<void> clearPendingUpdates() => _storage.remove(LocalStorageKey.pendingTaskUpdates);
}
