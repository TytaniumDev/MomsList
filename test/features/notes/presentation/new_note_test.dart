import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/features/grocery/data/in_memory_grocery_repository.dart';
import 'package:moms_list/features/grocery/grocery.dart';
import 'package:moms_list/features/notes/notes.dart';

import '../../../helpers/helpers.dart';

void main() {
  group('addNote', () {
    for (final (kind, page) in [
      ('Checklist', StorePage),
      ('Text note', TextNotePage),
    ]) {
      testWidgets('opens a new $kind note on a $page', (tester) async {
        await tester.pumpApp(
          Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => addNote(context),
                child: const Text('Open'),
              ),
            ),
          ),
          overrides: groceryOverrides(InMemoryGroceryRepository()),
        );
        await tester.tap(find.text('Open'));
        await tester.pumpAndSettle();

        // The first kind is picked already, and tapping it keeps it.
        await tester.tap(find.text(kind));
        await tester.enterText(find.byType(TextField), 'Trip');
        await tester.tap(find.text('Add'));
        await tester.pumpAndSettle();

        expect(find.byType(page), findsOneWidget);
        expect(find.widgetWithText(AppBar, 'Trip'), findsOneWidget);
      });
    }
  });
}
