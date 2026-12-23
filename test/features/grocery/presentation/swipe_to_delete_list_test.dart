import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/features/grocery/data/in_memory_grocery_repository.dart';
import 'package:moms_list/features/grocery/grocery.dart';
import 'package:moms_list/features/home/home.dart';

import '../../../helpers/helpers.dart';

void main() {
  group(SwipeToDeleteList, () {
    late InMemoryGroceryRepository repository;

    setUp(() async => repository = await seededNotes());

    Future<List<String>> ids() async => [
      for (final list in await repository.watchStores().first) list.id,
    ];

    Future<void> pumpHome(WidgetTester tester) => tester.pumpApp(
      const HomePage(),
      overrides: groceryOverrides(repository),
    );

    Future<void> swipe(WidgetTester tester, String name, double by) async {
      await tester.timedDrag(
        find.text(name),
        Offset(by, 0),
        const Duration(milliseconds: 500),
      );
      await tester.pumpAndSettle();
    }

    final confirm = find.descendant(
      of: find.byType(AlertDialog),
      matching: find.text('Delete'),
    );

    testWidgets('deletes a grocery list and its items', (tester) async {
      await pumpHome(tester);

      await swipe(tester, 'Costco', -100);
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();
      expect(find.text('Delete Costco?'), findsOneWidget);
      expect(
        find.text('The list and everything on it will be gone for good.'),
        findsOneWidget,
      );
      await tester.tap(confirm);
      await tester.pumpAndSettle();

      expect(find.text('Costco'), findsNothing);
      expect(await ids(), ['albertsons', 'packing', 'recipe']);
      final items = await repository.watchItems().first;
      expect(items.where((item) => item.storeId == 'costco'), isEmpty);
    });

    testWidgets('deletes a text note with a full swipe', (tester) async {
      await pumpHome(tester);
      await tester.tap(find.text('Notes'));
      await tester.pumpAndSettle();

      await swipe(tester, 'Recipe', -330);
      expect(find.text('The note will be gone for good.'), findsOneWidget);
      await tester.tap(confirm);
      await tester.pumpAndSettle();

      expect(find.text('Recipe'), findsNothing);
      expect(await ids(), ['costco', 'albertsons', 'packing']);
    });

    testWidgets('keeps the list when cancelled', (tester) async {
      await pumpHome(tester);

      await swipe(tester, 'Costco', -380);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      expect(find.text('Costco'), findsOneWidget);
      expect(await ids(), hasLength(4));
    });
  });
}
