import 'package:moms_list/features/grocery/domain/list_kind.dart';

/// How a store's list is ordered, picked from the ⋮ button on the list.
enum ItemSort {
  /// Items to get grouped under a heading per category, in the order Mom
  /// walks the store, then everything checked off under "Got it".
  byCategory,

  /// Items to get A to Z, then everything checked off under "Got it".
  uncheckedFirst,

  /// Everything checked off under "Got it" first, then items to get.
  checkedFirst,

  /// Every item A to Z, checked or not.
  aToZ,

  /// Every item Z to A, checked or not.
  zToA;

  /// The order a list opens in until Mom picks another.
  static const ItemSort initial = byCategory;

  /// Whether items are ordered by whether they're checked off.
  bool get isByStatus => this == uncheckedFirst || this == checkedFirst;

  /// Whether items are ordered by name.
  bool get isAlphabetical => this == aToZ || this == zToA;

  /// This sort on a list of [kind]. Without categories there are no
  /// headings to sort into, so it's by status instead.
  ItemSort forKind(ListKind kind) =>
      this == byCategory && !kind.hasCategories ? uncheckedFirst : this;

  /// What sorting by status switches to: the other way round when the list
  /// is already sorted by status, otherwise unchecked first.
  ItemSort get nextByStatus =>
      this == uncheckedFirst ? checkedFirst : uncheckedFirst;

  /// What sorting alphabetically switches to: Z to A when the list is
  /// already A to Z, otherwise A to Z.
  ItemSort get nextAlphabetical => this == aToZ ? zToA : aToZ;
}
