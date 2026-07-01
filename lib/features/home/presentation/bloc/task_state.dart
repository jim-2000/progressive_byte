abstract class TaskState {}

class TaskLoading extends TaskState {}

class TaskInitial extends TaskState {
  final List<dynamic> todos;

  TaskInitial({this.todos = const []});

  TaskLoading copyWith({List<dynamic>? todos}) {
    return TaskLoading();
  }
}
