import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';

import '../../helpers/helpers.dart';

void main() {
  group(ChoiceGrid, () {
    // Short, since every letter is a wide square in the test font.
    const labels = ['Peas', 'Fish', 'Milk'];

    Future<void> pump(
      WidgetTester tester, {
      int? selected,
      ValueChanged<int?>? onSelected,
      double textScale = 1,
      Brightness brightness = Brightness.light,
    }) => tester.pumpApp(
      Scaffold(
        body: SizedBox(
          width: 300,
          child: ChoiceGrid(
            labels: labels,
            selected: selected,
            onSelected: onSelected ?? (_) {},
          ),
        ),
      ),
      textScale: textScale,
      brightness: brightness,
    );

    testWidgets('puts two buttons on a row', (tester) async {
      await pump(tester);

      final peas = tester.getTopLeft(find.text('Peas'));
      final fish = tester.getTopLeft(find.text('Fish'));
      final milk = tester.getTopLeft(find.text('Milk'));
      expect(fish.dy, peas.dy);
      expect(fish.dx, greaterThan(peas.dx));
      expect(milk.dy, greaterThan(peas.dy));
    });

    testWidgets('stacks one to a row at large text sizes', (tester) async {
      await pump(tester, textScale: 2);

      final peas = tester.getTopLeft(find.text('Peas'));
      final fish = tester.getTopLeft(find.text('Fish'));
      expect(fish.dx, peas.dx);
      expect(fish.dy, greaterThan(peas.dy));
    });

    testWidgets('marks the selected one with a check', (tester) async {
      await pump(tester, selected: 1);

      expect(find.byIcon(Icons.check), findsOneWidget);
      expect(
        tester.getSemantics(find.text('Fish')),
        isSemantics(isSelected: true, hasSelectedState: true),
      );
    });

    testWidgets('selects a button, and clears it when tapped again', (
      tester,
    ) async {
      final picked = <int?>[];
      await pump(tester, selected: 1, onSelected: picked.add);

      await tester.tap(find.text('Milk'));
      await tester.tap(find.text('Fish'));

      expect(picked, [2, null]);
    });

    for (final MapEntry(key: theme, value: brightness)
        in brightnessesUnderTest.entries) {
      testWidgets('meets accessibility guidelines in the $theme theme', (
        tester,
      ) async {
        await pump(tester, selected: 0, brightness: brightness);

        await tester.expectAccessibilityGuidelines();
      });
    }
  });
}
