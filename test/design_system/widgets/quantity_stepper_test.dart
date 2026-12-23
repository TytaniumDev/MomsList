import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';

import '../../helpers/helpers.dart';

void main() {
  group(QuantityStepper, () {
    Future<void> pump(
      WidgetTester tester, {
      required int value,
      ValueChanged<int>? onChanged,
      Brightness brightness = Brightness.light,
    }) => tester.pumpApp(
      Scaffold(
        body: Center(
          child: QuantityStepper(
            value: value,
            onChanged: onChanged ?? (_) {},
            decreaseLabel: 'One less',
            increaseLabel: 'One more',
            max: 3,
          ),
        ),
      ),
      brightness: brightness,
    );

    testWidgets('steps the number down and up', (tester) async {
      final values = <int>[];
      await pump(tester, value: 2, onChanged: values.add);

      expect(find.text('2'), findsOneWidget);
      await tester.tap(find.byTooltip('One less'));
      await tester.tap(find.byTooltip('One more'));

      expect(values, [1, 3]);
    });

    testWidgets('stops at the lowest and highest numbers', (tester) async {
      final values = <int>[];
      await pump(tester, value: 1, onChanged: values.add);
      await tester.tap(find.byTooltip('One less'));
      await pump(tester, value: 3, onChanged: values.add);
      await tester.tap(find.byTooltip('One more'));

      expect(values, isEmpty);
    });

    for (final MapEntry(key: theme, value: brightness)
        in brightnessesUnderTest.entries) {
      testWidgets('meets accessibility guidelines in the $theme theme', (
        tester,
      ) async {
        await pump(tester, value: 2, brightness: brightness);

        await tester.expectAccessibilityGuidelines();
      });
    }
  });
}
