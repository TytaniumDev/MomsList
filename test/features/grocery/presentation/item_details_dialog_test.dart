import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/features/grocery/data/in_memory_grocery_repository.dart';
import 'package:moms_list/features/grocery/grocery.dart';
import 'package:moms_list/features/grocery/presentation/item_details_dialog.dart';

import '../../../helpers/helpers.dart';

void main() {
  group(ItemDetailsDialog, () {
    late InMemoryGroceryRepository repository;
    final milkId = GroceryItem.idFor(storeId: 'albertsons', name: 'Milk');

    setUp(() async => repository = await seededGroceries());

    Future<GroceryItem?> milk() async => [
      for (final item in await repository.watchItems().first)
        if (item.id == milkId) item,
    ].firstOrNull;

    Future<void> open(WidgetTester tester, {double textScale = 1}) async {
      final item = (await milk())!;
      await tester.pumpApp(
        Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => showItemDetailsDialog(context, item),
              child: const Text('Open'),
            ),
          ),
        ),
        textScale: textScale,
        overrides: groceryOverrides(repository),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
    }

    Future<void> tapVisible(WidgetTester tester, Finder finder) async {
      await tester.ensureVisible(finder);
      await tester.pumpAndSettle();
      await tester.tap(finder);
      await tester.pumpAndSettle();
    }

    testWidgets('asks for the category, then how many, then notes', (
      tester,
    ) async {
      await open(tester);

      final category = tester.getTopLeft(find.text('Category')).dy;
      final howMany = tester.getTopLeft(find.text('How many')).dy;
      final notes = tester.getTopLeft(find.text('Notes')).dy;
      expect(category, lessThan(howMany));
      expect(howMany, lessThan(notes));
      expect(find.text('Milk'), findsOneWidget);
      expect(find.text('Dairy & eggs'), findsOneWidget);
    });

    testWidgets('has no category for an item on a checklist', (tester) async {
      await repository.addStore(
        id: 'albertsons',
        name: 'Packing',
        kind: ListKind.checklist,
      );
      await open(tester);

      expect(find.text('Category'), findsNothing);
      expect(find.text('How many'), findsOneWidget);
    });

    testWidgets('saves the category, how many and notes', (tester) async {
      await open(tester);

      await tapVisible(tester, find.text('Dairy & eggs'));
      await tapVisible(tester, find.byTooltip('One more'));
      await tester.ensureVisible(find.byType(TextField));
      await tester.enterText(find.byType(TextField), '2%, the big jug');
      await tapVisible(tester, find.text('Save'));

      final item = (await milk())!;
      expect(item.category, ItemCategory.dairyAndEggs);
      expect(item.quantity, 2);
      expect(item.notes, '2%, the big jug');
      expect(find.byType(ItemDetailsDialog), findsNothing);
    });

    testWidgets('clears the category when it is tapped again', (tester) async {
      await repository.updateDetails(
        milkId,
        category: ItemCategory.dairyAndEggs,
        quantity: 2,
        notes: '2%',
      );
      await open(tester);

      expect(find.text('2'), findsOneWidget);
      expect(find.text('2%'), findsOneWidget);
      await tapVisible(tester, find.text('Dairy & eggs'));
      await tapVisible(tester, find.byTooltip('One less'));
      await tapVisible(tester, find.text('Save'));

      final item = (await milk())!;
      expect(item.category, isNull);
      expect(item.quantity, 1);
    });

    testWidgets('keeps the item as it was on Cancel', (tester) async {
      await open(tester);

      await tapVisible(tester, find.text('Frozen'));
      await tapVisible(tester, find.text('Cancel'));

      expect((await milk())!.category, isNull);
      expect(find.byType(ItemDetailsDialog), findsNothing);
    });

    testWidgets('deletes the item once Mom confirms', (tester) async {
      await open(tester);

      await tapVisible(tester, find.text('Delete'));
      expect(find.text('Delete Milk?'), findsOneWidget);
      await tester.tap(find.text('Delete').last);
      await tester.pumpAndSettle();

      expect(await milk(), isNull);
      expect(find.byType(ItemDetailsDialog), findsNothing);
    });

    testWidgets('keeps the item when delete is cancelled', (tester) async {
      await open(tester);

      await tapVisible(tester, find.text('Delete'));
      await tester.tap(find.text('Cancel').last);
      await tester.pumpAndSettle();

      expect(await milk(), isNotNull);
      expect(find.byType(ItemDetailsDialog), findsOneWidget);
    });

    for (final MapEntry(key: size, value: scale)
        in textScalesUnderTest.entries) {
      testWidgets('fits and meets accessibility guidelines at $size text', (
        tester,
      ) async {
        await open(tester, textScale: scale);

        expect(tester.takeException(), isNull);
        await tester.expectAccessibilityGuidelines();
      });
    }
  });
}
