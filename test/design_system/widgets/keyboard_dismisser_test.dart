import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';

import '../../helpers/helpers.dart';

void main() {
  group(KeyboardDismisser, () {
    late int presses;

    Future<void> pumpFields(WidgetTester tester) async {
      presses = 0;
      await tester.pumpApp(
        Scaffold(
          body: Column(
            children: [
              const TextField(key: Key('first')),
              const TextField(key: Key('second')),
              TextButton(
                onPressed: () => presses++,
                child: const Text('Button'),
              ),
              const Expanded(child: SizedBox.expand(key: Key('empty'))),
            ],
          ),
        ),
      );
      await tester.tap(find.byKey(const Key('first')));
      await tester.pump();
      expect(tester.testTextInput.isVisible, isTrue);
    }

    testWidgets('closes the keyboard on a tap on empty space', (tester) async {
      await pumpFields(tester);

      await tester.tap(find.byKey(const Key('empty')), warnIfMissed: false);
      await tester.pump();

      expect(tester.testTextInput.isVisible, isFalse);
    });

    testWidgets('closes the keyboard and still presses a button', (
      tester,
    ) async {
      await pumpFields(tester);

      await tester.tap(find.text('Button'));
      await tester.pump();

      expect(tester.testTextInput.isVisible, isFalse);
      expect(presses, 1);
    });

    testWidgets('keeps the keyboard up when moving to another text box', (
      tester,
    ) async {
      await pumpFields(tester);

      await tester.tap(find.byKey(const Key('second')));
      await tester.pump();

      expect(tester.testTextInput.isVisible, isTrue);
    });
  });
}
