import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';

import '../../helpers/helpers.dart';

void main() {
  group(EntryRow, () {
    for (final scale in [1.0, 1.25]) {
      testWidgets('makes the box as tall as its button at ${scale}x', (
        tester,
      ) async {
        final controller = TextEditingController();
        addTearDown(controller.dispose);
        await tester.pumpApp(
          Scaffold(
            body: EntryRow(
              controller: controller,
              hintText: 'Add item',
              onSubmitted: (_) {},
              button: const SizedBox.shrink(),
            ),
          ),
          textScale: scale,
        );

        expect(
          tester.getSize(find.byType(TextField)).height,
          moreOrLessEquals(AppSpacing.tapTarget, epsilon: 0.5),
        );
      });
    }

    testWidgets('submits the typed text on return', (tester) async {
      String? submitted;
      final controller = TextEditingController();
      addTearDown(controller.dispose);
      await tester.pumpApp(
        Scaffold(
          body: EntryRow(
            controller: controller,
            hintText: 'Add item',
            button: const Text('Go'),
            onSubmitted: (text) => submitted = text,
          ),
        ),
      );

      expect(find.text('Add item'), findsOneWidget);
      expect(find.text('Go'), findsOneWidget);
      await tester.enterText(find.byType(TextField), 'Milk');
      await tester.testTextInput.receiveAction(TextInputAction.done);

      expect(submitted, 'Milk');
    });
  });
}
