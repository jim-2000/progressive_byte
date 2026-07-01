import 'package:flutter/material.dart';
import 'package:progressive_byte/features/home/domain/entities/task_entity.dart';
import 'package:progressive_byte/shared/theme/app_colors.dart';
import 'package:progressive_byte/shared/theme/app_dimens.dart';

class ProgressCard extends StatelessWidget {
  final List<TaskEntity> todos;

  const ProgressCard({super.key, required this.todos});

  @override
  Widget build(BuildContext context) {
    final done = todos.where((t) => t.isCompleted).length;
    final total = todos.length;
    final progress = total == 0 ? 0.0 : done / total;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Today's progress", style: Theme.of(context).textTheme.titleMedium),
                Text('$done of $total done', style: const TextStyle(color: BrandColors.primary, fontWeight: FontWeight.w600, fontSize: 13)),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.pill),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: BrandColors.primary.withValues(alpha: 0.12),
                valueColor: const AlwaysStoppedAnimation<Color>(BrandColors.primary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
