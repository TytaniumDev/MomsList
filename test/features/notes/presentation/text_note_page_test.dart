import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/features/feedback/feedback.dart';
import 'package:moms_list/features/notes/notes.dart';

import '../../../helpers/helpers.dart';

void main() {
  group(TextNotePage, () {
    testWidgets('shows the name and text, with only Send feedback', (
      tester,
    ) async {
      await tester.pumpApp(
        const TextNotePage(noteId: 'recipe'),
        overrides: groceryOverrides(await seededNotes()),
      );

      expect(find.text('Recipe'), findsOneWidget);
      expect(find.text('Banana bread\n3 bananas'), findsOneWidget);
      final actions = tester.widget<AppBar>(find.byType(AppBar)).actions;
      expect(actions?.map((action) => action.runtimeType), [FeedbackButton]);
    });

    testWidgets('renames the note from its title', (tester) async {
      await tester.pumpApp(
        const TextNotePage(noteId: 'recipe'),
        overrides: groceryOverrides(await seededNotes()),
      );

      await tester.tap(find.text('Recipe'));
      await tester.pumpAndSettle();

      expect(find.text('Rename note'), findsOneWidget);
    });

    testWidgets('is blank until the note arrives', (tester) async {
      await tester.pumpApp(const TextNotePage(noteId: 'new'));

      expect(find.byType(AppBar), findsOneWidget);
      expect(find.byType(TextField), findsNothing);
    });

    testWidgets('meets accessibility guidelines in dark mode', (tester) async {
      await tester.pumpApp(
        const TextNotePage(noteId: 'recipe'),
        brightness: Brightness.dark,
        overrides: groceryOverrides(await seededNotes()),
      );

      await tester.expectAccessibilityGuidelines();
    });

    for (final MapEntry(key: name, value: scale)
        in textScalesUnderTest.entries) {
      testWidgets('meets accessibility guidelines at $name text size', (
        tester,
      ) async {
        await tester.pumpApp(
          const TextNotePage(noteId: 'recipe'),
          textScale: scale,
          overrides: groceryOverrides(await seededNotes()),
        );

        await tester.expectAccessibilityGuidelines();
      });
    }
  });
}
