import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:progressive_byte/components/app_bar.dart';
import 'package:progressive_byte/features/home/domain/entities/task_entity.dart';
import 'package:progressive_byte/features/home/presentation/widgets/progress_card.dart';
import 'package:progressive_byte/features/home/presentation/widgets/task_card.dart';
import 'package:progressive_byte/features/home/presentation/widgets/task_filter_chips.dart';
import 'package:progressive_byte/shared/theme/app_dimens.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final List<TaskEntity> _tasks;

  @override
  void initState() {
    super.initState();
    _tasks = [
      const TaskEntity(id: '1', title: 'Take inventory count', description: 'Count shelf stock and storage stock', dueTime: '9:30 AM', status: TaskStatus.completed),
      const TaskEntity(id: '2', title: 'Visit branch manager', description: 'Collect signed documents', dueTime: '10:00 AM', status: TaskStatus.pending),
      const TaskEntity(id: '3', title: 'Verify delivery shipment', description: 'Check items against the manifest', dueTime: '11:30 AM', status: TaskStatus.pending),
      const TaskEntity(id: '4', title: 'Update store display', description: 'Arrange promotional materials', dueTime: '2:00 PM', status: TaskStatus.pending),
      const TaskEntity(id: '5', title: 'Submit daily report', description: 'Log visit summary and photos', dueTime: '5:00 PM', status: TaskStatus.completed),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'My tasks', subtitle: DateFormat('EEEE, d MMM').format(DateTime.now())),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: AppSpacing.md),
            ProgressCard(todos: _tasks),
            const SizedBox(height: AppSpacing.md),
            TaskFilterChips(),
            const SizedBox(height: AppSpacing.md),
            Expanded(
              child: ListView.separated(
                itemCount: _tasks.length,
                separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.sm),
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                itemBuilder: (_, i) {
                  return TaskCard(
                    todo: _tasks[i],
                    onToggle: () {},
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
