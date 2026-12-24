import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/tokens/app_spacing.dart';
import 'package:moms_list/design_system/widgets/labeled_field.dart';

/// A whole page for writing plain text, under its [label]. It fills the
/// space it's given, so tapping anywhere under the label starts typing, and
/// scrolls once the text is longer than the page.
class NoteEditor extends StatelessWidget {
  const new({
    required this.label,
    required this.controller,
    required this.onChanged,
    super.key,
  });

  /// Shown above the text, such as "Note".
  final String label;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return LabeledField(
      label: label,
      labelPadding: const EdgeInsets.fromLTRB(
        AppSpacing.inset,
        AppSpacing.inset,
        AppSpacing.inset,
        0,
      ),
      expands: true,
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        expands: true,
        maxLines: null,
        keyboardType: TextInputType.multiline,
        textCapitalization: TextCapitalization.sentences,
        textAlignVertical: TextAlignVertical.top,
        style: Theme.of(context).textTheme.bodyLarge,
        decoration: const InputDecoration(
          border: InputBorder.none,
          contentPadding: EdgeInsets.fromLTRB(
            AppSpacing.inset,
            0,
            AppSpacing.inset,
            AppSpacing.inset,
          ),
        ),
      ),
    );
  }
}
