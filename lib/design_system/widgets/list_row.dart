import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/theme/app_palette.dart';
import 'package:moms_list/design_system/tokens/app_spacing.dart';

/// One tappable line of a list: full width, with a thin divider under its
/// text. At least 48 tall, growing with the text.
///
/// [leading] sits before the text, such as a check circle or an icon, and
/// a [trailing] button at the end of the row. A [stripe] (see
/// `MarkerStripe`) runs down the left edge without moving the text.
class ListRow extends StatelessWidget {
  const new({
    required this.child,
    this.onTap,
    this.onLongPress,
    this.color,
    this.leading,
    this.stripe,
    this.trailing,
    super.key,
  });

  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  /// Background behind the row. Transparent by default.
  final Color? color;

  final Widget? leading;
  final Widget? stripe;

  /// A 48pt button at the end of the row, such as an edit button.
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final leading = this.leading;
    final stripe = this.stripe;
    return Material(
      color: color ?? Colors.transparent,
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.only(
                start: AppSpacing.inset,
              ),
              child: Row(
                spacing: AppSpacing.row,
                children: [
                  ?leading,
                  Expanded(child: _content(context)),
                ],
              ),
            ),
            if (stripe != null)
              PositionedDirectional(top: 0, bottom: 0, start: 0, child: stripe),
          ],
        ),
      ),
    );
  }

  /// The text and trailing button, with the divider under both.
  Widget _content(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: AppSpacing.tapTarget),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppPalette.of(context).divider),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsetsDirectional.only(
                top: AppSpacing.row,
                bottom: AppSpacing.row,
                end: trailing == null ? AppSpacing.inset : AppSpacing.xs,
              ),
              child: child,
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}
