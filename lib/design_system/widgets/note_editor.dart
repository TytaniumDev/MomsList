import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/tokens/app_spacing.dart';

/// A whole page for writing plain text. It fills the space it's given, so
/// tapping anywhere on the page starts typing, and scrolls once the text
/// is longer than the page.
class NoteEditor extends StatelessWidget {
  const new({
    required this.controller,
    required this.hintText,
    required this.onChanged,
    super.key,
  });

  final TextEditingController controller;

  /// Shown while the page is empty, such as "Write your note here".
  final String hintText;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return TextField(
      controller: controller,
      onChanged: onChanged,
      expands: true,
      maxLines: null,
      keyboardType: TextInputType.multiline,
      textCapitalization: TextCapitalization.sentences,
      textAlignVertical: TextAlignVertical.top,
      style: theme.textTheme.bodyLarge,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: theme.textTheme.bodyLarge?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
        border: InputBorder.none,
        contentPadding: const EdgeInsets.all(AppSpacing.inset),
      ),
    );
  }
}
