import 'package:flutter_test/flutter_test.dart';
import 'package:moms_list/features/grocery/domain/grocery_item.dart';
import 'package:moms_list/features/grocery/domain/item_category.dart';
import 'package:moms_list/features/grocery/domain/item_sort.dart';
import 'package:moms_list/features/grocery/domain/list_lines.dart';

void main() {
  GroceryItem item(
    String name, {
    bool checked = false,
    ItemCategory? category,
  }) => GroceryItem(
    id: name,
    storeId: 's',
    name: name,
    checked: checked,
    addedAt: DateTime(2026, 12, 2),
    category: category,
  );

  // Bread and apples are checked off; eggs and milk are dairy.
  final items = [
    item('Milk', category: ItemCategory.dairyAndEggs),
    item('bread', checked: true, category: ItemCategory.bakery),
    item('Eggs', category: ItemCategory.dairyAndEggs),
    item('Apples', checked: true),
    item('Zucchini'),
  ];

  /// Each line as text, so the order is easy to read.
  List<String> describe(List<ListLine> lines) => [
    for (final line in lines)
      switch (line) {
        ItemLine(:final item) => item.name,
        CategoryLine(:final category) => '# ${category.name}',
        GotItLine(:final count) => 'Got it ($count)',
        NothingToGetLine() => 'Nothing to get',
      },
  ];

  group('listLines', () {
    test('by category: groups to get, then checked A to Z', () {
      expect(describe(listLines(items, ItemSort.byCategory)), [
        'Zucchini',
        '# dairyAndEggs',
        'Eggs',
        'Milk',
        'Got it (2)',
        'Apples',
        'bread',
      ]);
    });

    test('unchecked first: to get A to Z, then checked A to Z', () {
      expect(describe(listLines(items, ItemSort.uncheckedFirst)), [
        'Eggs',
        'Milk',
        'Zucchini',
        'Got it (2)',
        'Apples',
        'bread',
      ]);
    });

    test('checked first: checked A to Z, then to get A to Z', () {
      expect(describe(listLines(items, ItemSort.checkedFirst)), [
        'Got it (2)',
        'Apples',
        'bread',
        'Eggs',
        'Milk',
        'Zucchini',
      ]);
    });

    test('A to Z mixes checked items in, ignoring case', () {
      expect(describe(listLines(items, ItemSort.aToZ)), [
        'Apples',
        'bread',
        'Eggs',
        'Milk',
        'Zucchini',
      ]);
    });

    test('Z to A is A to Z backwards', () {
      expect(describe(listLines(items, ItemSort.zToA)), [
        'Zucchini',
        'Milk',
        'Eggs',
        'bread',
        'Apples',
      ]);
    });

    test('says when there is nothing to get', () {
      final allGot = [item('Bread', checked: true)];

      for (final sort in [ItemSort.byCategory, ItemSort.uncheckedFirst]) {
        expect(describe(listLines(allGot, sort)), [
          'Nothing to get',
          'Got it (1)',
          'Bread',
        ]);
      }
      expect(describe(listLines(allGot, ItemSort.checkedFirst)), [
        'Got it (1)',
        'Bread',
        'Nothing to get',
      ]);
      for (final sort in [ItemSort.aToZ, ItemSort.zToA]) {
        expect(describe(listLines(allGot, sort)), ['Nothing to get', 'Bread']);
      }
    });

    test('has no Got it heading before anything is checked', () {
      expect(describe(listLines([item('Milk')], ItemSort.uncheckedFirst)), [
        'Milk',
      ]);
    });
  });
}
