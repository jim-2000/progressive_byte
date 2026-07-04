import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:progressive_byte/features/home/domain/entities/task_entity.dart';
import 'package:progressive_byte/features/home/presentation/bloc/task_bloc.dart';
import 'package:progressive_byte/features/home/presentation/bloc/task_event.dart';
import 'package:progressive_byte/features/home/presentation/bloc/task_state.dart';
import 'package:progressive_byte/shared/theme/app_colors.dart';
import 'package:progressive_byte/shared/theme/app_dimens.dart';

class TaskFilterChips extends StatelessWidget {
  const TaskFilterChips({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TaskBloc, TaskState>(
      buildWhen: (prev, curr) =>
          curr is TaskLoaded && (prev is! TaskLoaded || prev.filter != curr.filter),
      builder: (context, state) {
        final current = state is TaskLoaded ? state.filter : TaskFilter.all;
        return Row(
          children: [
            _Chip(
              label: 'All',
              selected: current == TaskFilter.all,
              onTap: () => context.read<TaskBloc>().add(TaskFilterChanged(TaskFilter.all)),
            ),
            const SizedBox(width: AppSpacing.sm),
            _Chip(
              label: 'Pending',
              selected: current == TaskFilter.pending,
              onTap: () => context.read<TaskBloc>().add(TaskFilterChanged(TaskFilter.pending)),
            ),
            const SizedBox(width: AppSpacing.sm),
            _Chip(
              label: 'Completed',
              selected: current == TaskFilter.completed,
              onTap: () => context.read<TaskBloc>().add(TaskFilterChanged(TaskFilter.completed)),
            ),
          ],
        );
      },
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _Chip({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
        decoration: BoxDecoration(
          color: selected ? BrandColors.primary : Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          border: selected ? null : Border.all(color: Theme.of(context).dividerColor),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
                fontSize: 13,
                color: isLight
                    ? (selected ? Colors.white : LightColors.grey)
                    : (selected ? Colors.black : DarkColors.grey),
              ),
        ),
      ),
    );
  }
}
