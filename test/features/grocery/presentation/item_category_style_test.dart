import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';
import 'package:moms_list/features/grocery/domain/item_category.dart';
import 'package:moms_list/features/grocery/presentation/item_category_style.dart';
import 'package:moms_list/l10n/l10n.dart';

void main() {
  group('ItemCategoryStyle', () {
    final l10n = lookupAppLocalizations(const Locale('en'));

    test('names every category in words', () {
      expect(
        [for (final category in ItemCategory.values) category.label(l10n)],
        [
          'Produce',
          'Meat & fish',
          'Dairy & eggs',
          'Bakery',
          'Frozen',
          'Pantry',
          'Snacks',
          'Drinks',
          'Household',
          'Other',
        ],
      );
    });

    test('gives each category but Other its own marker', () {
      final markers = [
        for (final category in ItemCategory.values) category.marker,
      ];

      expect(ItemCategory.other.marker, isNull);
      expect(
        markers.nonNulls.toSet(),
        hasLength(ItemCategory.values.length - 1),
      );
      expect(markers.nonNulls.toSet(), MarkerColor.values.toSet());
    });
  });
}
