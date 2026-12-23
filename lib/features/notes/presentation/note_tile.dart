import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';
import 'package:moms_list/features/grocery/grocery.dart';
import 'package:moms_list/l10n/l10n.dart';

/// A note on the Notes tab, as a [NoteRow]. Under its name, a checklist has
/// how many items are left to do, and a text note has how it starts.
/// Swiping it left deletes it.
class NoteTile extends ConsumerWidget {
  const new({required this.note, required this.onTap, super.key});

  final Store note;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isText = note.kind == ListKind.text;
    return SwipeToDeleteList(
      list: note,
      child: NoteRow(
        icon: isText ? Icons.description_outlined : Icons.checklist,
        name: note.name,
        detail: isText ? _preview(context) : _toDo(context, ref),
        onTap: onTap,
      ),
    );
  }

  String _preview(BuildContext context) {
    final text = note.text.trim();
    return text.isEmpty
        ? context.l10n.textNoteEmptyLabel
        : text.split('\n').first;
  }

  String _toDo(BuildContext context, WidgetRef ref) {
    final items = ref.watch(storeItemsProvider(note.id)).value ?? const [];
    return context.l10n.checklistItemsToDo(
      items.where((item) => !item.checked).length,
    );
  }
}
