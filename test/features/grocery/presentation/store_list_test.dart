import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/features/grocery/data/in_memory_grocery_repository.dart';
import 'package:moms_list/features/grocery/grocery.dart';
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

    testWidgets("opens a store's list", (tester) async {
      await pumpList(tester, await seededGroceries());

      await tester.tap(find.text('Costco'));
      await tester.pumpAndSettle();

      expect(find.byType(StorePage), findsOneWidget);
      expect(find.text('Eggs'), findsOneWidget);
    });

    testWidgets('says how to add a store before there are any', (tester) async {
      await pumpList(tester, InMemoryGroceryRepository());

      expect(
        find.text(
          'Tap + to start a list for a store, like Costco or Albertsons.',
        ),
        findsOneWidget,
      );
    });
  });
}
