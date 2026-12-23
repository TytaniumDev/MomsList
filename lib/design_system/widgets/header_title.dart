import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/tokens/app_motion.dart';
import 'package:moms_list/design_system/tokens/app_spacing.dart';
import 'package:moms_list/design_system/widgets/fade_switcher.dart';

/// The page title in the navy header, in the `store-title` style, at the
/// full system text size. Part of `PageScaffold`.
///
/// [AppBar] caps its title's text size at about 1.3x, so at large Dynamic
/// Type sizes a normal title is smaller than the rest of the page. This
/// title uses the system text size again and wraps instead of being cut
/// off. Give the [AppBar] a matching [toolbarHeight] so it fits.
///
/// With [onTap] the title is a button, such as for renaming a list.
///
/// A new [text], such as a store's name once it loads, cross-fades in.
class HeaderTitle extends StatelessWidget {
  const new(this.text, {this.onTap, this.tapHint, super.key});

  final String text;
  final VoidCallback? onTap;

  /// What [onTap] does, such as "Rename", read by VoiceOver.
  final String? tapHint;

  /// Side spacing [AppBar] keeps around its title.
  static const double _sideSpacing = 16;

  /// The text size Mom picked in her phone's settings, which [AppBar]
  /// overrides inside its title.
  static TextScaler _systemTextScaler(BuildContext context) =>
      MediaQueryData.fromView(View.of(context)).textScaler;

  static TextStyle? _style(BuildContext context) {
    final theme = Theme.of(context);
    return theme.textTheme.titleLarge?.copyWith(
      color: theme.appBarTheme.foregroundColor,
    );
  }

  /// An app bar height that fits [text] at the system text size, beside
  /// [actionCount] action buttons and after a back button if [hasLeading].
  static double toolbarHeight(
    BuildContext context,
    String text, {
    int actionCount = 0,
    bool hasLeading = false,
  }) {
    final textScaler = _systemTextScaler(context);
    // AppBar gives a back button a square as wide as the default bar.
    final leadingWidth = hasLeading ? kToolbarHeight : 0;
    final reservedWidth =
        _sideSpacing * 2 + leadingWidth + AppSpacing.tapTarget * actionCount;
    final painter =
        TextPainter(
          text: TextSpan(text: text, style: _style(context)),
          textScaler: textScaler,
          textDirection: Directionality.of(context),
        )..layout(
          maxWidth: (MediaQuery.sizeOf(context).width - reservedWidth).clamp(
            1,
            double.infinity,
          ),
        );
    final height = painter.height + AppSpacing.md;
    painter.dispose();
    return height < kToolbarHeight ? kToolbarHeight : height;
  }

  @override
  Widget build(BuildContext context) {
    final title = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: FadeSwitcher(
            duration: AppMotion.quick,
            child: Text(text, key: ValueKey(text), style: _style(context)),
          ),
        ),
      ],
    );
    return MediaQuery(
      data: MediaQuery.of(context)
          .copyWith(textScaler: _systemTextScaler(context)),
      child: onTap == null
          ? title
          : Semantics(
              button: true,
              hint: tapHint,
              child: InkWell(
                onTap: onTap,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    minWidth: AppSpacing.tapTarget,
                    minHeight: AppSpacing.tapTarget,
                  ),
                  child: title,
                ),
              ),
            ),
    );
  }
}
