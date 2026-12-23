import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/widgets/field_decoration.dart';

/// A one-line text box for naming something in a dialog, such as a new
/// list. It's ready to type in as soon as the dialog opens, and pressing
/// return calls [onSubmitted].
class NameField extends StatelessWidget {
  const new({
    required this.controller,
    required this.hintText,
    required this.onSubmitted,
    this.errorText,
    super.key,
  });

  final TextEditingController controller;
  final String hintText;
  final ValueChanged<String> onSubmitted;

  /// Shown under the box when set, such as "Type a name first."
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return TextField(
      controller: controller,
      autofocus: true,
      onSubmitted: onSubmitted,
      textCapitalization: TextCapitalization.sentences,
      textInputAction: TextInputAction.done,
      style: theme.textTheme.bodyLarge,
      decoration: fieldDecoration(context, hintText: hintText).copyWith(
        errorText: errorText,
        errorStyle: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.error,
        ),
        errorMaxLines: 3,
      ),
    );
  }
}
