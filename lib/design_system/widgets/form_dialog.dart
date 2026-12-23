import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/tokens/app_spacing.dart';

/// A dialog for changing something, such as an item's details: the
/// [title] in `dialog-title`, the form's [children] (usually
/// `FormSection`s), then Delete on the left and Cancel and Save on the
/// right.
///
/// Cancel closes the dialog. [onSave] and [onDelete] should close it
/// themselves once they're done. The form scrolls at large text sizes,
/// and the buttons wrap onto two lines when they don't fit on one.
class FormDialog extends StatelessWidget {
  const new({
    required this.title,
    required this.children,
    required this.cancelLabel,
    required this.saveLabel,
    required this.onSave,
    this.deleteLabel,
    this.onDelete,
    super.key,
  }) : assert(
         (deleteLabel == null) == (onDelete == null),
         'Delete needs both a label and a callback.',
       );

  final String title;
  final List<Widget> children;
  final String cancelLabel;
  final String saveLabel;
  final VoidCallback onSave;

  /// Shown on the left in the error colour when set, such as "Delete".
  final String? deleteLabel;
  final VoidCallback? onDelete;

  /// Space between the dialog and the screen's edges. Narrow, so two
  /// choices fit side by side on a 375pt screen.
  static const insetPadding = EdgeInsets.symmetric(
    horizontal: AppSpacing.row,
    vertical: AppSpacing.textInset,
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final navigator = Navigator.of(context);
    final deleteLabel = this.deleteLabel;

    return Dialog(
      insetPadding: insetPadding,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.row,
          AppSpacing.row,
          AppSpacing.row,
          AppSpacing.xs,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Text(title, style: theme.textTheme.headlineSmall),
            ),
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.row),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: AppSpacing.row + AppSpacing.xs,
                  children: children,
                ),
              ),
            ),
            Wrap(
              alignment: deleteLabel == null
                  ? WrapAlignment.end
                  : WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                if (deleteLabel != null)
                  TextButton(
                    onPressed: onDelete,
                    style: TextButton.styleFrom(
                      foregroundColor: theme.colorScheme.error,
                    ),
                    child: Text(deleteLabel),
                  ),
                Wrap(
                  spacing: AppSpacing.xs,
                  children: [
                    TextButton(
                      onPressed: navigator.pop,
                      child: Text(cancelLabel),
                    ),
                    FilledButton(onPressed: onSave, child: Text(saveLabel)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
