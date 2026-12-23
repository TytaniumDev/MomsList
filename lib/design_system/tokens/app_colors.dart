import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/tokens/marker_color.dart';

/// A palette from Mom's List design system
/// (https://claude.ai/artifact/LAZBw61TibWwNXD6CKWv1G): [light] and [dark],
/// following the phone. Text in ink is at least 7:1 in both, and every
/// other text pair at least 4.5:1.
///
/// Features read these through the theme (`ColorScheme` and
/// `AppPalette`), not directly.
@immutable
class AppColors {
  const new({
    required this.page,
    required this.sheet,
    required this.field,
    required this.fieldEdge,
    required this.ink,
    required this.inkMuted,
    required this.brand,
    required this.onBrand,
    required this.brandHint,
    required this.brandLight,
    required this.accent,
    required this.divider,
    required this.tint,
    required this.error,
    required this.markers,
  });

  /// Light mode: a white page with a navy header.
  static const light = AppColors(
    page: Color(0xFFFFFFFF),
    sheet: Color(0xFFFFFFFF),
    field: Color(0xFFF1F3F6),
    fieldEdge: Color(0xFF7D8490),
    ink: Color(0xFF1A1A1A),
    inkMuted: Color(0xFF4B5260),
    brand: Color(0xFF1D3557),
    onBrand: Color(0xFFFFFFFF),
    brandHint: Color(0xFF4B5260),
    brandLight: Color(0xFF8FB3E0),
    accent: Color(0xFF1D3557),
    divider: Color(0xFFDFE3E8),
    tint: Color(0xFFE8EDF5),
    error: Color(0xFF9B1C1C),
    markers: {
      MarkerColor.green: Color(0xFF2E7D32),
      MarkerColor.raspberry: Color(0xFFAD1457),
      MarkerColor.blue: Color(0xFF1565C0),
      MarkerColor.brown: Color(0xFF8D5524),
      MarkerColor.teal: Color(0xFF00767F),
      MarkerColor.orange: Color(0xFFC43E00),
      MarkerColor.purple: Color(0xFF7B1FA2),
      MarkerColor.indigo: Color(0xFF303F9F),
      MarkerColor.gray: Color(0xFF616161),
    },
  );

  /// Dark mode: a near-black page with the same navy header.
  static const dark = AppColors(
    page: Color(0xFF121212),
    sheet: Color(0xFF1F2023),
    field: Color(0xFF2B2D31),
    fieldEdge: Color(0xFF858B96),
    ink: Color(0xFFFFFFFF),
    inkMuted: Color(0xFFB8BCC4),
    brand: Color(0xFF1D3557),
    onBrand: Color(0xFFFFFFFF),
    brandHint: Color(0xFF4B5260),
    brandLight: Color(0xFF8FB3E0),
    accent: Color(0xFF8FB3E0),
    divider: Color(0xFF2E3136),
    tint: Color(0xFF1F2A3B),
    error: Color(0xFFFF8A80),
    markers: {
      MarkerColor.green: Color(0xFF81C784),
      MarkerColor.raspberry: Color(0xFFF06292),
      MarkerColor.blue: Color(0xFF64B5F6),
      MarkerColor.brown: Color(0xFFC8A27A),
      MarkerColor.teal: Color(0xFF4DD0E1),
      MarkerColor.orange: Color(0xFFFFB74D),
      MarkerColor.purple: Color(0xFFCE93D8),
      MarkerColor.indigo: Color(0xFF9FA8DA),
      MarkerColor.gray: Color(0xFFBDBDBD),
    },
  );

  /// Page background.
  final Color page;

  /// Dialogs, on top of [page].
  final Color sheet;

  /// Fill of text fields and choices, on [page] or [sheet].
  final Color field;

  /// The thin line around a [field], at least 3:1 on [page] and [sheet].
  final Color fieldEdge;

  /// All main text and icons.
  final Color ink;

  /// Checked-off items, hints, counts, and quiet icons.
  final Color inkMuted;

  /// Navy: the header, the bottom of the screen and filled buttons.
  final Color brand;

  /// Text and icons on [brand], and the fill of a text box in the header.
  final Color onBrand;

  /// The hint in a text box in the header, on [onBrand].
  final Color brandHint;

  /// Light blue: the + button on the tab bar, which has to stand out from
  /// both [page] and [brand]. Its icon is [brand].
  final Color brandLight;

  /// Navy as text or a mark on [page]: text buttons, checks, the focused
  /// field's edge and the cursor. Light blue in dark mode.
  final Color accent;

  /// The thin line under each row. Decorative only.
  final Color divider;

  /// Pale navy behind a row's icon.
  final Color tint;

  /// Error text and destructive buttons.
  final Color error;

  /// One shade per [MarkerColor], for a category's stripe and heading. At
  /// least 4.5:1 on [page].
  final Map<MarkerColor, Color> markers;
}
