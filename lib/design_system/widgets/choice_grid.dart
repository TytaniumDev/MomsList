import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/theme/notepad_colors.dart';
import 'package:moms_list/design_system/tokens/app_spacing.dart';

/// Buttons for picking one of [labels], two to a row, such as an item's
/// category. The [selected] one is filled with the navy cover and a check.
///
/// Tapping a button selects it; tapping the selected one again clears the
/// choice, so [onSelected] gets null. At large text sizes the buttons
/// stack one to a row.
class ChoiceGrid extends StatelessWidget {
  const new({
    required this.labels,
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final List<String> labels;

  /// The index in [labels] of the chosen one, or null for none.
  final int? selected;

  final ValueChanged<int?> onSelected;

  /// The narrowest a button gets at text scale 1.0 before the grid drops
  /// to one column. Fits "Dairy & eggs" with its check.
  static const double minButtonWidth = 128;

  @override
  Widget build(BuildContext context) {
    final textScaler = MediaQuery.textScalerOf(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final twoFit =
            constraints.maxWidth >=
            2 * textScaler.scale(minButtonWidth) + AppSpacing.sm;
        final columns = twoFit ? 2 : 1;
        return Column(
          spacing: AppSpacing.sm,
          children: [
            for (var start = 0; start < labels.length; start += columns)
              IntrinsicHeight(
                child: Row(
                  spacing: AppSpacing.sm,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var i = start; i < start + columns; i++)
                      Expanded(
                        child: i < labels.length
                            ? _ChoiceButton(
                                label: labels[i],
                                selected: i == selected,
                                onPressed: () =>
                                    onSelected(i == selected ? null : i),
                              )
                            : const SizedBox.shrink(),
                      ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}

class _ChoiceButton extends StatelessWidget {
  const new({
    required this.label,
    required this.selected,
    required this.onPressed,
  });

  final String label;
  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final notepad = NotepadColors.of(context);
    final foreground = selected ? notepad.onCover : theme.colorScheme.onSurface;
    final edge = selected ? notepad.cover : theme.colorScheme.onSurface;

    return MergeSemantics(
      child: Semantics(
        selected: selected,
        child: OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            backgroundColor: selected ? notepad.cover : notepad.paperField,
            foregroundColor: foreground,
            side: BorderSide(color: edge, width: AppStrokes.field),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadii.sm),
            ),
            alignment: AlignmentDirectional.centerStart,
            minimumSize: const Size(0, AppSpacing.tapTarget),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.md,
            ),
            textStyle: theme.textTheme.bodyLarge?.copyWith(
              fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
            ),
          ),
          child: Row(
            spacing: AppSpacing.xs,
            children: [
              if (selected) const Icon(Icons.check, size: 20),
              Expanded(child: Text(label)),
            ],
          ),
        ),
      ),
    );
  }
}
