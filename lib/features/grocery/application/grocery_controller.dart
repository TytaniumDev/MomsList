import 'dart:async';

import 'package:moms_list/features/grocery/application/grocery_providers.dart';
import 'package:moms_list/features/grocery/domain/grocery_repository.dart';
import 'package:moms_list/features/grocery/domain/item_category.dart';
import 'package:moms_list/features/grocery/domain/list_kind.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:uuid/uuid.dart';

part 'grocery_controller.g.dart';

/// Changes Mom's stores and items.
///
/// Each change shows on screen at once, through the providers' streams.
/// Saving to the server happens in the background, even offline, so callers
/// don't wait; a save that fails is sent to Sentry.
@riverpod
class GroceryController extends _$GroceryController {
  static const _uuid = Uuid();

  @override
  void build() {}

  /// Adds a list of [kind] called [name] and returns its id, so the UI can
  /// open it.
  String addStore(String name, {ListKind kind = ListKind.groceries}) {
    final id = _uuid.v4();
    _save((repository) => repository.addStore(id: id, name: name, kind: kind));
    return id;
  }

  void renameStore(String id, String name) =>
      _save((repository) => repository.renameStore(id: id, name: name));

  /// Saves what's written in a text note.
  void updateText(String id, String text) =>
      _save((repository) => repository.updateText(id: id, text: text));

  void deleteStore(String id) =>
      _save((repository) => repository.deleteStore(id));

  /// Adds [name] to the store's list, or un-checks it if it was added
  /// before.
  void addItem({required String storeId, required String name}) {
    if (name.trim().isEmpty) return;
    _save((repository) => repository.addItem(storeId: storeId, name: name));
  }

  void setChecked(String itemId, {required bool checked}) =>
      _save((repository) => repository.setChecked(itemId, checked: checked));

  /// Sets the item's category, how many to get and its notes.
  void updateDetails(
    String itemId, {
    required ItemCategory? category,
    required int quantity,
    required String notes,
  }) => _save(
    (repository) => repository.updateDetails(
      itemId,
      category: category,
      quantity: quantity,
      notes: notes,
    ),
  );

  void deleteItem(String itemId) =>
      _save((repository) => repository.deleteItem(itemId));

  void _save(Future<void> Function(GroceryRepository repository) change) {
    final repository = ref.read(groceryRepositoryProvider);
    unawaited(
      change(repository).catchError(
        (Object error, StackTrace stackTrace) =>
            Sentry.captureException(error, stackTrace: stackTrace),
      ),
    );
  }
}
