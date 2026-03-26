import 'package:flutter_test/flutter_test.dart';
import 'package:hello_flutter_lab1/models/task.dart';
import 'package:hello_flutter_lab1/repositories/task_repository.dart';

void main() {
  group('Task Repository Tests', () {
    late TaskRepository repository;

    setUp(() {
      repository = TaskRepository();
    });

    test('addTask() adds a task to the list', () {
      // Arrange
      final task = Task(id: '1', title: 'Test Task');
      
      // Act
      repository.addTask(task);
      
      // Assert
      expect(repository.state.length, 1);
      expect(repository.state.first.title, 'Test Task');
    });

    test('deleteTask() removes a task from the list', () {
      // Arrange
      final task = Task(id: '1', title: 'Test Task');
      repository.addTask(task);
      
      // Act
      repository.deleteTask('1');
      
      // Assert
      expect(repository.state.isEmpty, true);
    });

    test('updateTask() modifies an existing task', () {
      // Arrange
      final task = Task(id: '1', title: 'Original Title');
      repository.addTask(task);
      final updatedTask = task.copyWith(title: 'Updated Title');
      
      // Act
      repository.updateTask(updatedTask);
      
      // Assert
      expect(repository.state.first.title, 'Updated Title');
    });
  });
}
