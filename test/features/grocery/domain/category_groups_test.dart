import 'package:flutter_test/flutter_test.dart';
import 'package:moms_list/features/grocery/domain/category_groups.dart';
import 'package:moms_list/features/grocery/domain/grocery_item.dart';
import 'package:moms_list/features/grocery/domain/item_category.dart';

void main() {
  group('groupByCategory', () {
    GroceryItem item(String name, [ItemCategory? category]) => GroceryItem(
      id: name,
      storeId: 's',
      name: name,
      checked: false,
      addedAt: DateTime(2026, 11, 28),
      category: category,
    );

    test('puts items without a category first, then categories in order', () {
      final groups = groupByCategory([
        item('Butter', .dairyAndEggs),
        item('Bananas', .produce),
        item('Candles'),
        item('Milk', .dairyAndEggs),
      ]);

      expect(
        [
          for (final (:category, :items) in groups)
            '${category?.name}: ${items.map((item) => item.name).join(', ')}',
        ],
        ['null: Candles', 'produce: Bananas', 'dairyAndEggs: Butter, Milk'],
      );
    });

    test('is empty for no items', () {
      expect(groupByCategory(const []), isEmpty);
    });
  });
}
