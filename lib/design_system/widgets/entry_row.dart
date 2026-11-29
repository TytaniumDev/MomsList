import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/tokens/app_spacing.dart';
import 'package:moms_list/design_system/widgets/field_decoration.dart';

/// The text box at the top of a list with its button beside it, for typing
/// a new item or store. Pressing return does the same as the button.
///
/// A heavy ink rule under the row separates it from the list.
class EntryRow extends StatelessWidget {
  const new({
    required this.controller,
    required this.hintText,
    required this.button,
    required this.onSubmitted,
    this.focusNode,
    super.key,
  });

  final TextEditingController controller;
  final FocusNode? focusNode;
  final String hintText;

  /// Shown beside the box: a `CoverIconButton` with an add icon, or a
  /// `FilledButton` such as "Add". It should call [onSubmitted] with the
  /// box's text.
  final Widget button;
  final ValueChanged<String> onSubmitted;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          bottom: BorderSide(
            color: theme.colorScheme.onSurface,
            width: AppStrokes.heavy,
          ),
        ),
      ),
      child: Row(
        spacing: AppSpacing.sm,
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              focusNode: focusNode,
              onSubmitted: onSubmitted,
              textCapitalization: TextCapitalization.sentences,
              textInputAction: TextInputAction.done,
              style: theme.textTheme.bodyLarge,
              decoration: fieldDecoration(context, hintText: hintText),
            ),
          ),
          button,
        ],
      ),
    );
  }
}
