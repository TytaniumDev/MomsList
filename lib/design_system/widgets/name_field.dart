import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/widgets/field_decoration.dart';
import 'package:moms_list/design_system/widgets/labeled_field.dart';

/// A one-line text box for naming something in a dialog, such as a new
/// list. It's ready to type in as soon as the dialog opens, and pressing
/// return calls [onSubmitted].
class NameField extends StatelessWidget {
  const new({
    required this.label,
    required this.controller,
    required this.onSubmitted,
    this.errorText,
    super.key,
  });

  /// Shown above the box, such as "Name".
  final String label;
  final TextEditingController controller;
  final ValueChanged<String> onSubmitted;

  /// Shown under the box when set, such as "Type a name first."
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return LabeledField(
      label: label,
      child: TextField(
        controller: controller,
        autofocus: true,
        onSubmitted: onSubmitted,
        textCapitalization: TextCapitalization.sentences,
        textInputAction: TextInputAction.done,
        style: theme.textTheme.bodyLarge,
        decoration: fieldDecoration(context).copyWith(
          errorText: errorText,
          errorStyle: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.error,
          ),
          errorMaxLines: 3,
        ),
      ),
    );
  }
}
