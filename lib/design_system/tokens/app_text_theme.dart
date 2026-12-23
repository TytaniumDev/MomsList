import 'package:material_ui/material_ui.dart';

/// Lato, the font Mom read every day in her old list app. Bundled in
/// `assets/fonts/lato/`, so it works offline.
const appFontFamily = 'Lato';

/// The design system's type styles, mapped onto Material's [TextTheme].
///
/// Every style is drawn in [color], the theme's ink. Sizes are at iOS's
/// default text size (scale 1.0) and grow with Dynamic Type. Mom's phone
/// runs about 1.25x, where list text shows at about 15pt and category
/// headings at about 13pt, the same as her old app (Out of Milk) next to
/// it. Weights: 400 for anything read in a list, 700 for buttons, 900 for
/// headings.
TextTheme appTextTheme({required Color color}) => const TextTheme(
  // page-title: the title in the header.
  titleLarge: _LatoStyle(size: 14, lineHeight: 17, weight: FontWeight.w900),
  // dialog-title.
  headlineSmall: _LatoStyle(size: 14, lineHeight: 18, weight: FontWeight.w700),
  // item, field and body: every list line, typed text and sentences.
  // Never bold.
  bodyLarge: _LatoStyle(size: 12, lineHeight: 17),
  // row-title: the name of a list or note on the app's two tabs.
  titleMedium: _LatoStyle(size: 12, lineHeight: 17, weight: FontWeight.w700),
  // button.
  labelLarge: _LatoStyle(size: 13, lineHeight: 17, weight: FontWeight.w700),
  // section-label: category headings, the Got it heading and form labels.
  // Smaller than list lines, so the items stand out.
  titleSmall: _LatoStyle(size: 10.5, lineHeight: 15, weight: FontWeight.w900),
  // caption: a second line in ink-muted, such as "3 to get".
  bodyMedium: _LatoStyle(size: 10.5, lineHeight: 14),
).apply(bodyColor: color, displayColor: color);

class _LatoStyle extends TextStyle {
  const new({
    required double size,
    required double lineHeight,
    FontWeight weight = FontWeight.w400,
  }) : super(
         fontFamily: appFontFamily,
         fontSize: size,
         height: lineHeight / size,
         fontWeight: weight,
         // Material adds spacing by default, which makes lines wider.
         letterSpacing: 0,
         leadingDistribution: TextLeadingDistribution.even,
       );
}
