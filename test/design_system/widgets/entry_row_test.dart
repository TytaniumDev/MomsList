import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';

import '../../helpers/helpers.dart';

void main() {
  group(EntryRow, () {
    testWidgets('submits the typed text on return', (tester) async {
      String? submitted;
      final controller = TextEditingController();
      addTearDown(controller.dispose);
      await tester.pumpApp(
        Scaffold(
          body: EntryRow(
            controller: controller,
            hintText: 'Add item',
            addTooltip: 'Add',
            onSubmitted: (text) => submitted = text,
          ),
        ),
      );

      expect(find.text('Add item'), findsOneWidget);
      await tester.enterText(find.byType(TextField), 'Milk');
      await tester.testTextInput.receiveAction(TextInputAction.done);

      expect(submitted, 'Milk');
    });

    for (final MapEntry(key: theme, value: brightness)
        in brightnessesUnderTest.entries) {
      testWidgets('submits from the + and meets accessibility guidelines '
          'in the $theme theme', (tester) async {
        String? submitted;
        final controller = TextEditingController(text: 'Milk');
        addTearDown(controller.dispose);
        await tester.pumpApp(
          Scaffold(
            body: EntryRow(
              controller: controller,
              hintText: 'Add item',
              addTooltip: 'Add',
              onSubmitted: (text) => submitted = text,
            ),
          ),
          brightness: brightness,
        );

        await tester.tap(find.byTooltip('Add'));

        expect(submitted, 'Milk');
        await tester.expectAccessibilityGuidelines();
      });
    }
  });
}
