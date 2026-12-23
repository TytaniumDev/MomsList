import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';
import 'package:moms_list/features/grocery/application/grocery_controller.dart';
import 'package:moms_list/features/grocery/domain/list_kind.dart';
import 'package:moms_list/features/grocery/domain/store.dart';
import 'package:moms_list/l10n/l10n.dart';

/// Lets Mom swipe [list]'s row to delete the whole list. It asks first,
/// since everything on the list goes with it.
class SwipeToDeleteList extends ConsumerWidget {
  const new({required this.list, required this.child, super.key});

  final Store list;

  /// The list's row, such as a `StoreRow` or `NoteRow`.
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return SwipeToDelete(
      key: ValueKey(list.id),
      deleteLabel: l10n.deleteListButton,
      confirmDelete: () => showConfirmDialog(
        context,
        title: l10n.deleteListDialogTitle(list.name),
        message: list.kind == ListKind.text
            ? l10n.deleteTextNoteDialogMessage
            : l10n.deleteListDialogMessage,
        cancelLabel: l10n.deleteListDialogCancelButton,
        confirmLabel: l10n.deleteListButton,
      ),
      onDelete: () =>
          ref.read(groceryControllerProvider.notifier).deleteStore(list.id),
      child: child,
    );
  }
}
