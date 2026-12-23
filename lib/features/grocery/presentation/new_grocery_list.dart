import 'package:material_ui/material_ui.dart';
import 'package:moms_list/features/grocery/domain/list_kind.dart';
import 'package:moms_list/features/grocery/presentation/new_list_dialog.dart';
import 'package:moms_list/features/grocery/presentation/store_page.dart';
import 'package:moms_list/l10n/l10n.dart';

/// Asks for a store's name, such as Costco, then opens its new list.
Future<void> addGroceryList(BuildContext context) async {
  final l10n = context.l10n;
  final added = await showNewListDialog(
    context,
    title: l10n.newGroceryListTitle,
    nameHint: l10n.newGroceryListHint,
    kinds: const [ListKind.groceries],
  );
  if (added != null && context.mounted) openStorePage(context, added.id);
}
