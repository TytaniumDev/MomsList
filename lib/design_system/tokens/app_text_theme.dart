import 'package:material_ui/material_ui.dart';

/// Lato, the font Mom read every day in her old list app. Bundled in
/// `assets/fonts/lato/`, so it works offline.
const appFontFamily = 'Lato';

/// The design system's type styles, mapped onto Material's [TextTheme].
///
/// Every style is drawn in [color], the theme's ink. Sizes are at iOS's
/// default text size (scale 1.0) and grow with Dynamic Type. Weights: 400
/// for anything read in a list, 700 for buttons, 900 for headings.
TextTheme appTextTheme({required Color color}) => const TextTheme(
  // store-title: the store name in the header, and page titles.
  titleLarge: _LatoStyle(size: 20, lineHeight: 24, weight: FontWeight.w900),
  // dialog-title.
  headlineSmall: _LatoStyle(size: 20, lineHeight: 26, weight: FontWeight.w700),
  // item, field and body: every list line, typed text and sentences. One
  // step under the 18 of Mom's old app. Never bold.
  bodyLarge: _LatoStyle(size: 17, lineHeight: 24),
  // row-title: a store's name on the lists page.
  titleMedium: _LatoStyle(size: 17, lineHeight: 24, weight: FontWeight.w700),
  // button.
  labelLarge: _LatoStyle(size: 18, lineHeight: 24, weight: FontWeight.w700),
  // section-label: category and Got it headings.
  titleSmall: _LatoStyle(size: 17, lineHeight: 22, weight: FontWeight.w900),
  // caption: a second line in ink-muted, such as "3 to get".
  bodyMedium: _LatoStyle(size: 15, lineHeight: 20),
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
         leadingDistribution: TextLeadingDistribution.even,
       );
}
