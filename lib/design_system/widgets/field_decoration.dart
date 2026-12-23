import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/theme/notepad_colors.dart';
import 'package:moms_list/design_system/tokens/app_spacing.dart';

/// The look of every text box on the pad: a lighter `paper-field` sheet
/// with a 2px ink border that turns the accent blue when focused, and
/// [hintText] in muted ink.
///
/// A one-line box is at least 48 tall, as tall as the buttons beside it.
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
    contentPadding: EdgeInsets.symmetric(
      horizontal: AppSpacing.md,
      vertical: _verticalPadding(context),
    ),
    border: border,
    enabledBorder: border,
    // The accent blue: navy in light mode, light blue in dark.
    focusedBorder: border.copyWith(
      borderSide: border.borderSide.copyWith(color: theme.colorScheme.primary),
    ),
  );
}

/// Fills a one-line box up to the tap target's height, and never goes under
/// a list row's padding when the text is larger.
double _verticalPadding(BuildContext context) {
  final style = Theme.of(context).textTheme.bodyLarge!;
  final lineHeight =
      MediaQuery.textScalerOf(context).scale(style.fontSize!) * style.height!;
  return math.max(AppSpacing.row, (AppSpacing.tapTarget - lineHeight) / 2);
}
