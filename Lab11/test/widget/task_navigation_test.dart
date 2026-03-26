import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hello_flutter_lab1/models/task.dart';
import 'package:hello_flutter_lab1/repositories/task_repository.dart';
import 'package:hello_flutter_lab1/screens/task_list_screen.dart';

void main() {
  testWidgets('Navigation: Tap task -> open detail -> verify detail screen', (tester) async {
    // Seed repository with one task
    final task = Task(id: '1', title: 'Task to Navigate');
    
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          taskRepositoryProvider.overrideWith((ref) {
            final repo = TaskRepository();
            repo.addTask(task);
            return repo;
          }),
        ],
        child: const MaterialApp(home: TaskListScreen()),
      ),
    );

    // Tap the task
    await tester.tap(find.text('Task to Navigate'));
    // Wait for animation to finish
    await tester.pumpAndSettle();

    // Validate AppBar title
    expect(find.text('Task Detail'), findsOneWidget);
    // Validate TextField key
    expect(find.byKey(const Key('detailTitleField')), findsOneWidget);
  });
}
