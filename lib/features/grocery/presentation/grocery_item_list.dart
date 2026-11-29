import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';
import 'package:moms_list/features/grocery/application/grocery_providers.dart';
import 'package:moms_list/features/grocery/domain/category_groups.dart';
import 'package:moms_list/features/grocery/domain/grocery_item.dart';
import 'package:moms_list/features/grocery/domain/item_category.dart';
import 'package:moms_list/features/grocery/presentation/grocery_item_tile.dart';
import 'package:moms_list/features/grocery/presentation/item_category_style.dart';
import 'package:moms_list/l10n/l10n.dart';

/// Every item at [storeId]: what to get at the top, grouped under a heading
/// per category (items without one first, with no heading), then
/// everything already checked off under a "Got it" heading. Checking an
/// item off glides it down to Got it, putting it back glides it up, and
/// changing its category glides it to its new group.
class GroceryItemList extends ConsumerWidget {
  const new({required this.storeId, super.key});

  final String storeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final items = ref.watch(storeItemsProvider(storeId)).value ?? const [];
    final toGet = items.where((item) => !item.checked).toList();
    final gotIt = items.where((item) => item.checked).toList();

    return MarginLine(
      child: SingleChildScrollView(
        child: GlidingColumn(
          children: [
            for (final (:category, :items) in groupByCategory(toGet)) ...[
              if (category != null) _heading(context, category),
              for (final item in items) _tile(item),
            ],
            if (toGet.isEmpty)
              EmptyState(key: _emptyKey, message: l10n.groceryListEmptyMessage),
            if (gotIt.isNotEmpty)
              GotItBand(key: _gotItKey, label: l10n.gotItHeading(gotIt.length)),
            for (final item in gotIt) _tile(item),
          ],
        ),
      ),
    );
  }

  // Typed by widget, so they can't match an item's `ValueKey<String>`.
  static const Key _emptyKey = ValueKey(EmptyState);
  static const Key _gotItKey = ValueKey(GotItBand);

  // Keyed by category, so it can't match an item's `ValueKey<String>`.
  static Widget _heading(BuildContext context, ItemCategory category) =>
      CategoryHeading(
        key: ValueKey(category),
        label: category.label(context.l10n),
        marker: category.marker,
      );

  Widget _tile(GroceryItem item) =>
      GroceryItemTile(key: ValueKey(item.id), item: item);
}
