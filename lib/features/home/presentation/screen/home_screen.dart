import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:progressive_byte/components/app_bar.dart';
import 'package:progressive_byte/features/home/presentation/bloc/task_bloc.dart';
import 'package:progressive_byte/features/home/presentation/bloc/task_event.dart';
import 'package:progressive_byte/features/home/presentation/bloc/task_state.dart';
import 'package:progressive_byte/features/home/presentation/widgets/progress_card.dart';
import 'package:progressive_byte/features/home/presentation/widgets/task_card.dart';
import 'package:progressive_byte/features/home/presentation/widgets/task_filter_chips.dart';
import 'package:progressive_byte/shared/theme/app_dimens.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'My tasks',
        subtitle: DateFormat('EEEE, d MMM').format(DateTime.now()),
      ),
      body: BlocBuilder<TaskBloc, TaskState>(
        builder: (context, state) {
          if (state is TaskLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is TaskError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.wifi_off_rounded, size: 48, color: Colors.grey),
                    const SizedBox(height: AppSpacing.md),
                    Text(state.message, textAlign: TextAlign.center),
                    const SizedBox(height: AppSpacing.md),
                    ElevatedButton(
                      onPressed: () => context.read<TaskBloc>().add(TaskRefreshRequested()),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          }

          if (state is TaskLoaded) {
            return RefreshIndicator(
              onRefresh: () async {
                context.read<TaskBloc>().add(TaskSyncRequested());
                context.read<TaskBloc>().add(TaskRefreshRequested());
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: AppSpacing.md),
                    if (state.hasPendingSync) _SyncBanner(isSyncing: state.isSyncing),
                    ProgressCard(todos: state.tasks),
                    const SizedBox(height: AppSpacing.md),
                    const TaskFilterChips(),
                    const SizedBox(height: AppSpacing.md),
                    Expanded(
                      child: ListView.separated(
                        itemCount: state.filteredTasks.length,
                        separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.sm),
                        padding: const EdgeInsets.only(bottom: AppSpacing.md),
                        itemBuilder: (_, i) {
                          final task = state.filteredTasks[i];
                          return TaskCard(
                            todo: task,
                            onToggle: () => context.read<TaskBloc>().add(TaskToggled(taskId: task.id, isCompleted: !task.isCompleted)),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class _SyncBanner extends StatelessWidget {
  final bool isSyncing;
  const _SyncBanner({required this.isSyncing});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
      decoration: BoxDecoration(
        color: Colors.orange.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: Colors.orange.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          if (isSyncing)
            const SizedBox(
              width: 14,
              height: 14,
              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.orange),
            )
          else
            const Icon(Icons.cloud_off_outlined, size: 14, color: Colors.orange),
          const SizedBox(width: AppSpacing.sm),
          Text(
            isSyncing ? 'Syncing changes...' : 'Changes saved offline',
            style: const TextStyle(color: Colors.orange, fontSize: 12, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
