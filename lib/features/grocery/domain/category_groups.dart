import 'package:moms_list/features/grocery/domain/grocery_item.dart';
import 'package:moms_list/features/grocery/domain/item_category.dart';

/// Items that share a `category`, or that have none yet when it's null.
typedef CategoryGroup = ({ItemCategory? category, List<GroceryItem> items});

/// [items] grouped by category: first the ones without a category, then
/// one group per category in [ItemCategory] order. Empty groups are left
/// out, and each group keeps the order [items] came in.
List<CategoryGroup> groupByCategory(Iterable<GroceryItem> items) {
  final byCategory = <ItemCategory?, List<GroceryItem>>{};
  for (final item in items) {
    (byCategory[item.category] ??= []).add(item);
  }
  return [
    for (final category in <ItemCategory?>[null, ...ItemCategory.values])
      if (byCategory[category] case final items?)
        (category: category, items: items),
  ];
}
