import 'package:progressive_byte/features/home/domain/repositories/task_repository.dart';

class SyncTasksUsecase {
  final TaskRepository _repository;
  SyncTasksUsecase(this._repository);

  Future<void> call() => _repository.syncPendingTasks();
}
