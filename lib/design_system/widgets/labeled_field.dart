import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/tokens/app_spacing.dart';

/// A text box with its [label] always showing above it, in
/// `section-label`. Every text box is built with one, and none has a hint:
/// words inside an empty box look like text that's already been typed.
///
/// VoiceOver reads [label] as the name of the box, so the words above it
/// aren't read a second time.
class LabeledField extends StatelessWidget {
  const new({
    required this.label,
    required this.child,
    this.labelColor,
    this.labelPadding = EdgeInsets.zero,
    this.expands = false,
    super.key,
  });

  final String label;

  /// The text box.
  final Widget child;

  /// The theme's ink when null.
  final Color? labelColor;

  /// Lines the label up with a [child] that has no edges of its own.
  final EdgeInsetsGeometry labelPadding;

  /// Whether [child] fills the height left under the label.
  final bool expands;

  @override
  Widget build(BuildContext context) {
    final field = Semantics(label: label, child: child);
    return Column(
      mainAxisSize: expands ? MainAxisSize.max : MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        ExcludeSemantics(
          child: Padding(
            padding: labelPadding,
            child: Text(
              label,
              style: Theme.of(context).textTheme.titleSmall
                  ?.copyWith(color: labelColor),
            ),
          ),
        ),
        if (expands) Expanded(child: field) else field,
      ],
    );
  }
}
