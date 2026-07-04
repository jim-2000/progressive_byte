import 'package:intl/intl.dart';
import 'package:progressive_byte/features/home/domain/entities/task_entity.dart';

class TaskModel extends TaskEntity {
  const TaskModel({
    required super.id,
    required super.title,
    required super.description,
    required super.dueTime,
    required super.status,
    super.isPendingSync,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    final dueAt = json['due_at'] as String?;
    String dueTime = '';
    if (dueAt != null) {
      final dt = DateTime.tryParse(dueAt);
      dueTime = dt != null ? DateFormat('h:mm a').format(dt.toLocal()) : dueAt;
    }
    return TaskModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String? ?? '',
      dueTime: dueTime,
      status: (json['is_completed'] as bool? ?? false) ? TaskStatus.completed : TaskStatus.pending,
      isPendingSync: json['_pending_sync'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toCacheJson() => {
        'id': id,
        'title': title,
        'description': description,
        'due_at': dueTime,
        'is_completed': isCompleted,
        '_pending_sync': isPendingSync,
      };
}
