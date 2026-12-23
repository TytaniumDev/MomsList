import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';

import '../../helpers/helpers.dart';

void main() {
  group(NameField, () {
    Future<void> pump(
      WidgetTester tester, {
      ValueChanged<String>? onSubmitted,
      Brightness brightness = Brightness.light,
    }) async {
      final controller = TextEditingController();
      addTearDown(controller.dispose);
      await tester.pumpApp(
        Scaffold(
          body: NameField(
            controller: controller,
            hintText: 'Like: Costco',
            onSubmitted: onSubmitted ?? (_) {},
          ),
        ),
        brightness: brightness,
      );
    }

    testWidgets('is ready to type in and submits on return', (tester) async {
      String? submitted;
      await pump(tester, onSubmitted: (name) => submitted = name);
      expect(find.text('Like: Costco'), findsOneWidget);
      expect(tester.testTextInput.hasAnyClients, isTrue);

      tester.testTextInput.enterText('Target');
      await tester.testTextInput.receiveAction(TextInputAction.done);

      expect(submitted, 'Target');
    });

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
