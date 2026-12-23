/// The notes feature's public surface. Other features import only this
/// file.
///
/// Notes are lists too, so they are saved with the grocery lists (see
/// `ListKind`); this feature is the Notes tab and the plain text page.
library;

export 'presentation/new_note.dart';
export 'presentation/note_list.dart';
export 'presentation/text_note_page.dart';
