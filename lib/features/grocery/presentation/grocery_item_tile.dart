import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';
import 'package:moms_list/features/grocery/application/grocery_controller.dart';
import 'package:moms_list/features/grocery/domain/grocery_item.dart';
import 'package:moms_list/features/grocery/presentation/item_category_style.dart';
import 'package:moms_list/features/grocery/presentation/item_details_dialog.dart';
import 'package:moms_list/l10n/l10n.dart';

/// One item on a store's list, as an [ItemRow].
///
/// Tapping checks it off or puts it back. The pencil button at the end
/// opens its details (category, how many and notes). Holding it down
/// offers to delete it, for typos.
class GroceryItemTile extends ConsumerWidget {
  const new({
    required this.item,
    this.startsGroup = false,
    this.endsGroup = false,
    super.key,
  });

  final GroceryItem item;

  /// Whether the category's stripe starts or ends at this line.
  final bool startsGroup;
  final bool endsGroup;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return ItemRow(
      name: item.name,
      checked: item.checked,
      quantity: item.quantity > 1 ? l10n.itemQuantity(item.quantity) : null,
      notes: item.notes.isEmpty ? null : item.notes,
      marker: item.category?.marker,
      startsGroup: startsGroup,
      endsGroup: endsGroup,
      onTap: () => ref
          .read(groceryControllerProvider.notifier)
          .setChecked(item.id, checked: !item.checked),
      onLongPress: () => _confirmDelete(context, ref),
      onEdit: () => showItemDetailsDialog(context, item),
      editLabel: l10n.editItemButtonTooltip(item.name),
    );
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    final delete = await showConfirmDialog(
      context,
      title: l10n.deleteItemDialogTitle(item.name),
      message: l10n.deleteItemDialogMessage,
      cancelLabel: l10n.deleteItemDialogCancelButton,
      confirmLabel: l10n.deleteItemDialogConfirmButton,
    );
    if (delete && context.mounted) {
      ref.read(groceryControllerProvider.notifier).deleteItem(item.id);
    }
  }
}
