import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';
import 'package:moms_list/features/grocery/application/grocery_providers.dart';
import 'package:moms_list/features/grocery/domain/list_kind.dart';
import 'package:moms_list/features/grocery/domain/list_lines.dart';
import 'package:moms_list/features/grocery/presentation/grocery_item_tile.dart';
import 'package:moms_list/features/grocery/presentation/item_category_style.dart';
import 'package:moms_list/l10n/l10n.dart';

/// Every item at [storeId], in the order Mom picked with the sort button
/// (see `listLines`). Items glide to their new places when one is checked
/// off, put back, given a new category, or the list is sorted another way.
class GroceryItemList extends ConsumerWidget {
  const new({required this.storeId, super.key});

  final String storeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lines = ref.watch(storeLinesProvider(storeId)).value ?? const [];
    final isChecklist = ref.watch(
      storeProvider(storeId).select((list) => list?.kind == ListKind.checklist),
    );

    return MarginLine(
      child: SingleChildScrollView(
        child: GlidingColumn(
          children: [
            for (final line in lines)
              _line(context, line, isChecklist: isChecklist),
          ],
        ),
      ),
    );
  }

  // Headings are keyed by their widget type or category, so they can't
  // match an item's `ValueKey<String>`.
  static Widget _line(
    BuildContext context,
    ListLine line, {
    required bool isChecklist,
  }) {
    final l10n = context.l10n;
    return switch (line) {
      ItemLine(:final item) => GroceryItemTile(
        key: ValueKey(item.id),
        item: item,
      ),
      CategoryLine(:final category) => CategoryHeading(
        key: ValueKey(category),
        label: category.label(l10n),
        marker: category.marker,
      ),
      GotItLine(:final count) => GotItBand(
        key: const ValueKey(GotItBand),
        label: isChecklist
            ? l10n.checklistDoneHeading(count)
            : l10n.gotItHeading(count),
      ),
      NothingToGetLine() => EmptyState(
        key: const ValueKey(EmptyState),
        message: isChecklist
            ? l10n.checklistEmptyMessage
            : l10n.groceryListEmptyMessage,
      ),
    };
  }
}
