import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';

import '../../helpers/helpers.dart';

void main() {
  group(SettingRow, () {
    Future<void> pump(
      WidgetTester tester,
      SettingRow row, {
      Brightness brightness = Brightness.light,
    }) => tester.pumpApp(
      Scaffold(body: Column(children: [row])),
      brightness: brightness,
    );

    testWidgets('shows the label and detail', (tester) async {
      await pump(
        tester,
        const SettingRow(label: 'App version', detail: '0.1.0 (1)'),
      );

      expect(find.text('App version'), findsOneWidget);
      expect(find.text('0.1.0 (1)'), findsOneWidget);
      expect(find.byType(Icon), findsNothing);
      expect(
        tester.getSemantics(find.byType(SettingRow)),
        isNot(isSemantics(isButton: true)),
      );
    });

    testWidgets('is a button with an icon when it has onTap', (tester) async {
      var taps = 0;
      await pump(
        tester,
        SettingRow(label: 'Sign out', icon: Icons.logout, onTap: () => taps++),
      );

      await tester.tap(find.text('Sign out'));

      expect(taps, 1);
      expect(find.byIcon(Icons.logout), findsOneWidget);
      expect(
        tester.getSemantics(find.byType(SettingRow)),
        isSemantics(isButton: true, hasTapAction: true, label: 'Sign out'),
      );
    });

    testWidgets('grows its icon with the text size', (tester) async {
      await tester.pumpApp(
        Scaffold(
          body: Column(
            children: [
              SettingRow(label: 'Sign out', icon: Icons.logout, onTap: () {}),
            ],
          ),
        ),
        textScale: 2,
      );

      expect(tester.getSize(find.byIcon(Icons.logout)).width, 40);
    });

    for (final MapEntry(key: theme, value: brightness)
        in brightnessesUnderTest.entries) {
      testWidgets('meets accessibility guidelines in the $theme theme', (
        tester,
      ) async {
        await pump(
          tester,
          SettingRow(
            label: 'Signed in as Mom',
            detail: 'mom@example.com',
            icon: Icons.logout,
            onTap: () {},
          ),
          brightness: brightness,
        );

        await tester.expectAccessibilityGuidelines();
      });
    }
  });
}
