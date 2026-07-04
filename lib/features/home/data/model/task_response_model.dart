import 'task_model.dart';

class TaskResponseModel {
  final List<TaskModel> data;

  const TaskResponseModel({
    required this.data,
  });

  factory TaskResponseModel.fromJson(Map<String, dynamic> json) {
    return TaskResponseModel(
      data: (json['data'] as List).map((e) => TaskModel.fromJson(e)).toList(),
    );
  }
}
