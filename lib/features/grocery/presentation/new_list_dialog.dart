import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';
import 'package:moms_list/features/grocery/application/grocery_controller.dart';
import 'package:moms_list/features/grocery/domain/list_kind.dart';
import 'package:moms_list/l10n/l10n.dart';

/// A list that was just added.
typedef NewList = ({String id, ListKind kind});

/// Asks for a new list's name, and which of [kinds] it is when there is
/// more than one, then adds it. Returns the new list, or null if Mom
/// cancelled.
Future<NewList?> showNewListDialog(
  BuildContext context, {
  required String title,
  required String nameHint,
  required List<ListKind> kinds,
}) => showDialog<NewList>(
  context: context,
  builder: (_) => NewListDialog(title: title, nameHint: nameHint, kinds: kinds),
);

/// The form [showNewListDialog] shows. The first of [kinds] is picked to
/// start with. Adding without a name asks for one.
class NewListDialog extends ConsumerStatefulWidget {
  const new({
    required this.title,
    required this.nameHint,
    required this.kinds,
    super.key,
  });

  final String title;
  final String nameHint;
  final List<ListKind> kinds;

  @override
  ConsumerState<NewListDialog> createState() => _NewListDialogState();
}

class _NewListDialogState extends ConsumerState<NewListDialog> {
  final _name = TextEditingController();
  late ListKind _kind = widget.kinds.first;
  bool _nameMissing = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _add() {
    final name = _name.text.trim();
    if (name.isEmpty) return setState(() => _nameMissing = true);
    final id = ref
        .read(groceryControllerProvider.notifier)
        .addStore(name, kind: _kind);
    Navigator.of(context).pop((id: id, kind: _kind));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final kinds = widget.kinds;
    return FormDialog(
      title: widget.title,
      cancelLabel: l10n.newListCancelButton,
      saveLabel: l10n.newListAddButton,
      onSave: _add,
      children: [
        if (kinds.length > 1)
          FormSection(
            label: l10n.newListKindLabel,
            child: ChoiceGrid(
              labels: [for (final kind in kinds) _label(l10n, kind)],
              selected: kinds.indexOf(_kind),
              // Tapping the picked one again keeps it: a list needs a kind.
              onSelected: (index) {
                if (index != null) setState(() => _kind = kinds[index]);
              },
            ),
          ),
        FormSection(
          label: l10n.newListNameLabel,
          child: NameField(
            controller: _name,
            hintText: widget.nameHint,
            onSubmitted: (_) => _add(),
            errorText: _nameMissing ? l10n.newListNameMissingError : null,
          ),
        ),
      ],
    );
  }

  static String _label(AppLocalizations l10n, ListKind kind) => switch (kind) {
    ListKind.groceries => l10n.listKindGroceries,
    ListKind.checklist => l10n.listKindChecklist,
    ListKind.text => l10n.listKindText,
  };
}
