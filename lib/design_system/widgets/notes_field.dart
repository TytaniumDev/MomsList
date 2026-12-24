import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/widgets/field_decoration.dart';
import 'package:moms_list/design_system/widgets/labeled_field.dart';

/// A text box for a few lines of notes. Three lines tall to start, and it
/// grows as Mom types more.
class NotesField extends StatelessWidget {
  const new({required this.label, required this.controller, super.key});

  /// Shown above the box, such as "Notes".
  final String label;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return LabeledField(
      label: label,
      child: TextField(
        controller: controller,
        minLines: 3,
        maxLines: null,
        keyboardType: TextInputType.multiline,
        textCapitalization: TextCapitalization.sentences,
        style: Theme.of(context).textTheme.bodyLarge,
        decoration: fieldDecoration(context),
      ),
    );
  }
}
