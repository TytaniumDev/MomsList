import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/theme/app_palette.dart';
import 'package:moms_list/design_system/tokens/marker_color.dart';
import 'package:moms_list/design_system/widgets/check_circle.dart';
import 'package:moms_list/design_system/widgets/list_row.dart';
import 'package:moms_list/design_system/widgets/marker_stripe.dart';

/// One item on a store's list, with a circle to check it off.
///
/// A [checked] item has a filled circle and is crossed out in muted ink.
/// Tapping anywhere on the row counts, not just the circle, and VoiceOver
/// reads the checked state. The row is opaque, so one gliding past others
/// (see `GlidingColumn`) covers them.
///
/// [quantity] follows the name on the same line, [notes] sit under it in
/// small muted text, and a [marker] stripe runs down the left edge. With
/// [onEdit], a pencil button at the end of the row opens the item's
/// details.
class ItemRow extends StatelessWidget {
  const new({
    required this.name,
    required this.checked,
    this.quantity,
    this.notes,
    this.marker,
    this.startsGroup = false,
    this.endsGroup = false,
    this.onTap,
    this.onLongPress,
    this.onEdit,
    this.editLabel,
    super.key,
  }) : assert(
         onEdit == null || editLabel != null,
         'The edit button needs a label for VoiceOver.',
       );

  final String name;
  final bool checked;

  /// How many to get, already worded, such as "×2". Null to show none.
  final String? quantity;

  /// A second line under the name, such as "2%, the big jug".
  final String? notes;

  /// The stripe down the left edge, such as the item's category colour.
  final MarkerColor? marker;

  /// Rounds the top of the stripe, when the line above has another colour.
  final bool startsGroup;

  /// Rounds the end of the stripe, when the line below has another colour.
  final bool endsGroup;

  /// Usually checks the item off or puts it back.
  final VoidCallback? onTap;

  /// Usually offers to delete the item.
  final VoidCallback? onLongPress;

  /// Opens the item's details. Shows the pencil button when set.
  final VoidCallback? onEdit;

  /// The pencil button's tooltip and VoiceOver label, such as "Edit Milk".
  final String? editLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    final style = checked
        ? theme.textTheme.bodyLarge?.copyWith(
            color: muted,
            decoration: TextDecoration.lineThrough,
            decorationColor: theme.colorScheme.onSurface,
          )
        : theme.textTheme.bodyLarge;

    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            text: name,
            children: [
              if (quantity case final quantity?)
                TextSpan(
                  text: ' $quantity',
                  style: TextStyle(color: muted),
                ),
            ],
          ),
          style: style,
        ),
        if (notes case final notes?)
          Text(
            notes,
            style: theme.textTheme.bodyMedium?.copyWith(color: muted),
          ),
      ],
    );

    return Semantics(
      checked: checked,
      child: ListRow(
        color: theme.colorScheme.surface,
        leading: CheckCircle(checked: checked),
        stripe: switch (marker) {
          final marker? => MarkerStripe(
            color: AppPalette.of(context).marker(marker),
            roundTop: startsGroup,
            roundBottom: endsGroup,
          ),
          null => null,
        },
        onTap: onTap,
        onLongPress: onLongPress,
        trailing: onEdit == null
            ? null
            : IconButton(
                onPressed: onEdit,
                tooltip: editLabel,
                icon: const Icon(Icons.edit_outlined),
                color: muted,
              ),
        child: text,
      ),
    );
  }
}
