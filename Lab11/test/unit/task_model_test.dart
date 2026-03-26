import 'package:flutter_test/flutter_test.dart';
import 'package:hello_flutter_lab1/models/task.dart';

void main() {
  group('Task Model Tests', () {
    test('default completed value should be false', () {
      // Arrange
      final task = Task(id: '1', title: 'Test Task');
      
      // Assert
      expect(task.isCompleted, false);
    });

    test('toggle() switches true <-> false', () {
      // Arrange
      var task = Task(id: '1', title: 'Test Task');
      
      // Act
      task = task.toggle();
      // Assert
      expect(task.isCompleted, true);
      
      // Act
      task = task.toggle();
      // Assert
      expect(task.isCompleted, false);
    });
  });
}
