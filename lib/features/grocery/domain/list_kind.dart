/// What one of Mom's lists is: a store's grocery list on the Groceries
/// tab, or a checklist or plain text note on the Notes tab.
enum ListKind() {
  /// A store's grocery list, with categories.
  groceries,

  /// Items to check off, without grocery categories.
  checklist,

  /// Plain text, with no items.
  text;

  /// Whether it goes on the Notes tab rather than Groceries.
  bool get isNote => this != groceries;

  /// Whether its items can be given a grocery category.
  bool get hasCategories => this == groceries;

  /// The kind saved as [name]. Lists saved before there were kinds, or with
  /// a kind this version doesn't know, are grocery lists.
  static ListKind fromName(String? name) {
    for (final kind in values) {
      if (kind.name == name) return kind;
    }
    return groceries;
  }
}
