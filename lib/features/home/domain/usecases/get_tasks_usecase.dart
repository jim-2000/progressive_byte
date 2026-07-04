import 'package:progressive_byte/features/home/domain/entities/task_entity.dart';
import 'package:progressive_byte/features/home/domain/repositories/task_repository.dart';

class GetTasksUsecase {
  final TaskRepository _repository;
  GetTasksUsecase(this._repository);

  Future<List<TaskEntity>> call() => _repository.getTasks();
}
