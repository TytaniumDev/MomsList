import 'package:material_ui/material_ui.dart';
import 'package:moms_list/features/grocery/domain/list_kind.dart';
import 'package:moms_list/features/grocery/presentation/sort_dialog.dart';
import 'package:moms_list/l10n/l10n.dart';

/// The ⋮ header button on a list of [kind]. It opens the [SortDialog].
class SortButton extends StatelessWidget {
  const new({required this.kind, super.key});

  final ListKind kind;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.more_vert),
      tooltip: context.l10n.moreOptionsTooltip,
      onPressed: () => showSortDialog(context, kind),
    );
  }
}
