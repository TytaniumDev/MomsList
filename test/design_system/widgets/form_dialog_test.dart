import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';

import '../../helpers/helpers.dart';

void main() {
  group(FormDialog, () {
    Future<void> open(
      WidgetTester tester, {
      VoidCallback? onSave,
      VoidCallback? onDelete,
      double textScale = 1,
      Brightness brightness = Brightness.light,
    }) async {
      await tester.pumpApp(
        Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => showDialog<void>(
                context: context,
                builder: (_) => FormDialog(
                  title: 'Milk',
                  cancelLabel: 'Cancel',
                  saveLabel: 'Save',
                  onSave: onSave ?? () {},
                  deleteLabel: onDelete == null ? null : 'Delete',
                  onDelete: onDelete,
                  children: const [
                    FormSection(label: 'Notes', child: Text('2%, the big jug')),
                  ],
                ),
              ),
              child: const Text('Open'),
            ),
          ),
        ),
        textScale: textScale,
        brightness: brightness,
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
    }

    testWidgets('shows the title, form and buttons', (tester) async {
      await open(tester, onDelete: () {});

      expect(
        tester.getSemantics(find.text('Milk')),
        isSemantics(isHeader: true, label: 'Milk'),
      );
      expect(find.text('2%, the big jug'), findsOneWidget);
      final delete = tester.getTopLeft(find.text('Delete'));
      final save = tester.getTopLeft(find.text('Save'));
      expect(delete.dx, lessThan(save.dx));
    });

    testWidgets('keeps Delete on the left of Cancel and Save', (tester) async {
      // Short labels, since every letter is a wide square in the test font.
      await tester.pumpApp(
        FormDialog(
          title: 'Milk',
          cancelLabel: 'No',
          saveLabel: 'OK',
          onSave: () {},
          deleteLabel: 'Del',
          onDelete: () {},
          children: const [],
        ),
      );

      final delete = tester.getTopLeft(find.text('Del'));
      expect(delete.dx, lessThan(tester.getTopLeft(find.text('No')).dx));
      expect(delete.dy, tester.getTopLeft(find.text('OK')).dy);
    });

    testWidgets('leaves out Delete without onDelete', (tester) async {
      await open(tester);

      expect(find.text('Delete'), findsNothing);
    });

    testWidgets('keeps Cancel and Save on the right without Delete', (
      tester,
    ) async {
      await open(tester);

      expect(
        tester.getRect(find.widgetWithText(FilledButton, 'Save')).right,
        iPhoneProSize.width - FormDialog.insetPadding.right - AppSpacing.inset,
      );
    });

    testWidgets('calls onSave and onDelete', (tester) async {
      var saves = 0;
      var deletes = 0;
      await open(tester, onSave: () => saves++, onDelete: () => deletes++);

      await tester.tap(find.text('Save'));
      await tester.tap(find.text('Delete'));

      expect(saves, 1);
      expect(deletes, 1);
    });

    testWidgets('closes on Cancel', (tester) async {
      await open(tester);

      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      expect(find.byType(FormDialog), findsNothing);
    });

    for (final MapEntry(key: theme, value: brightness)
        in brightnessesUnderTest.entries) {
      for (final MapEntry(key: size, value: scale)
          in textScalesUnderTest.entries) {
        testWidgets(
          'meets accessibility guidelines in the $theme theme at $size '
          'text',
          (tester) async {
            await open(
              tester,
              onDelete: () {},
              textScale: scale,
              brightness: brightness,
            );

            expect(tester.takeException(), isNull);
            await tester.expectAccessibilityGuidelines();
          },
        );
      }
    }
  });
}
