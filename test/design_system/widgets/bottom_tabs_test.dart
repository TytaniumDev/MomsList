import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';

import '../../helpers/helpers.dart';

void main() {
  group(BottomTabs, () {
    Future<void> pump(
      WidgetTester tester, {
      ValueChanged<int>? onSelected,
      double textScale = 1,
      Brightness brightness = Brightness.light,
    }) => tester.pumpApp(
      Scaffold(
        bottomNavigationBar: BottomTabs(
          start: const TabItem(
            icon: Icons.shopping_cart_outlined,
            selectedIcon: Icons.shopping_cart,
            label: 'Groceries',
          ),
          end: const TabItem(
            icon: Icons.description_outlined,
            selectedIcon: Icons.description,
            label: 'Notes',
          ),
          selectedIndex: 0,
          onSelected: onSelected ?? (_) {},
        ),
      ),
      textScale: textScale,
      brightness: brightness,
    );

    testWidgets('marks the open tab', (tester) async {
      await pump(tester);

      expect(find.byIcon(Icons.shopping_cart), findsOneWidget);
      expect(find.byIcon(Icons.description_outlined), findsOneWidget);
      expect(
        tester.getSemantics(find.text('Groceries')),
        isSemantics(label: 'Groceries', isButton: true, isSelected: true),
      );
      expect(
        tester.getSemantics(find.text('Notes')),
        isSemantics(label: 'Notes', isButton: true, isSelected: false),
      );
    });

    testWidgets('reports the tapped tab', (tester) async {
      final selected = <int>[];
      await pump(tester, onSelected: selected.add);

      await tester.tap(find.text('Notes'));
      await tester.tap(find.text('Groceries'));

      expect(selected, [1, 0]);
    });

    for (final MapEntry(key: name, value: scale)
        in textScalesUnderTest.entries) {
      testWidgets('meets accessibility guidelines at $name text size', (
        tester,
      ) async {
        await pump(tester, textScale: scale);

        await tester.expectAccessibilityGuidelines();
      });
    }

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
