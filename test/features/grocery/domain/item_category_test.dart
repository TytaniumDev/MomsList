import 'package:flutter_test/flutter_test.dart';
import 'package:moms_list/features/grocery/domain/item_category.dart';

void main() {
  group(ItemCategory, () {
    test('fromName reads every saved name back', () {
      for (final category in ItemCategory.values) {
        expect(ItemCategory.fromName(category.name), category);
      }
    });

    test('fromName gives none for a missing or unknown name', () {
      expect(ItemCategory.fromName(null), isNull);
      expect(ItemCategory.fromName('spices'), isNull);
    });

    test('starts with produce, like a walk through the store', () {
      expect(ItemCategory.values.first, ItemCategory.produce);
      expect(ItemCategory.values.last, ItemCategory.other);
    });
  });
}
