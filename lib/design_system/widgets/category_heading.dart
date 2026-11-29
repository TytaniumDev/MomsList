import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/theme/notepad_colors.dart';
import 'package:moms_list/design_system/tokens/app_spacing.dart';
import 'package:moms_list/design_system/tokens/marker_color.dart';

/// The heading above a group of lines on a list, such as "Dairy & eggs":
/// `section-label` text on the paper with an ink rule under it, and the
/// group's [marker] stripe down the left edge.
///
/// Lighter than the `GotItBand`, so the groups read as parts of one list.
/// It's marked as a heading for VoiceOver.
class CategoryHeading extends StatelessWidget {
  const new({required this.label, this.marker, super.key});

  final String label;

  /// The stripe down the left edge, matching the group's rows.
  final MarkerColor? marker;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final marker = this.marker;
    return Container(
      width: double.infinity,
      padding: EdgeInsetsDirectional.fromSTEB(
        marker == null
            ? AppSpacing.textInset
            : AppSpacing.textInset - AppStrokes.marker,
        AppSpacing.row,
        AppSpacing.row,
        AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: BorderDirectional(
          start: marker == null
              ? BorderSide.none
              : BorderSide(
                  color: NotepadColors.of(context).marker(marker),
                  width: AppStrokes.marker,
                ),
          bottom: BorderSide(
            color: theme.colorScheme.onSurface,
            width: AppStrokes.rule,
          ),
        ),
      ),
      child: Semantics(
        header: true,
        child: Text(label, style: theme.textTheme.titleSmall),
      ),
    );
  }
}
