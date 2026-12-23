import 'package:flutter/foundation.dart';
import 'package:moms_list/features/grocery/domain/list_kind.dart';

/// One of Mom's lists. Most are a store she shops at, such as Costco, with
/// its own list of items; a list's [kind] says whether it is a grocery
/// list or a note.
@immutable
class const Store({
  required final String id,
  required final String name,

  /// Stores are listed in the order they were added.
  required final DateTime createdAt,
  final ListKind kind = ListKind.groceries,

  /// What's written in a [ListKind.text] note. Empty for other lists.
  final String text = '',
}) {
  @override
  bool operator ==(Object other) =>
      other is Store &&
      other.id == id &&
      other.name == name &&
      other.createdAt == createdAt &&
      other.kind == kind &&
      other.text == text;

  @override
  int get hashCode => Object.hash(id, name, createdAt, kind, text);
}
