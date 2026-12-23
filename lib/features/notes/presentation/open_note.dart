import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';
import 'package:moms_list/features/grocery/grocery.dart';
import 'package:moms_list/features/notes/presentation/text_note_page.dart';

/// Opens the note with [id] on top of the Notes tab: plain text on a
/// [TextNotePage], and a checklist on the same page as a grocery list.
void openNote(
  BuildContext context, {
  required String id,
  required ListKind kind,
}) {
  if (kind != ListKind.text) return openStorePage(context, id);
  Navigator.of(context)
      .push(AppPageRoute<void>(builder: (_) => TextNotePage(noteId: id)));
}
