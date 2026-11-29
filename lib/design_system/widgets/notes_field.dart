import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/widgets/field_decoration.dart';

/// A text box for a few lines of notes. Three lines tall to start, and it
/// grows as Mom types more.
class NotesField extends StatelessWidget {
  const new({required this.controller, required this.hintText, super.key});

  final TextEditingController controller;

  /// Shown while the box is empty, such as "Like: 2%, the big jug".
  final String hintText;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      minLines: 3,
      maxLines: null,
      keyboardType: TextInputType.multiline,
      textCapitalization: TextCapitalization.sentences,
      style: Theme.of(context).textTheme.bodyLarge,
      decoration: fieldDecoration(context, hintText: hintText),
    );
  }
}
