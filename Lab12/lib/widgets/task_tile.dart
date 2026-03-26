import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task.dart';
import '../providers/task_provider.dart';

class TaskTile extends StatelessWidget {
  final Task task;

  const TaskTile({required this.task, super.key});

  @override
  Widget build(BuildContext context) {
    // Using context.read because we don't want to listen to the whole provider here
    // The parent already rebuilds when the list changes, but individual toggles 
    // can be handled more efficiently if needed. 
    // However, the lab asks to extract it.
    final provider = context.read<TaskProvider>();

    return ListTile(
      title: Text(
        task.title,
        style: TextStyle(
          decoration: task.isCompleted ? TextDecoration.lineThrough : TextDecoration.none,
        ),
      ),
      trailing: Checkbox(
        value: task.isCompleted,
        onChanged: (value) => provider.toggleTask(task.id),
      ),
      onLongPress: () => provider.deleteTask(task.id),
    );
  }
}
