import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hello_flutter_lab1/screens/task_list_screen.dart';

void main() {
  group('TaskListScreen Widget Tests', () {
    testWidgets('Empty State: displays "No tasks yet. Add one!"', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(home: TaskListScreen()),
        ),
      );

      expect(find.text('No tasks yet. Add one!'), findsOneWidget);
    });

    testWidgets('Add Task: enter text -> tap add -> verify UI updates', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(home: TaskListScreen()),
        ),
      );

      // Enter text
      await tester.enterText(find.byType(TextField), 'Buy Milk');
      // Tap Add button
      await tester.tap(find.text('Add'));
      // Rebuild the widget
      await tester.pump();

      // Verify task appears
      expect(find.text('Buy Milk'), findsOneWidget);
    });

    testWidgets('Multiple Tasks: add two tasks -> verify both visible', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(home: TaskListScreen()),
        ),
      );

      // Add first task
      await tester.enterText(find.byType(TextField), 'Task 1');
      await tester.tap(find.text('Add'));
      await tester.pump();

      // Add second task
      await tester.enterText(find.byType(TextField), 'Task 2');
      await tester.tap(find.text('Add'));
      await tester.pump();

      // Verify both tasks appear
      expect(find.text('Task 1'), findsOneWidget);
      expect(find.text('Task 2'), findsOneWidget);
    });
  });
}
