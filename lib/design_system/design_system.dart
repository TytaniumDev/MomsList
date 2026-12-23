/// Mom's List design system: tokens, themes and shared widgets.
///
/// The source of truth for the look is the Claude design system
/// (https://claude.ai/artifact/LAZBw61TibWwNXD6CKWv1G). Each widget here is
/// one of its components. Widgets take plain values (never entities or
/// providers) and every label is a parameter, so features pass
/// `context.l10n` strings. Features import only this file.
library;

export 'theme/app_theme.dart';
export 'theme/notepad_colors.dart';
export 'tokens/app_colors.dart';
export 'tokens/app_motion.dart';
export 'tokens/app_spacing.dart';
export 'tokens/app_text_theme.dart';
export 'tokens/marker_color.dart';
export 'widgets/app_page_route.dart';
export 'widgets/category_heading.dart';
export 'widgets/choice_grid.dart';
export 'widgets/confirm_dialog.dart';
export 'widgets/cover_icon_button.dart';
export 'widgets/empty_state.dart';
export 'widgets/entry_row.dart';
export 'widgets/fade_switcher.dart';
export 'widgets/field_decoration.dart';
export 'widgets/form_dialog.dart';
export 'widgets/form_section.dart';
export 'widgets/gliding_column.dart';
export 'widgets/got_it_band.dart';
export 'widgets/item_row.dart';
export 'widgets/keyboard_dismisser.dart';
export 'widgets/margin_line.dart';
export 'widgets/menu_dialog.dart';
export 'widgets/name_field.dart';
export 'widgets/note_editor.dart';
export 'widgets/note_row.dart';
export 'widgets/notes_field.dart';
export 'widgets/page_scaffold.dart';
export 'widgets/quantity_stepper.dart';
export 'widgets/ruled_row.dart';
export 'widgets/setting_row.dart';
export 'widgets/store_row.dart';
export 'widgets/suggestion_row.dart';
export 'widgets/swipe_to_delete.dart';
export 'widgets/tab_bar_with_add.dart';
