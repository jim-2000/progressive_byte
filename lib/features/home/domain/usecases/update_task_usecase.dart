import 'package:progressive_byte/features/home/domain/entities/task_entity.dart';
import 'package:progressive_byte/features/home/domain/repositories/task_repository.dart';

class UpdateTaskUsecase {
  final TaskRepository _repository;
  UpdateTaskUsecase(this._repository);

  Future<TaskEntity> call(String taskId, bool isCompleted) =>
      _repository.updateTask(taskId, isCompleted);
}
