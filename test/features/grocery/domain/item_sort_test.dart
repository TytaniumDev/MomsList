import 'package:flutter_test/flutter_test.dart';
import 'package:moms_list/features/grocery/domain/item_sort.dart';

void main() {
  group(ItemSort, () {
    test('starts by category', () {
      expect(ItemSort.initial, ItemSort.byCategory);
    });

    test('knows which sorts are by status or alphabetical', () {
      expect(ItemSort.values.where((sort) => sort.isByStatus), [
        ItemSort.uncheckedFirst,
        ItemSort.checkedFirst,
      ]);
      expect(ItemSort.values.where((sort) => sort.isAlphabetical), [
        ItemSort.aToZ,
        ItemSort.zToA,
      ]);
    });

    test('flips status order, or starts with unchecked first', () {
      expect(ItemSort.uncheckedFirst.nextByStatus, ItemSort.checkedFirst);
      expect(ItemSort.checkedFirst.nextByStatus, ItemSort.uncheckedFirst);
      expect(ItemSort.byCategory.nextByStatus, ItemSort.uncheckedFirst);
      expect(ItemSort.zToA.nextByStatus, ItemSort.uncheckedFirst);
    });

    test('flips alphabetical order, or starts A to Z', () {
      expect(ItemSort.aToZ.nextAlphabetical, ItemSort.zToA);
      expect(ItemSort.zToA.nextAlphabetical, ItemSort.aToZ);
      expect(ItemSort.byCategory.nextAlphabetical, ItemSort.aToZ);
      expect(ItemSort.checkedFirst.nextAlphabetical, ItemSort.aToZ);
    });
  });
}
