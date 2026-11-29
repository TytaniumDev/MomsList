import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/theme/notepad_colors.dart';
import 'package:moms_list/design_system/tokens/app_spacing.dart';

/// The look of every text box on the pad: a lighter `paper-field` sheet
/// with a 2px ink border that turns the accent blue when focused, and
/// [hintText] in muted ink.
///
/// A one-line box is 48 tall at Mom's text size, as tall as the buttons
/// beside it.
InputDecoration fieldDecoration(
  BuildContext context, {
  required String hintText,
}) {
  final theme = Theme.of(context);
  final border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppRadii.sm),
    borderSide: BorderSide(
      color: theme.colorScheme.onSurface,
      width: AppStrokes.field,
    ),
  );
  return InputDecoration(
    hintText: hintText,
    isDense: true,
    filled: true,
    fillColor: NotepadColors.of(context).paperField,
    hintStyle: theme.textTheme.bodyLarge?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    ),
    // A 24pt line plus this padding makes the box 48pt tall.
    contentPadding: const EdgeInsets.symmetric(
      horizontal: AppSpacing.md,
      vertical: AppSpacing.row,
    ),
    border: border,
    enabledBorder: border,
    // The accent blue: navy in light mode, light blue in dark.
    focusedBorder: border.copyWith(
      borderSide: border.borderSide.copyWith(color: theme.colorScheme.primary),
    ),
  );
}
