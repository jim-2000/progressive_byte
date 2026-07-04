import 'package:progressive_byte/core/constants/api_url.dart';
import 'package:progressive_byte/core/network/api_client.dart';
import 'package:progressive_byte/core/utils/logger.dart';
import 'package:progressive_byte/features/home/data/model/task_model.dart';
import 'package:progressive_byte/features/home/data/model/task_response_model.dart';

abstract class TaskRemoteDataSource {
  Future<List<TaskModel>> getTasks();
  Future<TaskModel> updateTask(String taskId, bool isCompleted);
  Future<void> syncTasks(List<Map<String, dynamic>> changes);
}

class TaskRemoteDataSourceImpl implements TaskRemoteDataSource {
  final ApiClient _apiClient;
  TaskRemoteDataSourceImpl(this._apiClient);

  @override
  Future<List<TaskModel>> getTasks() async {
    final response = await _apiClient.get(ApiUrl.todos);
    if (!response.success) throw Exception(response.error);
    return TaskResponseModel.fromJson(response.data as Map<String, dynamic>).data;
  }

  @override
  Future<TaskModel> updateTask(String taskId, bool isCompleted) async {
    final response = await _apiClient.patch(
      '${ApiUrl.todos}/$taskId',
      body: {
        'is_completed': isCompleted,
        'updated_at': DateTime.now().toUtc().toIso8601String(), //2026-06-17T10:15:00Z
      },
    );
    if (!response.success) throw Exception(response.error);
    return TaskModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<void> syncTasks(List<Map<String, dynamic>> changes) async {
    printD('syncTasks: task_id:${changes.map((e) => e['id']).toList()}');
    final response = await _apiClient.post(
      ApiUrl.todosSync,
      body: {'changes': changes},
    );
    if (!response.success) throw Exception(response.error);
  }
}
