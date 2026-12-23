import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';
import 'package:moms_list/features/feedback/feedback.dart';
import 'package:moms_list/features/grocery/grocery.dart';
import 'package:moms_list/features/notes/presentation/text_note_editor.dart';
import 'package:moms_list/l10n/l10n.dart';

/// One plain text note, opened from the Notes tab, with its name in the
/// header, a back arrow and Send feedback. Tapping the name
/// renames it, and the rest of the page is for writing.
class TextNotePage extends ConsumerWidget {
  const new({required this.noteId, super.key});

  final String noteId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final note = ref.watch(storeProvider(noteId));

    return PageScaffold(
      // Blank for the moment a just-added note takes to arrive.
      title: note?.name ?? '',
      onTitleTap: note == null
          ? null
          : () => showRenameListDialog(context, note),
      titleTapHint: context.l10n.renameTitleHint,
      actions: const [FeedbackButton()],
      body: note == null ? const SizedBox.shrink() : TextNoteEditor(note: note),
    );
  }
}
