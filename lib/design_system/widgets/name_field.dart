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
    this.focusNode,
    super.key,
  });

  final TextEditingController controller;
  final FocusNode? focusNode;
  final String hintText;
  final ValueChanged<String> onSubmitted;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      focusNode: focusNode,
      autofocus: true,
      onSubmitted: onSubmitted,
      textCapitalization: TextCapitalization.sentences,
      textInputAction: TextInputAction.done,
      style: Theme.of(context).textTheme.bodyLarge,
      decoration: fieldDecoration(context, hintText: hintText),
    );
  }
}
