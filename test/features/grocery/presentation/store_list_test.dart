import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/features/grocery/data/in_memory_grocery_repository.dart';
import 'package:moms_list/features/grocery/grocery.dart';
import 'package:moms_list/features/grocery/presentation/new_store_field.dart';
import 'package:moms_list/features/grocery/presentation/store_tile.dart';

import '../../../helpers/helpers.dart';

void main() {
  group(StoreList, () {
    Future<void> pumpList(
      WidgetTester tester,
      InMemoryGroceryRepository repository,
    ) async {
      final stores = await repository.watchStores().first;
      await tester.pumpApp(
        Scaffold(body: StoreList(stores: stores)),
        overrides: groceryOverrides(repository),
      );
    }

    testWidgets('lists every store in the order added', (tester) async {
      await pumpList(tester, await seededGroceries());

      expect(find.byType(StoreTile), findsNWidgets(2));
      expect(
        tester.getTopLeft(find.text('Costco')).dy,
        lessThan(tester.getTopLeft(find.text('Albertsons')).dy),
      );
    });

    testWidgets('puts the box for adding a store above the stores', (
      tester,
    ) async {
      await pumpList(tester, await seededGroceries());

      expect(
        tester.getBottomLeft(find.byType(NewStoreField)).dy,
        lessThanOrEqualTo(tester.getTopLeft(find.byType(StoreTile).first).dy),
      );
    });

    testWidgets("opens a store's list", (tester) async {
      await pumpList(tester, await seededGroceries());

      await tester.tap(find.text('Costco'));
      await tester.pumpAndSettle();

      expect(find.byType(StorePage), findsOneWidget);
      expect(find.text('Eggs'), findsOneWidget);
    });

    testWidgets("opens a new store's list straight away", (tester) async {
      final repository = InMemoryGroceryRepository();
      await pumpList(tester, repository);
      expect(
        find.text('Add a store to start a list, like Costco or Albertsons.'),
        findsOneWidget,
      );

      await tester.enterText(find.byType(TextField), 'Target');
      await tester.tap(find.text('Add'));
      await tester.pumpAndSettle();

      expect(find.byType(StorePage), findsOneWidget);
      expect(find.text('Target'), findsOneWidget);
    });
  });
}
