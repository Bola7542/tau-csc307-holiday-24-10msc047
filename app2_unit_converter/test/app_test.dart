import 'package:app2_unit_converter/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<void> openCgpa(WidgetTester tester) async {
    await tester.pumpWidget(const CampusCalculatorApp());
    await tester.tap(find.text('CGPA'));
    await tester.pumpAndSettle();
  }

  Future<void> addCourse(
    WidgetTester tester,
    String code,
    String units,
    String grade,
  ) async {
    await tester.tap(find.text('Add course'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).at(0), code);
    await tester.enterText(find.byType(TextFormField).at(1), units);
    await tester.tap(
      find.descendant(
        of: find.byWidgetPredicate((widget) => widget is SegmentedButton),
        matching: find.text(grade),
      ),
    );
    await tester.ensureVisible(find.text('Save course'));
    await tester.tap(find.text('Save course'));
    await tester.pumpAndSettle();
  }

  testWidgets('converts while typing and explains bad input', (tester) async {
    await tester.pumpWidget(const CampusCalculatorApp());
    await tester.tap(find.text('Temperature'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '37');
    await tester.pump();
    expect(find.text('98.6 °F'), findsOneWidget);
    expect(find.text('310.15 K'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'warm');
    await tester.pump();
    expect(find.text('Use numbers only, e.g. 12.5'), findsOneWidget);
    expect(find.text('- °F'), findsOneWidget);
  });

  testWidgets('adding and removing courses updates the CGPA', (tester) async {
    await openCgpa(tester);
    await addCourse(tester, 'csc 307', '3', 'A');
    expect(find.text('5.00'), findsOneWidget);
    await addCourse(tester, 'mth 301', '3', 'C');
    expect(find.text('4.00'), findsOneWidget);

    await tester.ensureVisible(find.byTooltip('Remove MTH 301'));
    await tester.tap(find.byTooltip('Remove MTH 301'));
    await tester.pumpAndSettle();
    expect(find.text('MTH 301'), findsNothing);
    expect(find.text('5.00'), findsOneWidget);
  });

  testWidgets('the course form rejects empty and negative input', (
    tester,
  ) async {
    await openCgpa(tester);
    await addCourse(tester, '', '-2', 'A');
    expect(find.text('Enter the course code'), findsOneWidget);
    expect(find.text('Use 1 to 12 units'), findsOneWidget);
  });

  testWidgets('courses are kept when switching tabs', (tester) async {
    await openCgpa(tester);
    await addCourse(tester, 'GST 301', '2', 'B');
    await tester.tap(find.text('Converter'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('CGPA'));
    await tester.pumpAndSettle();
    expect(find.text('GST 301'), findsOneWidget);
  });

  for (final size in const [Size(320, 568), Size(844, 390), Size(1280, 800)]) {
    testWidgets('no overflow at $size', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = size;
      addTearDown(tester.view.reset);
      await openCgpa(tester);
      await addCourse(tester, 'CSC 307', '3', 'A');
      expect(find.text('CSC 307'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
