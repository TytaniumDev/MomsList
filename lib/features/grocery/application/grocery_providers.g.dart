// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grocery_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The signed-in user's stores and items in Firestore, or an in-memory list
/// while signed out or without Firebase config. App-wide, so kept alive.

@ProviderFor(groceryRepository)
final groceryRepositoryProvider = GroceryRepositoryProvider._();

/// The signed-in user's stores and items in Firestore, or an in-memory list
/// while signed out or without Firebase config. App-wide, so kept alive.

final class GroceryRepositoryProvider
    extends
        $FunctionalProvider<
          GroceryRepository,
          GroceryRepository,
          GroceryRepository
        >
    with $Provider<GroceryRepository> {
  /// The signed-in user's stores and items in Firestore, or an in-memory list
  /// while signed out or without Firebase config. App-wide, so kept alive.
  GroceryRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'groceryRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$groceryRepositoryHash();

  @$internal
  @override
  $ProviderElement<GroceryRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GroceryRepository create(Ref ref) {
    return groceryRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GroceryRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GroceryRepository>(value),
    );
  }
}

String _$groceryRepositoryHash() => r'014f24a38b7b83d4979d6ed877adf4b2a7d41757';

/// Every list, of every kind, in the order they were added.

@ProviderFor(stores)
final storesProvider = StoresProvider._();

/// Every list, of every kind, in the order they were added.

final class StoresProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Store>>,
          List<Store>,
          Stream<List<Store>>
        >
    with $FutureModifier<List<Store>>, $StreamProvider<List<Store>> {
  /// Every list, of every kind, in the order they were added.
  StoresProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'storesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$storesHash();

  @$internal
  @override
  $StreamProviderElement<List<Store>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Store>> create(Ref ref) {
    return stores(ref);
  }
}

String _$storesHash() => r'96910b6d171effcaca7e57e8eb58a5736d469204';

/// The grocery lists, for the Groceries tab.

@ProviderFor(groceryLists)
final groceryListsProvider = GroceryListsProvider._();

/// The grocery lists, for the Groceries tab.

final class GroceryListsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Store>>,
          AsyncValue<List<Store>>,
          AsyncValue<List<Store>>
        >
    with $Provider<AsyncValue<List<Store>>> {
  /// The grocery lists, for the Groceries tab.
  GroceryListsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'groceryListsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$groceryListsHash();

  @$internal
  @override
  $ProviderElement<AsyncValue<List<Store>>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AsyncValue<List<Store>> create(Ref ref) {
    return groceryLists(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<List<Store>> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<List<Store>>>(value),
    );
  }
}

String _$groceryListsHash() => r'adfaeacafd9305bd934a67539e9c960f6f1f0043';

/// The checklists and text notes, for the Notes tab.

@ProviderFor(notes)
final notesProvider = NotesProvider._();

/// The checklists and text notes, for the Notes tab.

final class NotesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Store>>,
          AsyncValue<List<Store>>,
          AsyncValue<List<Store>>
        >
    with $Provider<AsyncValue<List<Store>>> {
  /// The checklists and text notes, for the Notes tab.
  NotesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notesHash();

  @$internal
  @override
  $ProviderElement<AsyncValue<List<Store>>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AsyncValue<List<Store>> create(Ref ref) {
    return notes(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<List<Store>> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<List<Store>>>(value),
    );
  }
}

String _$notesHash() => r'4b2f0b1aa44eb01996205eb0d49662d03d834223';

/// The list with [id], or null for the moment a just-added one takes to
/// arrive.

@ProviderFor(store)
final storeProvider = StoreFamily._();

/// The list with [id], or null for the moment a just-added one takes to
/// arrive.

final class StoreProvider extends $FunctionalProvider<Store?, Store?, Store?>
    with $Provider<Store?> {
  /// The list with [id], or null for the moment a just-added one takes to
  /// arrive.
  StoreProvider._({
    required StoreFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'storeProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$storeHash();

  @override
  String toString() {
    return r'storeProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<Store?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Store? create(Ref ref) {
    final argument = this.argument as String;
    return store(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Store? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Store?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is StoreProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$storeHash() => r'8cc6392608c6ff4edc5b60b94694044f4cde6fcb';

/// The list with [id], or null for the moment a just-added one takes to
/// arrive.

final class StoreFamily extends $Family
    with $FunctionalFamilyOverride<Store?, String> {
  StoreFamily._()
    : super(
        retry: null,
        name: r'storeProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The list with [id], or null for the moment a just-added one takes to
  /// arrive.

  StoreProvider call(String id) => StoreProvider._(argument: id, from: this);

  @override
  String toString() => r'storeProvider';
}

/// Every item at every store.

@ProviderFor(groceryItems)
final groceryItemsProvider = GroceryItemsProvider._();

/// Every item at every store.

final class GroceryItemsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<GroceryItem>>,
          List<GroceryItem>,
          Stream<List<GroceryItem>>
        >
    with
        $FutureModifier<List<GroceryItem>>,
        $StreamProvider<List<GroceryItem>> {
  /// Every item at every store.
  GroceryItemsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'groceryItemsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$groceryItemsHash();

  @$internal
  @override
  $StreamProviderElement<List<GroceryItem>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<GroceryItem>> create(Ref ref) {
    return groceryItems(ref);
  }
}

String _$groceryItemsHash() => r'14e69ba22cde50548361650b98b6f03f5720361b';

/// The items at [storeId].

@ProviderFor(storeItems)
final storeItemsProvider = StoreItemsFamily._();

/// The items at [storeId].

final class StoreItemsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<GroceryItem>>,
          AsyncValue<List<GroceryItem>>,
          AsyncValue<List<GroceryItem>>
        >
    with $Provider<AsyncValue<List<GroceryItem>>> {
  /// The items at [storeId].
  StoreItemsProvider._({
    required StoreItemsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'storeItemsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$storeItemsHash();

  @override
  String toString() {
    return r'storeItemsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<AsyncValue<List<GroceryItem>>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AsyncValue<List<GroceryItem>> create(Ref ref) {
    final argument = this.argument as String;
    return storeItems(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<List<GroceryItem>> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<List<GroceryItem>>>(
        value,
      ),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is StoreItemsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$storeItemsHash() => r'bf14819a4c007ea3b87eedd3c4973fa71b819c0f';

/// The items at [storeId].

final class StoreItemsFamily extends $Family
    with $FunctionalFamilyOverride<AsyncValue<List<GroceryItem>>, String> {
  StoreItemsFamily._()
    : super(
        retry: null,
        name: r'storeItemsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The items at [storeId].

  StoreItemsProvider call(String storeId) =>
      StoreItemsProvider._(argument: storeId, from: this);

  @override
  String toString() => r'storeItemsProvider';
}

/// The lines of [storeId]'s list, in the order Mom picked. Loading until
/// both the items and her saved sort are read, so the list doesn't open in
/// one order and jump to another.

@ProviderFor(storeLines)
final storeLinesProvider = StoreLinesFamily._();

/// The lines of [storeId]'s list, in the order Mom picked. Loading until
/// both the items and her saved sort are read, so the list doesn't open in
/// one order and jump to another.

final class StoreLinesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ListLine>>,
          AsyncValue<List<ListLine>>,
          AsyncValue<List<ListLine>>
        >
    with $Provider<AsyncValue<List<ListLine>>> {
  /// The lines of [storeId]'s list, in the order Mom picked. Loading until
  /// both the items and her saved sort are read, so the list doesn't open in
  /// one order and jump to another.
  StoreLinesProvider._({
    required StoreLinesFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'storeLinesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$storeLinesHash();

  @override
  String toString() {
    return r'storeLinesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<AsyncValue<List<ListLine>>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AsyncValue<List<ListLine>> create(Ref ref) {
    final argument = this.argument as String;
    return storeLines(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<List<ListLine>> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<List<ListLine>>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is StoreLinesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$storeLinesHash() => r'72414658f379a304c475c78234c7a33d49539e6c';

/// The lines of [storeId]'s list, in the order Mom picked. Loading until
/// both the items and her saved sort are read, so the list doesn't open in
/// one order and jump to another.

final class StoreLinesFamily extends $Family
    with $FunctionalFamilyOverride<AsyncValue<List<ListLine>>, String> {
  StoreLinesFamily._()
    : super(
        retry: null,
        name: r'storeLinesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The lines of [storeId]'s list, in the order Mom picked. Loading until
  /// both the items and her saved sort are read, so the list doesn't open in
  /// one order and jump to another.

  StoreLinesProvider call(String storeId) =>
      StoreLinesProvider._(argument: storeId, from: this);

  @override
  String toString() => r'storeLinesProvider';
}

/// Up to [limit] previously entered names matching [query] at [storeId].
/// See [itemSuggestions].

@ProviderFor(itemSuggestionsFor)
final itemSuggestionsForProvider = ItemSuggestionsForFamily._();

/// Up to [limit] previously entered names matching [query] at [storeId].
/// See [itemSuggestions].

final class ItemSuggestionsForProvider
    extends
        $FunctionalProvider<
          List<ItemSuggestion>,
          List<ItemSuggestion>,
          List<ItemSuggestion>
        >
    with $Provider<List<ItemSuggestion>> {
  /// Up to [limit] previously entered names matching [query] at [storeId].
  /// See [itemSuggestions].
  ItemSuggestionsForProvider._({
    required ItemSuggestionsForFamily super.from,
    required ({String storeId, String query, int limit}) super.argument,
  }) : super(
         retry: null,
         name: r'itemSuggestionsForProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$itemSuggestionsForHash();

  @override
  String toString() {
    return r'itemSuggestionsForProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $ProviderElement<List<ItemSuggestion>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<ItemSuggestion> create(Ref ref) {
    final argument =
        this.argument as ({String storeId, String query, int limit});
    return itemSuggestionsFor(
      ref,
      storeId: argument.storeId,
      query: argument.query,
      limit: argument.limit,
    );
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<ItemSuggestion> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<ItemSuggestion>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ItemSuggestionsForProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$itemSuggestionsForHash() =>
    r'67602c1447770831e15a6c12a989d41d988edb47';

/// Up to [limit] previously entered names matching [query] at [storeId].
/// See [itemSuggestions].

final class ItemSuggestionsForFamily extends $Family
    with
        $FunctionalFamilyOverride<
          List<ItemSuggestion>,
          ({String storeId, String query, int limit})
        > {
  ItemSuggestionsForFamily._()
    : super(
        retry: null,
        name: r'itemSuggestionsForProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Up to [limit] previously entered names matching [query] at [storeId].
  /// See [itemSuggestions].

  ItemSuggestionsForProvider call({
    required String storeId,
    required String query,
    int limit = 3,
  }) => ItemSuggestionsForProvider._(
    argument: (storeId: storeId, query: query, limit: limit),
    from: this,
  );

  @override
  String toString() => r'itemSuggestionsForProvider';
}
