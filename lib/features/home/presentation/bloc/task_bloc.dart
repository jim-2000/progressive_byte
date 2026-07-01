import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:progressive_byte/features/home/presentation/bloc/task_event.dart';
import 'package:progressive_byte/features/home/presentation/bloc/task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  TaskBloc() : super(TaskLoading()) {
    on<TaskStarted>(_onTaskStarted);
  }

  void _onTaskStarted(TaskStarted event, Emitter<TaskState> emit) {
    emit(TaskInitial());
  }
}
