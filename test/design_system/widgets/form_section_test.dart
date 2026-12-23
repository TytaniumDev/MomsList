import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';

import '../../helpers/helpers.dart';

void main() {
  group(FormSection, () {
    for (final MapEntry(key: theme, value: brightness)
        in brightnessesUnderTest.entries) {
      testWidgets('puts a heading over its control in the $theme theme', (
        tester,
      ) async {
        await tester.pumpApp(
          const Scaffold(
            body: FormSection(label: 'Notes', child: Text('Large, brown')),
          ),
          brightness: brightness,
        );

        expect(
          tester.getSemantics(find.text('Notes')),
          isSemantics(isHeader: true, label: 'Notes'),
        );
        expect(
          tester.getTopLeft(find.text('Notes')).dy,
          lessThan(tester.getTopLeft(find.text('Large, brown')).dy),
        );
        await tester.expectAccessibilityGuidelines();
      });
    }
  });
}
