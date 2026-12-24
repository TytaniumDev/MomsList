import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/widgets/labeled_field.dart';

import '../../helpers/helpers.dart';

void main() {
  group(LabeledField, () {
    for (final MapEntry(key: theme, value: brightness)
        in brightnessesUnderTest.entries) {
      testWidgets('keeps the label above the box and names the box with it '
          'in the $theme theme', (tester) async {
        await tester.pumpApp(
          const Scaffold(
            body: LabeledField(label: 'Name', child: TextField()),
          ),
          brightness: brightness,
        );
        await tester.enterText(find.byType(TextField), 'Costco');
        await tester.pump();

        expect(
          tester.getBottomLeft(find.text('Name')).dy,
          lessThan(tester.getTopLeft(find.byType(TextField)).dy),
        );
        expect(
          tester.getSemantics(find.byType(EditableText)),
          isSemantics(label: 'Name', value: 'Costco', isTextField: true),
        );
        expect(find.bySemanticsLabel('Name'), findsOneWidget);
        await tester.expectAccessibilityGuidelines();
      });
    }

    testWidgets('fills the height under the label when it expands', (
      tester,
    ) async {
      await tester.pumpApp(
        const Scaffold(
          body: LabeledField(
            label: 'Note',
            expands: true,
            child: TextField(expands: true, maxLines: null),
          ),
        ),
      );

      expect(
        tester.getBottomLeft(find.byType(TextField)).dy,
        iPhoneProSize.height,
      );
    });
  });
}
