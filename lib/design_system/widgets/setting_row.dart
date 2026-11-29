import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/tokens/app_spacing.dart';
import 'package:moms_list/design_system/widgets/ruled_row.dart';

/// A line on the Settings page, such as who's signed in or the app
/// version, with an optional second line such as an email address.
///
/// With [onTap] it's a button, such as Sign out, and shows [icon] at the
/// end in the accent blue.
class SettingRow extends StatelessWidget {
  const new({
    required this.label,
    this.detail,
    this.icon,
    this.onTap,
    super.key,
  });

  final String label;

  /// A second line under [label] in the muted ink, such as "0.1.0 (1)".
  final String? detail;

  /// Shown at the end of the row, such as a sign-out arrow.
  final IconData? icon;
  final VoidCallback? onTap;

  static const double _iconSize = 24;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final detail = this.detail;
    final icon = this.icon;
    return Semantics(
      button: onTap != null,
      child: RuledRow(
        onTap: onTap,
        child: Row(
          spacing: AppSpacing.sm,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: theme.textTheme.bodyLarge),
                  if (detail != null)
                    Text(
                      detail,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
            ),
            if (icon != null)
              Icon(
                icon,
                size: MediaQuery.textScalerOf(context).scale(_iconSize),
                color: theme.colorScheme.primary,
              ),
          ],
        ),
      ),
    );
  }
}
