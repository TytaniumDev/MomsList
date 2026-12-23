import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';

import '../../helpers/helpers.dart';

void main() {
  group(MenuDialog, () {
    late List<String> tapped;

    setUp(() => tapped = []);

    Future<void> open(
      WidgetTester tester, {
      double textScale = 1,
      Brightness brightness = Brightness.light,
    }) async {
      await tester.pumpApp(
        Builder(
          builder: (context) => TextButton(
            onPressed: () => showDialog<void>(
              context: context,
              builder: (_) => MenuDialog(
                title: 'Sort list',
                closeLabel: 'Close',
                options: [
                  MenuOption(
                    label: 'By status',
                    detail: 'Tap for checked items first',
                    selected: true,
                    onTap: () => tapped.add('status'),
                  ),
                  MenuOption(
                    label: 'Alphabetically',
                    detail: 'Tap for A to Z',
                    onTap: () => tapped.add('alphabetically'),
                  ),
                ],
              ),
            ),
            child: const Text('Open'),
          ),
        ),
        textScale: textScale,
        brightness: brightness,
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
    }

    testWidgets('shows the title and each option with its detail', (
      tester,
    ) async {
      await open(tester);

      expect(find.text('Sort list'), findsOneWidget);
      expect(find.text('By status'), findsOneWidget);
      expect(find.text('Tap for checked items first'), findsOneWidget);
      expect(find.text('Alphabetically'), findsOneWidget);
      expect(find.text('Tap for A to Z'), findsOneWidget);
    });

    testWidgets('ticks only the selected option', (tester) async {
      await open(tester);

      expect(find.byIcon(Icons.check), findsOneWidget);
      expect(
        tester.getSemantics(find.widgetWithText(MenuOption, 'By status')),
        isSemantics(isButton: true, hasSelectedState: true, isSelected: true),
      );
    });

    testWidgets('calls an option when tapped', (tester) async {
      await open(tester);

      await tester.tap(find.text('Alphabetically'));

      expect(tapped, ['alphabetically']);
    });

    testWidgets('closes without choosing', (tester) async {
      await open(tester);

      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();

      expect(find.byType(MenuDialog), findsNothing);
      expect(tapped, isEmpty);
    });

    for (final MapEntry(key: theme, value: brightness)
        in brightnessesUnderTest.entries) {
      testWidgets('meets accessibility guidelines in the $theme theme', (
        tester,
      ) async {
        await open(tester, brightness: brightness);

        await tester.expectAccessibilityGuidelines();
      });
    }

    for (final MapEntry(key: name, value: scale)
        in textScalesUnderTest.entries) {
      testWidgets('meets accessibility guidelines at $name text size', (
        tester,
      ) async {
        await open(tester, textScale: scale);

        await tester.expectAccessibilityGuidelines();
      });
    }
  });
}
