import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';

import '../../helpers/helpers.dart';

void main() {
  group(NoteEditor, () {
    Future<void> pump(
      WidgetTester tester, {
      ValueChanged<String>? onChanged,
      Brightness brightness = Brightness.light,
    }) async {
      final controller = TextEditingController();
      addTearDown(controller.dispose);
      await tester.pumpApp(
        Scaffold(
          body: NoteEditor(
            controller: controller,
            label: 'Note',
            onChanged: onChanged ?? (_) {},
          ),
        ),
        brightness: brightness,
      );
    }

    testWidgets('fills the page and reports changes', (tester) async {
      String? text;
      await pump(tester, onChanged: (value) => text = value);
      expect(find.text('Note'), findsOneWidget);
      final field = tester.getRect(find.byType(TextField));
      expect(field.width, iPhoneProSize.width);
      expect(field.bottom, iPhoneProSize.height);

      await tester.enterText(find.byType(TextField), 'Hi\nMom');

      expect(text, 'Hi\nMom');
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
