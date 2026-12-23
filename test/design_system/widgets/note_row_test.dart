import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';

import '../../helpers/helpers.dart';

void main() {
  group(NoteRow, () {
    Future<void> pump(
      WidgetTester tester, {
      VoidCallback? onTap,
      Brightness brightness = Brightness.light,
    }) => tester.pumpApp(
      Scaffold(
        body: Column(
          children: [
            NoteRow(
              icon: Icons.checklist,
              name: 'Packing',
              detail: '3 to do',
              onTap: onTap ?? () {},
            ),
          ],
        ),
      ),
      brightness: brightness,
    );

    testWidgets('shows the icon, name, detail and a › to open it', (
      tester,
    ) async {
      await pump(tester);

      expect(find.byIcon(Icons.checklist), findsOneWidget);
      expect(find.text('Packing'), findsOneWidget);
      expect(find.text('3 to do'), findsOneWidget);
      expect(find.byIcon(Icons.chevron_right), findsOneWidget);
      expect(
        tester.getSemantics(find.byType(NoteRow)),
        isSemantics(isButton: true, hasTapAction: true),
      );
    });

    testWidgets('calls onTap when tapped', (tester) async {
      var taps = 0;
      await pump(tester, onTap: () => taps++);

      await tester.tap(find.text('Packing'));

      expect(taps, 1);
    });

    for (final MapEntry(key: theme, value: brightness)
        in brightnessesUnderTest.entries) {
      testWidgets('meets accessibility guidelines in the $theme theme', (
        tester,
      ) async {
        await pump(tester, brightness: brightness);

        await tester.expectAccessibilityGuidelines();
      });
    }
  });
}
