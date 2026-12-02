import 'package:moms_list/features/grocery/domain/category_groups.dart';
import 'package:moms_list/features/grocery/domain/grocery_item.dart';
import 'package:moms_list/features/grocery/domain/item_category.dart';
import 'package:moms_list/features/grocery/domain/item_sort.dart';

/// One line of a store's list, as [listLines] lays them out.
sealed class ListLine {
  const new();
}

/// An item on the list.
final class ItemLine extends ListLine {
  const new(this.item);

  final GroceryItem item;
}

/// The heading above a category's items.
final class CategoryLine extends ListLine {
  const new(this.category);

  final ItemCategory category;
}

/// The "Got it" heading above the [count] items checked off.
final class GotItLine extends ListLine {
  const new(this.count);

  final int count;
}

/// Says there is nothing left to get.
final class NothingToGetLine extends ListLine {
  const new();
}

/// The lines of a list of [items] in [sort] order.
///
/// Sorted by category or status, items to get and checked items are kept
/// apart, with a [GotItLine] above the checked ones. Sorted alphabetically,
/// they are mixed together. Names sort ignoring case and spacing, and a
/// [NothingToGetLine] stands in for the items to get when there are none.
List<ListLine> listLines(Iterable<GroceryItem> items, ItemSort sort) {
  final sorted = items.toList()..sort(_compareNames);
  final toGet = sorted.where((item) => !item.checked).toList();
  final gotIt = sorted.where((item) => item.checked).toList();
  final toGetLines = <ListLine>[
    if (toGet.isEmpty) const NothingToGetLine(),
    if (sort == ItemSort.byCategory)
      for (final (:category, :items) in groupByCategory(toGet)) ...[
        if (category != null) CategoryLine(category),
        ...items.map(ItemLine.new),
      ]
    else
      ...toGet.map(ItemLine.new),
  ];
  final gotItLines = <ListLine>[
    if (gotIt.isNotEmpty) GotItLine(gotIt.length),
    ...gotIt.map(ItemLine.new),
  ];

  return switch (sort) {
    ItemSort.byCategory ||
    ItemSort.uncheckedFirst => [...toGetLines, ...gotItLines],
    ItemSort.checkedFirst => [...gotItLines, ...toGetLines],
    ItemSort.aToZ => [
      if (toGet.isEmpty) const NothingToGetLine(),
      ...sorted.map(ItemLine.new),
    ],
    ItemSort.zToA => [
      if (toGet.isEmpty) const NothingToGetLine(),
      ...sorted.reversed.map(ItemLine.new),
    ],
  };
}

int _compareNames(GroceryItem a, GroceryItem b) =>
    GroceryItem.normalize(a.name).compareTo(GroceryItem.normalize(b.name));
