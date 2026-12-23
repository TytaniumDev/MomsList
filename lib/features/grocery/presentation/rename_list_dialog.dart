import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';
import 'package:moms_list/features/grocery/application/grocery_controller.dart';
import 'package:moms_list/features/grocery/domain/store.dart';
import 'package:moms_list/l10n/l10n.dart';

/// Opens [RenameListDialog] for [list].
Future<void> showRenameListDialog(BuildContext context, Store list) =>
    showDialog<void>(
      context: context,
      builder: (_) => RenameListDialog(list: list),
    );

/// Changes the name of a list or note. It starts with the current name, and
/// saving without one asks for it.
class RenameListDialog extends ConsumerStatefulWidget {
  const new({required this.list, super.key});

  final Store list;

  @override
  ConsumerState<RenameListDialog> createState() => _RenameListDialogState();
}

class _RenameListDialogState extends ConsumerState<RenameListDialog> {
  late final _name = TextEditingController(text: widget.list.name);
  bool _nameMissing = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _save() {
    final name = _name.text.trim();
    if (name.isEmpty) return setState(() => _nameMissing = true);
    ref
        .read(groceryControllerProvider.notifier)
        .renameStore(widget.list.id, name);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FormDialog(
      title: widget.list.kind.isNote
          ? l10n.renameNoteTitle
          : l10n.renameListTitle,
      cancelLabel: l10n.renameListCancelButton,
      saveLabel: l10n.renameListSaveButton,
      onSave: _save,
      children: [
        FormSection(
          label: l10n.newListNameLabel,
          child: NameField(
            controller: _name,
            hintText: '',
            onSubmitted: (_) => _save(),
            errorText: _nameMissing ? l10n.newListNameMissingError : null,
          ),
        ),
      ],
    );
  }
}
