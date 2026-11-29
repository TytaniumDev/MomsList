import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/theme/notepad_colors.dart';
import 'package:moms_list/design_system/tokens/marker_color.dart';
import 'package:moms_list/design_system/widgets/ruled_row.dart';

/// One item on a store's list, written like a line on a legal pad.
///
/// A [checked] item is crossed out in muted ink. There's no checkbox: the
/// strike-through and the Got it section say what's done, and VoiceOver
/// reads the checked state. The row is opaque paper, so one gliding past
/// others (see `GlidingColumn`) covers them.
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
      child: RuledRow(
        color: theme.colorScheme.surface,
        marker: marker == null
            ? null
            : NotepadColors.of(context).marker(marker!),
        onTap: onTap,
        onLongPress: onLongPress,
        trailing: onEdit == null
            ? null
            : IconButton(
                onPressed: onEdit,
                tooltip: editLabel,
                icon: const Icon(Icons.edit),
                color: theme.colorScheme.onSurface,
              ),
        child: text,
      ),
    );
  }
}
