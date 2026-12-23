import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/features/grocery/data/in_memory_grocery_repository.dart';
import 'package:moms_list/features/grocery/grocery.dart';
import 'package:moms_list/features/notes/notes.dart';

import '../../../helpers/helpers.dart';

void main() {
  group(NoteList, () {
    Future<void> pumpList(
      WidgetTester tester,
      InMemoryGroceryRepository repository,
    ) async {
      final lists = await repository.watchStores().first;
      await tester.pumpApp(
        Scaffold(
          body: NoteList(
            notes: [
              for (final list in lists)
                if (list.kind.isNote) list,
            ],
          ),
        ),
        overrides: groceryOverrides(repository),
      );
    }

    testWidgets('says how to add a note before there are any', (tester) async {
      await pumpList(tester, InMemoryGroceryRepository());

      expect(
        find.text('Tap + to add a checklist or write a note.'),
        findsOneWidget,
      );
    });

    testWidgets('opens a checklist like a grocery list', (tester) async {
      await pumpList(tester, await seededNotes());

      await tester.tap(find.text('Packing'));
      await tester.pumpAndSettle();

      expect(find.byType(StorePage), findsOneWidget);
      expect(find.text('Sunscreen'), findsOneWidget);
    });

    testWidgets('opens a text note', (tester) async {
      await pumpList(tester, await seededNotes());

      await tester.tap(find.text('Recipe'));
      await tester.pumpAndSettle();

      expect(find.byType(TextNotePage), findsOneWidget);
      expect(find.text('Banana bread\n3 bananas'), findsOneWidget);
    });
  });
}
