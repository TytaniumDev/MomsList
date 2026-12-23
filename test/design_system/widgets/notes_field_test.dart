import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';

import '../../helpers/helpers.dart';

void main() {
  group(NotesField, () {
    for (final MapEntry(key: theme, value: brightness)
        in brightnessesUnderTest.entries) {
      testWidgets('takes a few lines of notes in the $theme theme', (
        tester,
      ) async {
        final controller = TextEditingController();
        addTearDown(controller.dispose);
        await tester.pumpApp(
          Scaffold(
            body: NotesField(controller: controller, hintText: 'Like: 2%'),
          ),
          brightness: brightness,
        );

        expect(find.text('Like: 2%'), findsOneWidget);
        final empty = tester.getSize(find.byType(NotesField)).height;
        await tester.enterText(find.byType(NotesField), 'a\nb\nc\nd\ne');
        await tester.pump();

        expect(controller.text, 'a\nb\nc\nd\ne');
        expect(
          tester.getSize(find.byType(NotesField)).height,
          greaterThan(empty),
        );
        await tester.expectAccessibilityGuidelines();
      });
    }
  });
}
