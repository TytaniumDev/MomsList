// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_sort_setting.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the list's sort is saved on this phone.

@ProviderFor(itemSortStorage)
final itemSortStorageProvider = ItemSortStorageProvider._();

/// Where the list's sort is saved on this phone.

final class ItemSortStorageProvider
    extends
        $FunctionalProvider<ItemSortStorage, ItemSortStorage, ItemSortStorage>
    with $Provider<ItemSortStorage> {
  /// Where the list's sort is saved on this phone.
  ItemSortStorageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'itemSortStorageProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$itemSortStorageHash();

  @$internal
  @override
  $ProviderElement<ItemSortStorage> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ItemSortStorage create(Ref ref) {
    return itemSortStorage(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ItemSortStorage value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ItemSortStorage>(value),
    );
  }
}

String _$itemSortStorageHash() => r'cc0539fc535a467bd46baa2997a6bb57043f16f8';

/// How every list is sorted: the sort saved on this phone, or
/// [ItemSort.initial] if none was saved or it couldn't be read. App-wide,
/// so each list opens the way Mom left the last one.

@ProviderFor(ItemSortSetting)
final itemSortSettingProvider = ItemSortSettingProvider._();

/// How every list is sorted: the sort saved on this phone, or
/// [ItemSort.initial] if none was saved or it couldn't be read. App-wide,
/// so each list opens the way Mom left the last one.
final class ItemSortSettingProvider
    extends $AsyncNotifierProvider<ItemSortSetting, ItemSort> {
  /// How every list is sorted: the sort saved on this phone, or
  /// [ItemSort.initial] if none was saved or it couldn't be read. App-wide,
  /// so each list opens the way Mom left the last one.
  ItemSortSettingProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'itemSortSettingProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$itemSortSettingHash();

  @$internal
  @override
  ItemSortSetting create() => ItemSortSetting();
}

String _$itemSortSettingHash() => r'568025f5bc7e0348f778f01f12667cc19efa5259';

/// How every list is sorted: the sort saved on this phone, or
/// [ItemSort.initial] if none was saved or it couldn't be read. App-wide,
/// so each list opens the way Mom left the last one.

abstract class _$ItemSortSetting extends $AsyncNotifier<ItemSort> {
  FutureOr<ItemSort> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<ItemSort>, ItemSort>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ItemSort>, ItemSort>,
              AsyncValue<ItemSort>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
