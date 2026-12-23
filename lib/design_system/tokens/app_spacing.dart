/// Spacing from Mom's List design system: comfortable but compact, so
/// plenty of the list fits on screen.
abstract final class AppSpacing {
  /// Gap between a label and its icon.
  static const double xs = 4;

  /// Gap between controls, such as two choices.
  static const double sm = 8;

  /// Vertical padding of a list row, and the gap between a row's circle or
  /// icon and its text.
  static const double row = 12;

  /// From the edge of the screen to a row's content, and around the text
  /// box in the header.
  static const double inset = 16;

  /// Padding inside dialogs.
  static const double dialog = 20;

  /// Minimum height and width of anything tappable.
  static const double tapTarget = 48;
}

/// Corner radii. Buttons and the text box in the header are pills.
abstract final class AppRadii {
  /// The rounded end of a category's stripe.
  static const double xs = 3;

  /// Text fields, choices and the square behind a row's icon.
  static const double sm = 12;

  /// Dialogs.
  static const double lg = 20;
}

/// Line widths.
abstract final class AppStrokes {
  /// The divider under each row and the edge of a text field.
  static const double hairline = 1;

  /// The edge of a focused field or chosen option.
  static const double focus = 2;

  /// The coloured stripe down the left edge of a category's lines.
  static const double marker = 5;
}
