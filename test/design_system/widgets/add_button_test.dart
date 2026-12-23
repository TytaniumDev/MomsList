import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';

import '../../helpers/helpers.dart';

void main() {
  group(AddButton, () {
    Future<void> pump(
      WidgetTester tester, {
      VoidCallback? onPressed,
      double textScale = 1,
      Brightness brightness = Brightness.light,
    }) => tester.pumpApp(
      PageScaffold(
        title: 'Notes',
        body: const SizedBox.expand(),
        bottomBar: const SizedBox(height: 60, key: Key('bar')),
        addButton: AddButton(
          tooltip: 'New note',
          onPressed: onPressed ?? () {},
        ),
      ),
      textScale: textScale,
      brightness: brightness,
    );

    testWidgets('sits in the middle, half above the bar', (tester) async {
      await pump(tester);

      expect(
        tester.getCenter(find.byType(AddButton)),
        tester.getRect(find.byKey(const Key('bar'))).topCenter,
      );
    });

    testWidgets('is light blue in both themes', (tester) async {
      for (final brightness in Brightness.values) {
        await pump(tester, brightness: brightness);

        final button = tester.widget<FloatingActionButton>(
          find.byType(FloatingActionButton),
        );
        expect(button.backgroundColor, AppColors.light.brandLight);
        expect(button.foregroundColor, AppColors.light.brand);
      }
    });

    testWidgets('calls onPressed when tapped', (tester) async {
      var presses = 0;
      await pump(tester, onPressed: () => presses++);

      await tester.tap(find.byTooltip('New note'));

      expect(presses, 1);
    });

    testWidgets("stays put when a dialog's keyboard opens", (tester) async {
      await pump(tester);
      final before = tester.getCenter(find.byType(AddButton));

      tester.view.viewInsets = const FakeViewPadding(bottom: 900);
      await tester.pumpAndSettle();

      expect(tester.getCenter(find.byType(AddButton)), before);
    });

    for (final MapEntry(key: name, value: scale)
        in textScalesUnderTest.entries) {
      testWidgets('meets accessibility guidelines at $name text size', (
        tester,
      ) async {
        await pump(tester, textScale: scale);

        await tester.expectAccessibilityGuidelines();
      });
    }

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
