import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';

import '../../helpers/helpers.dart';

void main() {
  group(CategoryHeading, () {
    Future<void> pump(
      WidgetTester tester, {
      MarkerColor? marker,
      Brightness brightness = Brightness.light,
    }) => tester.pumpApp(
      Scaffold(
        body: Column(
          children: [CategoryHeading(label: 'Dairy & eggs', marker: marker)],
        ),
      ),
      brightness: brightness,
    );

    BorderDirectional border(WidgetTester tester) =>
        (tester
                        .widget<Container>(
                          find.descendant(
                            of: find.byType(CategoryHeading),
                            matching: find.byType(Container),
                          ),
                        )
                        .decoration!
                    as BoxDecoration)
                .border!
            as BorderDirectional;

    testWidgets('is a heading with the marker stripe', (tester) async {
      await pump(tester, marker: MarkerColor.blue);

      expect(
        tester.getSemantics(find.text('Dairy & eggs')),
        isSemantics(isHeader: true, label: 'Dairy & eggs'),
      );
      expect(
        border(tester).start.color,
        AppColors.legalPad.markers[MarkerColor.blue],
      );
    });

    testWidgets('lines its text up with the rows', (tester) async {
      await pump(tester, marker: MarkerColor.blue);
      final withMarker = tester.getTopLeft(find.text('Dairy & eggs')).dx;
      await pump(tester);
      final without = tester.getTopLeft(find.text('Dairy & eggs')).dx;

      expect(withMarker, AppSpacing.textInset);
      expect(without, AppSpacing.textInset);
      expect(border(tester).start, BorderSide.none);
    });

    for (final MapEntry(key: theme, value: brightness)
        in brightnessesUnderTest.entries) {
      testWidgets('meets accessibility guidelines on the $theme', (
        tester,
      ) async {
        await pump(tester, marker: MarkerColor.green, brightness: brightness);

        await tester.expectAccessibilityGuidelines();
      });
    }
  });
}
