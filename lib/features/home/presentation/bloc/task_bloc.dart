import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:progressive_byte/core/services/connectivity_service.dart';
import 'package:progressive_byte/features/home/domain/entities/task_entity.dart';
import 'package:progressive_byte/features/home/domain/usecases/get_tasks_usecase.dart';
import 'package:progressive_byte/features/home/domain/usecases/sync_tasks_usecase.dart';
import 'package:progressive_byte/features/home/domain/usecases/update_task_usecase.dart';
import 'package:progressive_byte/features/home/presentation/bloc/task_event.dart';
import 'package:progressive_byte/features/home/presentation/bloc/task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final GetTasksUsecase _getTasksUsecase;
  final UpdateTaskUsecase _updateTaskUsecase;
  final SyncTasksUsecase _syncTasksUsecase;
  final ConnectivityService _connectivityService;

  StreamSubscription<bool>? _connectivitySub;

  TaskBloc(
    this._getTasksUsecase,
    this._updateTaskUsecase,
    this._syncTasksUsecase,
    this._connectivityService,
  ) : super(TaskLoading()) {
    on<TaskStartedEvent>(_onTaskStarted);
    on<TaskRefreshRequested>(_onTaskRefreshRequested);
    on<TaskToggled>(_onTaskToggled);
    on<TaskFilterChanged>(_onTaskFilterChanged);
    on<TaskSyncRequested>(_onTaskSyncRequested);

    // Auto-sync when device comes back online
    _connectivitySub = _connectivityService.onConnectivityChanged.listen((isOnline) {
      if (isOnline) add(TaskSyncRequested());
    });
  }

  Future<void> _onTaskStarted(TaskStartedEvent event, Emitter<TaskState> emit) async {
    emit(TaskLoading());
    // Sync any offline changes before loading fresh data
    try {
      final isOnline = await _connectivityService.isConnected;
      if (isOnline) await _syncTasksUsecase();
    } catch (_) {}
    await _loadTasks(emit);
  }

  Future<void> _onTaskRefreshRequested(TaskRefreshRequested event, Emitter<TaskState> emit) async {
    await _loadTasks(emit);
  }

  Future<void> _loadTasks(Emitter<TaskState> emit) async {
    try {
      final tasks = await _getTasksUsecase();
      final hasPending = tasks.any((t) => t.isPendingSync);
      final current = state;
      final filter = current is TaskLoaded ? current.filter : TaskFilter.all;
      emit(TaskLoaded(tasks: tasks, filter: filter, hasPendingSync: hasPending));
    } catch (e) {
      emit(TaskError(e.toString().replaceFirst('Exception: ', '')));
    }
  }

  Future<void> _onTaskToggled(TaskToggled event, Emitter<TaskState> emit) async {
    final current = state;
    if (current is! TaskLoaded) return;

    final updatedTasks = current.tasks.map((t) {
      if (t.id != event.taskId) return t;
      return t.copyWith(status: event.isCompleted ? TaskStatus.completed : TaskStatus.pending);
    }).toList();
    emit(current.copyWith(tasks: updatedTasks));

    final updated = await _updateTaskUsecase(event.taskId, event.isCompleted);
    final newTasks = updatedTasks.map((t) => t.id == event.taskId ? updated : t).toList();
    final hasPending = newTasks.any((t) => t.isPendingSync);
    emit(current.copyWith(tasks: newTasks, hasPendingSync: hasPending));
  }

  void _onTaskFilterChanged(TaskFilterChanged event, Emitter<TaskState> emit) {
    if (state is TaskLoaded) {
      emit((state as TaskLoaded).copyWith(filter: event.filter));
    }
  }

  Future<void> _onTaskSyncRequested(TaskSyncRequested event, Emitter<TaskState> emit) async {
    final current = state;
    if (current is! TaskLoaded || !current.hasPendingSync) return;

    emit(current.copyWith(isSyncing: true));
    try {
      await _syncTasksUsecase();
      await _loadTasks(emit);
    } catch (_) {
      emit(current.copyWith(isSyncing: false));
    }
  }

  @override
  Future<void> close() {
    _connectivitySub?.cancel();
    return super.close();
  }
}
