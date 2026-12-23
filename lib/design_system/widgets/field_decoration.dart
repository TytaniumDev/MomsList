import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/theme/app_palette.dart';
import 'package:moms_list/design_system/tokens/app_spacing.dart';

/// The look of every text box on a page or dialog: a soft fill with a
/// thin edge that turns into the accent when focused, and [hintText] in
/// muted ink. The box in the header is an `EntryRow` instead.
///
/// A one-line box is at least 48 tall, as tall as the buttons beside it.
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
    contentPadding: EdgeInsets.symmetric(
      horizontal: AppSpacing.row,
      vertical: fieldVerticalPadding(context),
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

/// Fills a one-line box up to the tap target's height, and never goes under
/// a list row's padding when the text is larger.
double fieldVerticalPadding(BuildContext context) {
  final style = Theme.of(context).textTheme.bodyLarge!;
  final lineHeight =
      MediaQuery.textScalerOf(context).scale(style.fontSize!) * style.height!;
  return math.max(AppSpacing.row, (AppSpacing.tapTarget - lineHeight) / 2);
}
