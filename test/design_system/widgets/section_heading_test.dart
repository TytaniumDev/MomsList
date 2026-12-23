import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';

import '../../helpers/helpers.dart';

void main() {
  group(SectionHeading, () {
    Future<void> pump(
      WidgetTester tester, {
      MarkerColor? marker,
      Brightness brightness = Brightness.light,
    }) => tester.pumpApp(
      Scaffold(
        body: Column(
          children: [SectionHeading(label: 'Dairy & eggs', marker: marker)],
        ),
      ),
      brightness: brightness,
    );

    Color? textColor(WidgetTester tester) =>
        tester.widget<Text>(find.text('Dairy & eggs')).style?.color;

    testWidgets("is a heading in the marker's colour with its stripe", (
      tester,
    ) async {
      await pump(tester, marker: MarkerColor.blue);

      expect(
        tester.getSemantics(find.text('Dairy & eggs')),
        isSemantics(isHeader: true, label: 'Dairy & eggs'),
      );
      final blue = AppColors.light.markers[MarkerColor.blue];
      expect(textColor(tester), blue);
      expect(
        tester.widget<MarkerStripe>(find.byType(MarkerStripe)).color,
        blue,
      );
    });

    testWidgets('is muted with no stripe without a marker', (tester) async {
      await pump(tester);

      expect(textColor(tester), AppColors.light.inkMuted);
      expect(find.byType(MarkerStripe), findsNothing);
    });

    for (final MapEntry(key: theme, value: brightness)
        in brightnessesUnderTest.entries) {
      testWidgets('meets accessibility guidelines in the $theme theme', (
        tester,
      ) async {
        for (final marker in [null, ...MarkerColor.values]) {
          await pump(tester, marker: marker, brightness: brightness);
          await tester.expectAccessibilityGuidelines();
        }
      });
    }
  });
}
