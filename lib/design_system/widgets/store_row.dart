import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/tokens/app_spacing.dart';
import 'package:moms_list/design_system/widgets/icon_tile.dart';
import 'package:moms_list/design_system/widgets/list_row.dart';

/// A store on the lists page, with a second line such as "3 to get" and a
/// › at the end, since tapping it opens that store's list.
class StoreRow extends StatelessWidget {
  const new({
    required this.name,
    required this.countLabel,
    required this.onTap,
    super.key,
  });

  final String name;

  /// How many items are left to get there, such as "Nothing to get".
  final String countLabel;
  final VoidCallback onTap;

  static const double _iconSize = 20;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      button: true,
      child: ListRow(
        onTap: onTap,
        leading: const IconTile(Icons.shopping_cart_outlined),
        child: Row(
          spacing: AppSpacing.sm,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: theme.textTheme.titleMedium),
                  Text(
                    countLabel,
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
