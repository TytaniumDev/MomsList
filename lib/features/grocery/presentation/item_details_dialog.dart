import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';
import 'package:moms_list/features/grocery/application/grocery_controller.dart';
import 'package:moms_list/features/grocery/application/grocery_providers.dart';
import 'package:moms_list/features/grocery/domain/grocery_item.dart';
import 'package:moms_list/features/grocery/domain/item_category.dart';
import 'package:moms_list/features/grocery/presentation/item_category_style.dart';
import 'package:moms_list/l10n/l10n.dart';

/// Opens [ItemDetailsDialog] for [item].
Future<void> showItemDetailsDialog(BuildContext context, GroceryItem item) =>
    showDialog<void>(
      context: context,
      builder: (context) => ItemDetailsDialog(item: item),
    );

/// Changes an item's category, how many to get and its notes, in that
/// order. Save keeps the changes, Cancel drops them, and Delete asks first,
/// like holding the item down. Items on a checklist have no category.
class ItemDetailsDialog extends ConsumerStatefulWidget {
  const new({required this.item, super.key});

  final GroceryItem item;

  @override
  ConsumerState<ItemDetailsDialog> createState() => _ItemDetailsDialogState();
}

class _ItemDetailsDialogState extends ConsumerState<ItemDetailsDialog> {
  late ItemCategory? _category = widget.item.category;
  late int _quantity = widget.item.quantity;
  late final _notes = TextEditingController(text: widget.item.notes);

  @override
  void dispose() {
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final list = ref.watch(storeProvider(widget.item.storeId));
    return FormDialog(
      title: widget.item.name,
      cancelLabel: l10n.itemDetailsCancelButton,
      saveLabel: l10n.itemDetailsSaveButton,
      onSave: _save,
      deleteLabel: l10n.itemDetailsDeleteButton,
      onDelete: _delete,
      children: [
        if (list?.kind.hasCategories ?? true)
          FormSection(
            label: l10n.itemDetailsCategoryLabel,
            child: ChoiceGrid(
              labels: [
                for (final category in ItemCategory.values)
                  category.label(l10n),
              ],
              selected: _category?.index,
              onSelected: (index) => setState(
                () => _category = index == null
                    ? null
                    : ItemCategory.values[index],
              ),
            ),
          ),
        FormSection(
          label: l10n.itemDetailsQuantityLabel,
          child: QuantityStepper(
            value: _quantity,
            onChanged: (quantity) => setState(() => _quantity = quantity),
            decreaseLabel: l10n.itemDetailsQuantityDecrease,
            increaseLabel: l10n.itemDetailsQuantityIncrease,
          ),
        ),
        FormSection(
          label: l10n.itemDetailsNotesLabel,
          child: NotesField(
            controller: _notes,
            hintText: l10n.itemDetailsNotesHint,
          ),
        ),
      ],
    );
  }

  void _save() {
    ref
        .read(groceryControllerProvider.notifier)
        .updateDetails(
          widget.item.id,
          category: _category,
          quantity: _quantity,
          notes: _notes.text,
        );
    Navigator.of(context).pop();
  }

  Future<void> _delete() async {
    final l10n = context.l10n;
    final delete = await showConfirmDialog(
      context,
      title: l10n.deleteItemDialogTitle(widget.item.name),
      message: l10n.deleteItemDialogMessage,
      cancelLabel: l10n.deleteItemDialogCancelButton,
      confirmLabel: l10n.deleteItemDialogConfirmButton,
    );
    if (!delete || !mounted) return;
    ref.read(groceryControllerProvider.notifier).deleteItem(widget.item.id);
    Navigator.of(context).pop();
  }
}
