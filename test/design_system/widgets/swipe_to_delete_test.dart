import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';

import '../../helpers/helpers.dart';

void main() {
  group(SwipeToDelete, () {
    late List<String> rows;
    late bool confirms;
    late int asked;

    setUp(() {
      rows = ['Costco', 'Target'];
      confirms = true;
      asked = 0;
    });

    Future<void> pump(
      WidgetTester tester, {
      double textScale = 1,
      Brightness brightness = Brightness.light,
    }) => tester.pumpApp(
      Scaffold(
        body: StatefulBuilder(
          builder: (context, setState) => SwipeToDeleteGroup(
            child: ListView(
              children: [
                for (final row in rows)
                  SwipeToDelete(
                    key: ValueKey(row),
                    deleteLabel: 'Delete',
                    confirmDelete: () async {
                      asked++;
                      return confirms;
                    },
                    onDelete: () => setState(() => rows.remove(row)),
                    child: StoreRow(
                      name: row,
                      countLabel: '3 to get',
                      onTap: () {},
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
      textScale: textScale,
      brightness: brightness,
    );

    Future<void> swipe(WidgetTester tester, String row, double by) async {
      await tester.timedDrag(
        find.text(row),
        Offset(by, 0),
        const Duration(milliseconds: 500),
        // The first touch while another row is open only closes that one.
        warnIfMissed: false,
      );
      await tester.pumpAndSettle();
    }

    testWidgets('shows Delete after a swipe left, and deletes', (tester) async {
      await pump(tester);
      expect(find.text('Delete'), findsNothing);

      await swipe(tester, 'Costco', -100);
      expect(asked, 0);
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();

      expect(asked, 1);
      expect(find.text('Costco'), findsNothing);
      expect(find.text('Target'), findsOneWidget);
    });

    testWidgets('deletes after a swipe all the way across', (tester) async {
      await pump(tester);

      await swipe(tester, 'Costco', -380);

      expect(asked, 1);
      expect(rows, ['Target']);
      expect(find.text('Costco'), findsNothing);
    });

    testWidgets('keeps the row when not confirmed', (tester) async {
      confirms = false;
      await pump(tester);
      final before = tester.getTopLeft(find.text('Costco'));

      await swipe(tester, 'Costco', -380);
      expect(tester.getTopLeft(find.text('Costco')), before);

      await swipe(tester, 'Costco', -100);
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();
      expect(asked, 2);
      expect(tester.getTopLeft(find.text('Costco')), before);
      expect(rows, hasLength(2));
    });

    testWidgets('shows Delete on one row at a time', (tester) async {
      await pump(tester);

      await swipe(tester, 'Costco', -100);
      await swipe(tester, 'Target', -100);

      expect(find.text('Delete'), findsOneWidget);
    });

    testWidgets('offers Delete to VoiceOver on the row itself', (tester) async {
      final handle = tester.ensureSemantics();
      await pump(tester);
      const action = CustomSemanticsAction(label: 'Delete');

      final row = tester.getSemantics(find.text('Costco'));
      expect(
        row,
        isSemantics(
          isButton: true,
          hasTapAction: true,
          customActions: [action],
        ),
      );
      tester.binding.performSemanticsAction(
        SemanticsActionEvent(
          type: SemanticsAction.customAction,
          nodeId: row.id,
          viewId: tester.view.viewId,
          arguments: CustomSemanticsAction.getIdentifier(action),
        ),
      );
      await tester.pumpAndSettle();

      expect(rows, ['Target']);
      handle.dispose();
    });

    for (final MapEntry(key: theme, value: brightness)
        in brightnessesUnderTest.entries) {
      for (final MapEntry(key: size, value: scale)
          in textScalesUnderTest.entries) {
        testWidgets('meets accessibility guidelines on the $theme at $size '
            'text size', (tester) async {
          await pump(tester, brightness: brightness, textScale: scale);
          await swipe(tester, 'Costco', -200);
          expect(find.text('Delete'), findsOneWidget);

          await tester.expectAccessibilityGuidelines();
        });
      }
    }
  });
}
