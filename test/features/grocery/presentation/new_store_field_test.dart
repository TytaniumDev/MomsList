import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/features/grocery/data/in_memory_grocery_repository.dart';
import 'package:moms_list/features/grocery/presentation/new_store_field.dart';

import '../../../helpers/helpers.dart';

void main() {
  group(NewStoreField, () {
    late InMemoryGroceryRepository repository;

    setUp(() => repository = InMemoryGroceryRepository());

    Future<List<String>> storeNames() async => [
      for (final store in await repository.watchStores().first) store.name,
    ];

    Future<void> pumpField(
      WidgetTester tester, {
      ValueChanged<String>? onAdded,
    }) => tester.pumpApp(
      Scaffold(body: NewStoreField(onAdded: onAdded)),
      overrides: groceryOverrides(repository),
    );

    testWidgets('adds a store with the Add button', (tester) async {
      String? addedId;
      await pumpField(tester, onAdded: (id) => addedId = id);

      await tester.enterText(find.byType(TextField), ' Costco ');
      await tester.tap(find.text('Add'));
      await tester.pump();

      expect(await storeNames(), ['Costco']);
      final stores = await repository.watchStores().first;
      expect(addedId, stores.single.id);
      expect(find.text('Costco'), findsNothing);
    });

    testWidgets('adds a store on return', (tester) async {
      await pumpField(tester);

      await tester.enterText(find.byType(TextField), 'Target');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();

      expect(await storeNames(), ['Target']);
    });

    testWidgets('ignores a blank name', (tester) async {
      await pumpField(tester);

      await tester.enterText(find.byType(TextField), '   ');
      await tester.tap(find.text('Add'));
      await tester.pump();

      expect(await storeNames(), isEmpty);
    });
  });
}
