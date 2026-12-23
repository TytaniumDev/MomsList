import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/tokens/app_spacing.dart';
import 'package:moms_list/design_system/widgets/icon_tile.dart';
import 'package:moms_list/design_system/widgets/list_row.dart';

/// A note on the Notes tab: an [icon] for what kind it is, its name, a
/// second line such as "3 to do" or how the note starts, and a › at the
/// end, since tapping it opens the note.
class NoteRow extends StatelessWidget {
  const new({
    required this.icon,
    required this.name,
    required this.detail,
    required this.onTap,
    super.key,
  });

  final IconData icon;
  final String name;

  /// Cut off after two lines, since it can be the start of a long note.
  final String detail;
  final VoidCallback onTap;

  static const double _iconSize = 20;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      button: true,
      child: ListRow(
        onTap: onTap,
        leading: IconTile(icon),
        child: Row(
          spacing: AppSpacing.sm,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: theme.textTheme.titleMedium),
                  Text(
                    detail,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              size: MediaQuery.textScalerOf(context).scale(_iconSize),
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}
