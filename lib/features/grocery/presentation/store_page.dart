import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';
import 'package:moms_list/features/feedback/feedback.dart';
import 'package:moms_list/features/grocery/application/grocery_providers.dart';
import 'package:moms_list/features/grocery/domain/list_kind.dart';
import 'package:moms_list/features/grocery/presentation/grocery_list_view.dart';
import 'package:moms_list/features/grocery/presentation/rename_list_dialog.dart';
import 'package:moms_list/features/grocery/presentation/sort_button.dart';
import 'package:moms_list/l10n/l10n.dart';

/// Opens the list with [storeId] on top of the page it was picked from.
void openStorePage(BuildContext context, String storeId) =>
    Navigator.of(context)
        .push(AppPageRoute<void>(builder: (_) => StorePage(storeId: storeId)));

/// One store's list, or a checklist from the Notes tab, with its name in
/// the header, a back arrow, Send feedback, and the ⋮ button for sorting.
/// Tapping the name renames it.
class StorePage extends ConsumerWidget {
  const new({required this.storeId, super.key});

  final String storeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final store = ref.watch(storeProvider(storeId));

    return PageScaffold(
      // Blank for the moment a just-added store takes to arrive.
      title: store?.name ?? '',
      onTitleTap: store == null
          ? null
          : () => showRenameListDialog(context, store),
      titleTapHint: context.l10n.renameTitleHint,
      actions: [
        const FeedbackButton(),
        SortButton(kind: store?.kind ?? ListKind.groceries),
      ],
      body: GroceryListView(storeId: storeId),
    );
  }
}
