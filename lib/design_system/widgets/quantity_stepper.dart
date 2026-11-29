import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/theme/notepad_colors.dart';
import 'package:moms_list/design_system/tokens/app_spacing.dart';

/// How many of something, with − and + buttons either side: a
/// `paper-field` box with a 2px ink border, the number big and bold in
/// the middle.
///
/// The − button is off at [min] and the + button at [max].
class QuantityStepper extends StatelessWidget {
  const new({
    required this.value,
    required this.onChanged,
    required this.decreaseLabel,
    required this.increaseLabel,
    this.min = 1,
    this.max = 99,
    super.key,
  });

  final int value;
  final ValueChanged<int> onChanged;

  /// Tooltip and VoiceOver label of the − button, such as "One less".
  final String decreaseLabel;

  /// Tooltip and VoiceOver label of the + button, such as "One more".
  final String increaseLabel;

  final int min;
  final int max;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ink = theme.colorScheme.onSurface;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: NotepadColors.of(context).paperField,
        border: Border.all(color: ink, width: AppStrokes.field),
        borderRadius: BorderRadius.circular(AppRadii.sm),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: value > min ? () => onChanged(value - 1) : null,
            tooltip: decreaseLabel,
            color: ink,
            icon: const Icon(Icons.remove),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(minWidth: AppSpacing.tapTarget),
            child: Semantics(
              liveRegion: true,
              child: Text(
                '$value',
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall,
              ),
            ),
          ),
          IconButton(
            onPressed: value < max ? () => onChanged(value + 1) : null,
            tooltip: increaseLabel,
            color: ink,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
