import 'package:app1_profile_card/data/profile.dart';
import 'package:app1_profile_card/main.dart';
import 'package:app1_profile_card/screens/profile_page.dart';
import 'package:app1_profile_card/widgets/profile_banner.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('shows every required detail', (tester) async {
    await tester.pumpWidget(const DigitalIdApp());

    for (final expected in [
      myProfile.initials,
      myProfile.name,
      myProfile.matricNo,
      myProfile.department,
      '${myProfile.level} Level',
      myProfile.bio,
      for (final contact in myProfile.contacts) contact.value,
    ]) {
      expect(find.text(expected), findsOneWidget);
    }
  });

  testWidgets('the switch moves between light and dark', (tester) async {
    await tester.pumpWidget(const DigitalIdApp());
    Brightness brightness() =>
        Theme.of(tester.element(find.byType(ProfilePage))).brightness;

    expect(brightness(), Brightness.light);
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(brightness(), Brightness.dark);
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(brightness(), Brightness.light);
  });

  testWidgets('the banner fills the width of a phone', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const DigitalIdApp());
    final strip = find.descendant(
      of: find.byType(ProfileBanner),
      matching: find.byType(ColoredBox),
    );
    expect(tester.getSize(strip.first).width, 390);
  });

  for (final (size, textScale) in const [
    (Size(320, 568), 1.0),
    (Size(320, 568), 2.0),
    (Size(844, 390), 1.0),
    (Size(1280, 800), 1.0),
  ]) {
    testWidgets('fits $size at ${textScale}x text', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = size;
      tester.platformDispatcher.textScaleFactorTestValue = textScale;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);

      await tester.pumpWidget(const DigitalIdApp());
      expect(tester.takeException(), isNull);
    });
  }
}
