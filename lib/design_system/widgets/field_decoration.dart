import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/theme/app_palette.dart';
import 'package:moms_list/design_system/tokens/app_spacing.dart';

/// The look of every text box on a page or dialog: a soft fill with a
/// thin edge that turns into the accent when focused, and [hintText] in
/// muted ink. The box in the header is an `EntryRow` instead.
///
/// A one-line box is at least as tall as the buttons beside it.
InputDecoration fieldDecoration(
  BuildContext context, {
  required String hintText,
}) {
  final theme = Theme.of(context);
  final border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppRadii.sm),
    borderSide: BorderSide(color: AppPalette.of(context).fieldEdge),
  );
  return InputDecoration(
    hintText: hintText,
    isDense: true,
    filled: true,
    fillColor: AppPalette.of(context).field,
    hintStyle: theme.textTheme.bodyLarge?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    ),
    contentPadding: const EdgeInsets.symmetric(
      horizontal: AppSpacing.row,
      vertical: AppSpacing.row,
    ),
    border: border,
    enabledBorder: border,
    // Navy in light mode, light blue in dark.
    focusedBorder: border.copyWith(
      borderSide: BorderSide(
        color: theme.colorScheme.primary,
        width: AppStrokes.focus,
      ),
    ),
  );
}
