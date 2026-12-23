import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/theme/app_palette.dart';
import 'package:moms_list/design_system/tokens/app_spacing.dart';

/// A small rounded square with an icon, at the start of a row that opens
/// something, such as a store. Decorative: the row's words say what it is.
class IconTile extends StatelessWidget {
  const new(this.icon, {super.key});

  final IconData icon;

  static const double _iconSize = 18;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppPalette.of(context).tint,
        borderRadius: BorderRadius.circular(AppRadii.sm),
      ),
      child: Icon(
        icon,
        size: MediaQuery.textScalerOf(context).scale(_iconSize),
        color: Theme.of(context).colorScheme.primary,
      ),
    );
  }
}
