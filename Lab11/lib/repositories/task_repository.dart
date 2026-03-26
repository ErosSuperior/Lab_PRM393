import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/task.dart';

class TaskRepository extends StateNotifier<List<Task>> {
  TaskRepository() : super([]);

  void addTask(Task task) {
    state = [...state, task];
  }

  void deleteTask(String id) {
    state = state.where((task) => task.id != id).toList();
  }

  void updateTask(Task updatedTask) {
    state = [
      for (final task in state)
        if (task.id == updatedTask.id) updatedTask else task,
    ];
  }

  void toggleTask(String id) {
    state = [
      for (final task in state)
        if (task.id == id) task.toggle() else task,
    ];
  }
}

final taskRepositoryProvider = StateNotifierProvider<TaskRepository, List<Task>>((ref) {
  return TaskRepository();
});
