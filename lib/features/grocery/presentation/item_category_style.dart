import 'package:moms_list/design_system/design_system.dart';
import 'package:moms_list/features/grocery/domain/item_category.dart';
import 'package:moms_list/l10n/l10n.dart';

/// How an [ItemCategory] looks on the list: its words and its marker
/// stripe.
extension ItemCategoryStyle on ItemCategory {
  String label(AppLocalizations l10n) => switch (this) {
    .produce => l10n.categoryProduce,
    .meatAndFish => l10n.categoryMeatAndFish,
    .dairyAndEggs => l10n.categoryDairyAndEggs,
    .bakery => l10n.categoryBakery,
    .frozen => l10n.categoryFrozen,
    .pantry => l10n.categoryPantry,
    .snacks => l10n.categorySnacks,
    .drinks => l10n.categoryDrinks,
    .household => l10n.categoryHousehold,
    .other => l10n.categoryOther,
  };

  /// The stripe down the left of the category's heading and lines. Other
  /// has none, like items without a category.
  MarkerColor? get marker => switch (this) {
    .produce => .green,
    .meatAndFish => .raspberry,
    .dairyAndEggs => .blue,
    .bakery => .brown,
    .frozen => .teal,
    .pantry => .orange,
    .snacks => .purple,
    .drinks => .indigo,
    .household => .gray,
    .other => null,
  };
}
