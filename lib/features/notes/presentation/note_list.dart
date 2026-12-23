import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';
import 'package:moms_list/features/grocery/grocery.dart';
import 'package:moms_list/features/notes/presentation/note_tile.dart';
import 'package:moms_list/features/notes/presentation/open_note.dart';
import 'package:moms_list/l10n/l10n.dart';

/// Every one of Mom's [notes], both checklists and plain text, each opening
/// on its own page. Before there are any, it says how to add one.
class NoteList extends StatelessWidget {
  const new({required this.notes, super.key});

  final List<Store> notes;

  @override
  Widget build(BuildContext context) {
    return SwipeToDeleteGroup(
      child: ListView(
        // Room to scroll the last row out from under the + button.
        padding: const EdgeInsets.only(bottom: AddButton.clearance),
        children: [
          if (notes.isEmpty)
            EmptyState(message: context.l10n.noNotesMessage)
          else
            GlidingColumn(
              children: [
                for (final note in notes)
                  NoteTile(
                    key: ValueKey(note.id),
                    note: note,
                    onTap: () =>
                        openNote(context, id: note.id, kind: note.kind),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
