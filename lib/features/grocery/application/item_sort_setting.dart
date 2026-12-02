import 'dart:async';

import 'package:moms_list/features/grocery/data/item_sort_storage.dart';
import 'package:moms_list/features/grocery/domain/item_sort.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'item_sort_setting.g.dart';

/// Where the list's sort is saved on this phone.
@Riverpod(keepAlive: true)
ItemSortStorage itemSortStorage(Ref ref) => ItemSortStorage();

/// How every list is sorted: the sort saved on this phone, or
/// [ItemSort.initial] if none was saved or it couldn't be read. App-wide,
/// so each list opens the way Mom left the last one.
@Riverpod(keepAlive: true)
class ItemSortSetting extends _$ItemSortSetting {
  @override
  Future<ItemSort> build() async {
    try {
      return await ref.watch(itemSortStorageProvider).read() ??
          ItemSort.initial;
    } on Object {
      return ItemSort.initial;
    }
  }

  /// Sorts every list by [sort] and saves it for next time.
  void select(ItemSort sort) {
    state = AsyncData(sort);
    unawaited(ref.read(itemSortStorageProvider).write(sort));
  }
}
