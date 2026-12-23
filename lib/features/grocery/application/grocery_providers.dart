import 'package:collection/collection.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moms_list/app/services/firebase.dart';
import 'package:moms_list/features/account/account.dart';
import 'package:moms_list/features/grocery/application/item_sort_setting.dart';
import 'package:moms_list/features/grocery/data/firestore_grocery_repository.dart';
import 'package:moms_list/features/grocery/data/in_memory_grocery_repository.dart';
import 'package:moms_list/features/grocery/domain/grocery_item.dart';
import 'package:moms_list/features/grocery/domain/grocery_repository.dart';
import 'package:moms_list/features/grocery/domain/item_suggestions.dart';
import 'package:moms_list/features/grocery/domain/list_lines.dart';
import 'package:moms_list/features/grocery/domain/store.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'grocery_providers.g.dart';

/// The signed-in user's stores and items in Firestore, or an in-memory list
/// while signed out or without Firebase config. App-wide, so kept alive.
@Riverpod(keepAlive: true)
GroceryRepository groceryRepository(Ref ref) {
  final firestore = ref.watch(firestoreProvider);
  final userId = ref.watch(authUserProvider.select((user) => user.value?.id));
  if (firestore == null || userId == null) return InMemoryGroceryRepository();
  return FirestoreGroceryRepository(firestore: firestore, userId: userId);
}

/// Every list, of every kind, in the order they were added.
@riverpod
Stream<List<Store>> stores(Ref ref) =>
    ref.watch(groceryRepositoryProvider).watchStores();

/// The grocery lists, for the Groceries tab.
@riverpod
AsyncValue<List<Store>> groceryLists(Ref ref) => ref
    .watch(storesProvider)
    .whenData((lists) => lists.where((list) => !list.kind.isNote).toList());

/// The checklists and text notes, for the Notes tab.
@riverpod
AsyncValue<List<Store>> notes(Ref ref) => ref
    .watch(storesProvider)
    .whenData((lists) => lists.where((list) => list.kind.isNote).toList());

/// The list with [id], or null for the moment a just-added one takes to
/// arrive.
@riverpod
Store? store(Ref ref, String id) => ref
    .watch(storesProvider)
    .value
    ?.firstWhereOrNull((store) => store.id == id);

/// Every item at every store.
@riverpod
Stream<List<GroceryItem>> groceryItems(Ref ref) =>
    ref.watch(groceryRepositoryProvider).watchItems();

/// The items at [storeId].
@riverpod
AsyncValue<List<GroceryItem>> storeItems(Ref ref, String storeId) => ref
    .watch(groceryItemsProvider)
    .whenData(
      (items) => items.where((item) => item.storeId == storeId).toList(),
    );

/// The lines of [storeId]'s list, in the order Mom picked. Loading until
/// both the items and her saved sort are read, so the list doesn't open in
/// one order and jump to another.
@riverpod
AsyncValue<List<ListLine>> storeLines(Ref ref, String storeId) {
  final items = ref.watch(storeItemsProvider(storeId));
  final kind = ref.watch(storeProvider(storeId).select((list) => list?.kind));
  return switch (ref.watch(itemSortSettingProvider)) {
    AsyncData(value: final sort) => items.whenData(
      (items) => listLines(items, kind == null ? sort : sort.forKind(kind)),
    ),
    _ => const AsyncLoading(),
  };
}

/// Up to [limit] previously entered names matching [query] at [storeId].
/// See [itemSuggestions].
@riverpod
List<ItemSuggestion> itemSuggestionsFor(
  Ref ref, {
  required String storeId,
  required String query,
  int limit = 3,
}) => itemSuggestions(
  query: query,
  storeId: storeId,
  items: ref.watch(groceryItemsProvider).value ?? const [],
  limit: limit,
);
