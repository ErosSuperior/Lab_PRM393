import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hello_flutter_lab1/screens/task_list_screen.dart';

void main() {
  testWidgets('Integration: Add -> Edit -> Save -> Verify updated title in list', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(home: TaskListScreen()),
      ),
    );

    // 1. Add "Original title"
    await tester.enterText(find.byType(TextField), 'Original title');
    await tester.tap(find.text('Add'));
    await tester.pump();
    expect(find.text('Original title'), findsOneWidget);

    // 2. Tap task -> open detail
    await tester.tap(find.text('Original title'));
    await tester.pumpAndSettle();
    expect(find.text('Task Detail'), findsOneWidget);

    // 3. Edit -> "Updated title"
    final detailField = find.byKey(const Key('detailTitleField'));
    await tester.enterText(detailField, 'Updated title');
    
    // 4. Save
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    // 5. Verify updated title appears in list
    expect(find.text('Updated title'), findsOneWidget);
    expect(find.text('Original title'), findsNothing);
  });
}
