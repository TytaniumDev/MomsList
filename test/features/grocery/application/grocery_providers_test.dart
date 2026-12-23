import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moms_list/app/services/auth_service.dart';
import 'package:moms_list/app/services/firebase.dart';
import 'package:moms_list/features/account/account.dart';
import 'package:moms_list/features/grocery/data/firestore_grocery_repository.dart';
import 'package:moms_list/features/grocery/data/in_memory_grocery_repository.dart';
import 'package:moms_list/features/grocery/grocery.dart';

import '../../../helpers/helpers.dart';

void main() {
  group('groceryRepositoryProvider', () {
    test('keeps the list in memory without Firebase', () {
      final container = ProviderContainer.test();

      expect(
        container.read(groceryRepositoryProvider),
        isA<InMemoryGroceryRepository>(),
      );
    });

    test('uses Firestore once signed in', () async {
      final auth = MockAuthService();
      when(auth.watchUser).thenAnswer((_) => Stream.value(testUser));
      final container = ProviderContainer.test(
        overrides: [
          firestoreProvider.overrideWithValue(FakeFirebaseFirestore()),
          authServiceProvider.overrideWithValue(auth),
        ],
      );
      final repository = container.listen(groceryRepositoryProvider, (_, _) {});

      expect(repository.read(), isA<InMemoryGroceryRepository>());
      await container.read(authUserProvider.future);
      expect(repository.read(), isA<FirestoreGroceryRepository>());
    });
  });

  group('with a list', () {
    late InMemoryGroceryRepository repository;
    late ProviderContainer container;

    setUp(() async {
      repository = InMemoryGroceryRepository();
      container = ProviderContainer.test(
        overrides: [groceryRepositoryProvider.overrideWithValue(repository)],
      );
      await repository.addStore(id: 'costco', name: 'Costco');
      await repository.addStore(id: 'albertsons', name: 'Albertsons');
      await repository.addItem(storeId: 'costco', name: 'Eggs');
      await repository.addItem(storeId: 'albertsons', name: 'Milk');
    });

    test('storesProvider lists the stores', () async {
      container.listen(storesProvider, (_, _) {});

      final stores = await container.read(storesProvider.future);

      expect(stores.map((store) => store.name), ['Costco', 'Albertsons']);
    });

    test('splits lists between the Groceries and Notes tabs', () async {
      await repository.addStore(
        id: 'packing',
        name: 'Packing',
        kind: ListKind.checklist,
      );
      await repository.addStore(
        id: 'recipe',
        name: 'Recipe',
        kind: ListKind.text,
      );
      final groceries = container.listen(groceryListsProvider, (_, _) {});
      final notes = container.listen(notesProvider, (_, _) {});
      await container.read(storesProvider.future);

      expect(groceries.read().value?.map((list) => list.id), [
        'costco',
        'albertsons',
      ]);
      expect(notes.read().value?.map((list) => list.id), ['packing', 'recipe']);
    });

    test('storeProvider finds a list by id once loaded', () async {
      final store = container.listen(storeProvider('costco'), (_, _) {});
      expect(store.read(), isNull);
      await container.read(storesProvider.future);

      expect(store.read()?.name, 'Costco');
      expect(container.read(storeProvider('gone')), isNull);
    });

    test("storeItemsProvider lists one store's items", () async {
      final items = container.listen(storeItemsProvider('costco'), (_, _) {});
      await container.read(groceryItemsProvider.future);

      expect(items.read().value?.map((item) => item.name), ['Eggs']);
    });

    test('storeLinesProvider waits for the items and saved sort', () async {
      final lines = container.listen(storeLinesProvider('costco'), (_, _) {});
      expect(lines.read().isLoading, isTrue);

      await container.read(groceryItemsProvider.future);
      await container.read(itemSortSettingProvider.future);

      expect(lines.read().value, [isA<ItemLine>()]);
    });

    test('itemSuggestionsForProvider suggests only from that store', () async {
      container
        ..listen(storesProvider, (_, _) {})
        ..listen(groceryItemsProvider, (_, _) {});
      await container.read(storesProvider.future);
      await container.read(groceryItemsProvider.future);

      ItemSuggestion? suggestFor(String storeId) => container
          .read(itemSuggestionsForProvider(storeId: storeId, query: 'mi'))
          .firstOrNull;

      expect(suggestFor('costco'), isNull);
      expect(
        suggestFor('albertsons'),
        const ItemSuggestion(name: 'Milk', source: SuggestionSource.onThisList),
      );
    });

    test('itemSuggestionsForProvider is empty while loading', () {
      expect(
        container.read(
          itemSuggestionsForProvider(storeId: 'costco', query: 'mi'),
        ),
        isEmpty,
      );
    });
  });
}
