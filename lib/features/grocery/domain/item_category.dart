/// The aisle an item is in. Lists group items by category, in this order,
/// which follows a walk through a typical store.
enum ItemCategory() {
  produce,
  meatAndFish,
  dairyAndEggs,
  bakery,
  frozen,
  pantry,
  snacks,
  drinks,
  household,
  other;

  /// The category saved as [name], or null for none or one this version
  /// doesn't know.
  static ItemCategory? fromName(String? name) {
    for (final category in values) {
      if (category.name == name) return category;
    }
    return null;
  }
}
