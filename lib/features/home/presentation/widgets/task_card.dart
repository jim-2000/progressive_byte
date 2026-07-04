import 'package:flutter/material.dart';
import 'package:progressive_byte/features/home/domain/entities/task_entity.dart';
import 'package:progressive_byte/shared/theme/app_colors.dart';
import 'package:progressive_byte/shared/theme/app_dimens.dart';
import 'package:progressive_byte/shared/theme/status_pill.dart';

class TaskCard extends StatelessWidget {
  final TaskEntity todo;
  final VoidCallback onToggle;

  const TaskCard({super.key, required this.todo, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    return GestureDetector(
      onTap: onToggle,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          color: todo.isCompleted ? (isLight ? LightColors.selectedCard : DarkColors.selectedCard) : (isLight ? LightColors.card : DarkColors.card),
          border: Border.all(
            color: isLight ? LightColors.border : DarkColors.border,
            width: 1.5,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: onToggle,
              child: Container(
                padding: const EdgeInsets.all(6),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: todo.isCompleted ? (isLight ? LightColors.success : DarkColors.success) : Colors.transparent,
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                  border: todo.isCompleted ? null : Border.all(color: isLight ? LightColors.border : DarkColors.border, width: 1.5),
                ),
                child: todo.isCompleted ? const Icon(Icons.check, color: Colors.white, size: 14) : SizedBox(width: 8, height: 8),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(todo.title, style: Theme.of(context).textTheme.titleMedium?.copyWith(decoration: todo.isCompleted ? TextDecoration.lineThrough : null, decorationColor: Theme.of(context).textTheme.titleMedium?.color)),
                  const SizedBox(height: AppSpacing.xs),
                  Text(todo.description, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: isLight ? LightColors.grey : DarkColors.grey)),
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    children: [
                      Icon(Icons.access_time, size: 13, color: Theme.of(context).textTheme.bodySmall?.color),
                      const SizedBox(width: 4),
                      Text(todo.isCompleted ? 'Done ' : 'Due ', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: isLight ? LightColors.grey : DarkColors.grey, fontWeight: FontWeight.w500)),
                      Text(todo.dueTime, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: isLight ? LightColors.grey : DarkColors.grey, fontWeight: FontWeight.w500)),
                      if (todo.isPendingSync) ...[
                        const SizedBox(width: AppSpacing.xs),
                        const Icon(Icons.cloud_off_outlined, size: 12, color: Colors.orange),
                      ],
                      const SizedBox(width: AppSpacing.sm),
                      StatusPill(
                        todo.isCompleted ? (isLight ? LightColors.success : DarkColors.success) : (isLight ? LightColors.warning : DarkColors.warning),
                        todo.isCompleted ? 'Completed' : 'Pending',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
