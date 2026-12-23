import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/tokens/app_spacing.dart';

/// The coloured stripe down the left edge of a category's heading and
/// lines. Each line draws its own piece, and the first and last pieces are
/// rounded, so a group reads as one stripe.
class MarkerStripe extends StatelessWidget {
  const new({
    required this.color,
    this.roundTop = false,
    this.roundBottom = false,
    super.key,
  });

  final Color color;
  final bool roundTop;
  final bool roundBottom;

  static const _round = Radius.circular(AppRadii.xs);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppStrokes.marker,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadiusDirectional.only(
          topEnd: roundTop ? _round : Radius.zero,
          bottomEnd: roundBottom ? _round : Radius.zero,
        ),
      ),
    );
  }
}
