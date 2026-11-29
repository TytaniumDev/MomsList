import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/theme/notepad_colors.dart';
import 'package:moms_list/design_system/tokens/app_spacing.dart';

/// One tappable line of the notepad: full width, a rule line underneath and
/// almost no padding, so as much text as possible fits on screen.
///
/// A one-line row is exactly 48 tall (a 24px line with 12px above and
/// below) and grows with the text. Text starts past the margin line; put
/// rows inside a `MarginLine` to draw it.
///
/// A [marker] colour draws a stripe down the left edge, and a [trailing]
/// button sits at the end of the row, outside the text's padding.
class RuledRow extends StatelessWidget {
  const new({
    required this.child,
    this.onTap,
    this.onLongPress,
    this.color,
    this.marker,
    this.trailing,
    super.key,
  });

  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  /// Background behind the row. Transparent (the paper) by default.
  final Color? color;

  /// Colour of the stripe down the left edge, or null for none.
  /// Decorative only.
  final Color? marker;

  /// A 48pt button at the end of the row, such as an edit button.
  final Widget? trailing;

  /// Space around a row's text. Kept small on purpose.
  static const padding = EdgeInsetsDirectional.fromSTEB(
    AppSpacing.textInset,
    AppSpacing.row,
    AppSpacing.row,
    AppSpacing.row,
  );

  @override
  Widget build(BuildContext context) {
    final marker = this.marker;
    final trailing = this.trailing;
    return Material(
      color: color ?? Colors.transparent,
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        child: Container(
          constraints: const BoxConstraints(minHeight: AppSpacing.tapTarget),
          decoration: BoxDecoration(
            border: BorderDirectional(
              // The stripe takes its width out of the text inset, so text
              // lines up with rows that have no marker.
              start: marker == null
                  ? BorderSide.none
                  : BorderSide(color: marker, width: AppStrokes.marker),
              bottom: BorderSide(
                color: NotepadColors.of(context).ruleLine,
                width: AppStrokes.rule,
              ),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Padding(
                  padding: padding.copyWith(
                    start: marker == null
                        ? padding.start
                        : padding.start - AppStrokes.marker,
                    end: trailing == null ? padding.end : AppSpacing.xs,
                  ),
                  child: child,
                ),
              ),
              ?trailing,
            ],
          ),
        ),
      ),
    );
  }
}
