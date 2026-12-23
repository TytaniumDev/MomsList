import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/tokens/app_spacing.dart';
import 'package:moms_list/design_system/widgets/list_row.dart';

/// A dialog of choices opened from a header's ⋮ button, such as how to
/// sort the list: the [title], one [MenuOption] per line, and a button
/// to close it without choosing.
///
/// Each option closes the dialog itself once it's done. The options
/// scroll at large text sizes.
class MenuDialog extends StatelessWidget {
  const new({
    required this.title,
    required this.options,
    required this.closeLabel,
    super.key,
  });

  final String title;

  /// Usually [MenuOption]s.
  final List<Widget> options;

  /// Closes the dialog, such as "Close".
  final String closeLabel;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      // Its own padding, since AlertDialog shrinks titlePadding as text
      // grows and the title would no longer line up with the options.
      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.inset),
        child: Text(title),
      ),
      titlePadding: const EdgeInsets.only(top: AppSpacing.dialog),
      scrollable: true,
      insetPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.row,
        vertical: AppSpacing.dialog,
      ),
      contentPadding: const EdgeInsets.only(top: AppSpacing.row),
      content: Column(children: options),
      actions: [
        TextButton(
          onPressed: Navigator.of(context).pop,
          child: Text(closeLabel),
        ),
      ],
    );
  }
}

/// One choice in a [MenuDialog], such as "Alphabetically", with a second
/// line saying what tapping it will do, such as "Tap for Z to A". The
/// [selected] option, such as the list's current sort, has a check mark.
class MenuOption extends StatelessWidget {
  const new({
    required this.label,
    required this.detail,
    required this.onTap,
    this.selected = false,
    super.key,
  });

  final String label;

  /// What tapping does, in the muted ink.
  final String detail;
  final VoidCallback onTap;
  final bool selected;

  static const double _iconSize = 20;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      selected: selected,
      button: true,
      child: ListRow(
        onTap: onTap,
        child: Row(
          spacing: AppSpacing.sm,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: theme.textTheme.bodyLarge),
                  Text(
                    detail,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            if (selected)
              Icon(
                Icons.check,
                size: MediaQuery.textScalerOf(context).scale(_iconSize),
                color: theme.colorScheme.primary,
              ),
          ],
        ),
      ),
    );
  }
}
