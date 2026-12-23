import 'package:material_ui/material_ui.dart';
import 'package:moms_list/features/grocery/grocery.dart';
import 'package:moms_list/features/notes/presentation/open_note.dart';
import 'package:moms_list/l10n/l10n.dart';

/// Asks whether the new note is a checklist or plain text and what it's
/// called, then opens it.
Future<void> addNote(BuildContext context) async {
  final l10n = context.l10n;
  final added = await showNewListDialog(
    context,
    title: l10n.newNoteTitle,
    nameHint: l10n.newNoteHint,
    kinds: const [ListKind.checklist, ListKind.text],
  );
  if (added != null && context.mounted) {
    openNote(context, id: added.id, kind: added.kind);
  }
}
