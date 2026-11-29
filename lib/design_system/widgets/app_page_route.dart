import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/tokens/app_motion.dart';

/// Opens a page on top of the current one, such as Settings, with the
/// phone's usual page transition.
///
/// With Reduce Motion on, the page only fades in and out instead of
/// sliding. With animations turned off, it appears at once.
class AppPageRoute<T> extends MaterialPageRoute<T> {
  new({required super.builder, super.settings});

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    if (!AppMotion.allowsMovementOf(context)) {
      return FadeTransition(
        opacity: CurvedAnimation(
          parent: animation,
          curve: AppMotion.enter,
          reverseCurve: AppMotion.exit,
        ),
        child: child,
      );
    }
    return super.buildTransitions(
      context,
      animation,
      secondaryAnimation,
      child,
    );
  }
}
