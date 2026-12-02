import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';
import 'package:moms_list/features/grocery/application/item_sort_setting.dart';
import 'package:moms_list/features/grocery/domain/item_sort.dart';
import 'package:moms_list/l10n/l10n.dart';

/// Shows the [SortDialog].
Future<void> showSortDialog(BuildContext context) =>
    showDialog<void>(context: context, builder: (_) => const SortDialog());

/// Ways to sort the list: by category, by status or alphabetically. Each
/// says what tapping it will do, and the current one has a check mark.
/// Tapping status or alphabetically again flips the order round. Picking
/// one sorts every list and closes the dialog.
class SortDialog extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final sort = ref.watch(itemSortSettingProvider).value ?? ItemSort.initial;
    final byStatus = sort.nextByStatus;
    final alphabetical = sort.nextAlphabetical;

    void select(ItemSort sort) {
      ref.read(itemSortSettingProvider.notifier).select(sort);
      Navigator.of(context).pop();
    }

    return MenuDialog(
      title: l10n.sortDialogTitle,
      closeLabel: l10n.sortDialogCloseButton,
      options: [
        MenuOption(
          label: l10n.sortByCategoryLabel,
          detail: l10n.sortByCategoryDetail,
          selected: sort == ItemSort.byCategory,
          onTap: () => select(ItemSort.byCategory),
        ),
        MenuOption(
          label: l10n.sortByStatusLabel,
          detail: byStatus == ItemSort.uncheckedFirst
              ? l10n.sortUncheckedFirstDetail
              : l10n.sortCheckedFirstDetail,
          selected: sort.isByStatus,
          onTap: () => select(byStatus),
        ),
        MenuOption(
          label: l10n.sortAlphabeticallyLabel,
          detail: alphabetical == ItemSort.aToZ
              ? l10n.sortAToZDetail
              : l10n.sortZToADetail,
          selected: sort.isAlphabetical,
          onTap: () => select(alphabetical),
        ),
      ],
    );
  }
}
