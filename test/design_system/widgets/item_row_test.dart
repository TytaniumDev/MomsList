import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';

import '../../helpers/helpers.dart';

void main() {
  group(ItemRow, () {
    Future<void> pump(
      WidgetTester tester, {
      bool checked = false,
      String? quantity,
      String? notes,
      MarkerColor? marker,
      VoidCallback? onTap,
      VoidCallback? onLongPress,
      VoidCallback? onEdit,
      Brightness brightness = Brightness.light,
    }) => tester.pumpApp(
      Scaffold(
        body: Column(
          children: [
            ItemRow(
              name: 'Eggs',
              checked: checked,
              quantity: quantity,
              notes: notes,
              marker: marker,
              onTap: onTap ?? () {},
              onLongPress: onLongPress,
              onEdit: onEdit,
              editLabel: onEdit == null ? null : 'Edit Eggs',
            ),
          ],
        ),
      ),
      brightness: brightness,
    );

    testWidgets('shows an item to get in plain ink', (tester) async {
      await pump(tester);

      final text = tester.widget<Text>(find.text('Eggs'));
      expect(text.style?.decoration, isNot(TextDecoration.lineThrough));
      expect(text.style?.fontWeight, FontWeight.w400);
      expect(
        tester.getSemantics(find.byType(ItemRow)),
        isSemantics(hasCheckedState: true, isChecked: false),
      );
    });

    testWidgets('crosses out a checked item in muted ink', (tester) async {
      await pump(tester, checked: true);

      final text = tester.widget<Text>(find.text('Eggs'));
      expect(text.style?.decoration, TextDecoration.lineThrough);
      expect(text.style?.color, AppColors.light.inkMuted);
      expect(
        tester.getSemantics(find.byType(ItemRow)),
        isSemantics(hasCheckedState: true, isChecked: true),
      );
    });

    testWidgets('fills the circle once checked', (tester) async {
      await pump(tester);
      expect(find.byIcon(Icons.circle_outlined), findsOneWidget);

      await pump(tester, checked: true);
      expect(find.byIcon(Icons.check_circle), findsOneWidget);
    });

    testWidgets('calls onTap and onLongPress', (tester) async {
      var taps = 0;
      var holds = 0;
      await pump(tester, onTap: () => taps++, onLongPress: () => holds++);

      await tester.tap(find.text('Eggs'));
      await tester.longPress(find.text('Eggs'));

      expect(taps, 1);
      expect(holds, 1);
    });

    testWidgets('shows how many right after the name, and notes under it', (
      tester,
    ) async {
      await pump(tester, quantity: '×2', notes: 'Large, brown');

      expect(find.text('Eggs ×2'), findsOneWidget);
      final name = tester.getBottomLeft(find.text('Eggs ×2'));
      final notes = tester.getTopLeft(find.text('Large, brown'));
      expect(notes.dy, greaterThanOrEqualTo(name.dy));
      expect(notes.dx, name.dx);
    });

    testWidgets('opens details from the pencil button', (tester) async {
      var edits = 0;
      var taps = 0;
      await pump(tester, onTap: () => taps++, onEdit: () => edits++);

      await tester.tap(find.byTooltip('Edit Eggs'));

      expect(edits, 1);
      expect(taps, 0);
    });

    testWidgets('has no pencil button without onEdit', (tester) async {
      await pump(tester);

      expect(find.byIcon(Icons.edit_outlined), findsNothing);
    });

    for (final MapEntry(key: theme, value: brightness)
        in brightnessesUnderTest.entries) {
      for (final checked in [false, true]) {
        testWidgets('meets accessibility guidelines in the $theme theme '
            '(checked: $checked)', (tester) async {
          await pump(
            tester,
            checked: checked,
            quantity: '×2',
            notes: 'Large, brown',
            marker: MarkerColor.orange,
            onEdit: () {},
            brightness: brightness,
          );

          await tester.expectAccessibilityGuidelines();
        });
      }
    }
  });
}
