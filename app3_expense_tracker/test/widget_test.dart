import 'package:app3_expense_tracker/main.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> addExpense(WidgetTester tester) async {
    await tester.tap(find.text('Add transaction'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Title'),
      'Lunch',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Amount'),
      '1500',
    );
    await tester.ensureVisible(find.text('Save transaction'));
    await tester.tap(find.text('Save transaction'));
    await tester.pumpAndSettle();
  }

  testWidgets('add, swipe to delete, then undo', (tester) async {
    await tester.pumpWidget(const ExpenseTrackerApp());
    expect(find.text('No transactions yet'), findsOneWidget);

    await addExpense(tester);
    expect(find.text('Lunch'), findsOneWidget);

    await tester.ensureVisible(find.text('Lunch'));
    await tester.drag(find.text('Lunch'), const Offset(-600, 0));
    await tester.pumpAndSettle();
    expect(find.text('Lunch'), findsNothing);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(find.text('Lunch'), findsOneWidget);
  });

  testWidgets('income filter hides expenses', (tester) async {
    await tester.pumpWidget(const ExpenseTrackerApp());
    await addExpense(tester);
    await tester.tap(
      find.descendant(
        of: find.byWidgetPredicate((w) => w is SegmentedButton),
        matching: find.text('Income'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Lunch'), findsNothing);
    expect(find.text('Nothing matches'), findsOneWidget);
  });

  testWidgets('empty form is not saved', (tester) async {
    await tester.pumpWidget(const ExpenseTrackerApp());
    await tester.tap(find.text('Add transaction'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save transaction'));
    await tester.pumpAndSettle();
    expect(find.text('Enter a title'), findsOneWidget);
    expect(find.text('Enter an amount'), findsOneWidget);
  });

  for (final size in const [Size(320, 568), Size(1280, 800)]) {
    testWidgets('no overflow at ${size.width}x${size.height}', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = size;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(const ExpenseTrackerApp());
      await addExpense(tester);
      expect(tester.takeException(), isNull);
    });
  }
}
