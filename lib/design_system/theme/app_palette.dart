import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/tokens/app_colors.dart';
import 'package:moms_list/design_system/tokens/marker_color.dart';

/// The design system's colours that Material's [ColorScheme] has no slot
/// for.
///
/// Read with [AppPalette.of].
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const new({
    required this.sheet,
    required this.field,
    required this.fieldEdge,
    required this.divider,
    required this.tint,
    required this.brand,
    required this.onBrand,
    required this.brandHint,
    required this.brandLight,
    required this.markers,
  });

  /// The colours of [colors].
  new from(AppColors colors)
    : this(
        sheet: colors.sheet,
        field: colors.field,
        fieldEdge: colors.fieldEdge,
        divider: colors.divider,
        tint: colors.tint,
        brand: colors.brand,
        onBrand: colors.onBrand,
        brandHint: colors.brandHint,
        brandLight: colors.brandLight,
        markers: colors.markers,
      );

  /// Fill of dialogs.
  final Color sheet;

  /// Fill of text fields and choices.
  final Color field;

  /// The thin line around a [field].
  final Color fieldEdge;

  /// The thin line under each row. Decorative only.
  final Color divider;

  /// Pale navy behind a row's icon.
  final Color tint;

  /// Navy, for the header and filled buttons. Navy marks on the page use
  /// `ColorScheme.primary` instead, which is lighter in dark mode.
  final Color brand;

  /// Text and icons on [brand].
  final Color onBrand;

  /// The hint in a text box in the header.
  final Color brandHint;

  /// The + button on the tab bar. Its icon is [brand].
  final Color brandLight;

  /// The colour of each [MarkerColor]. Read one with [marker].
  final Map<MarkerColor, Color> markers;

  /// The shade of [color] in this theme.
  Color marker(MarkerColor color) => markers[color]!;

  /// The [AppPalette] of the nearest [Theme].
  static AppPalette of(BuildContext context) =>
      Theme.of(context).extension<AppPalette>()!;

  @override
  AppPalette copyWith({
    Color? sheet,
    Color? field,
    Color? fieldEdge,
    Color? divider,
    Color? tint,
    Color? brand,
    Color? onBrand,
    Color? brandHint,
    Color? brandLight,
    Map<MarkerColor, Color>? markers,
  }) => AppPalette(
    sheet: sheet ?? this.sheet,
    field: field ?? this.field,
    fieldEdge: fieldEdge ?? this.fieldEdge,
    divider: divider ?? this.divider,
    tint: tint ?? this.tint,
    brand: brand ?? this.brand,
    onBrand: onBrand ?? this.onBrand,
    brandHint: brandHint ?? this.brandHint,
    brandLight: brandLight ?? this.brandLight,
    markers: markers ?? this.markers,
  );

  @override
  AppPalette lerp(AppPalette? other, double t) {
    if (other == null) return this;
    return AppPalette(
      sheet: Color.lerp(sheet, other.sheet, t)!,
      field: Color.lerp(field, other.field, t)!,
      fieldEdge: Color.lerp(fieldEdge, other.fieldEdge, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      tint: Color.lerp(tint, other.tint, t)!,
      brand: Color.lerp(brand, other.brand, t)!,
      onBrand: Color.lerp(onBrand, other.onBrand, t)!,
      brandHint: Color.lerp(brandHint, other.brandHint, t)!,
      brandLight: Color.lerp(brandLight, other.brandLight, t)!,
      markers: {
        for (final color in MarkerColor.values)
          color: Color.lerp(marker(color), other.marker(color), t)!,
      },
    );
  }

  @override
  bool operator ==(Object other) =>
      other is AppPalette &&
      other.sheet == sheet &&
      other.field == field &&
      other.fieldEdge == fieldEdge &&
      other.divider == divider &&
      other.tint == tint &&
      other.brand == brand &&
      other.onBrand == onBrand &&
      other.brandHint == brandHint &&
      other.brandLight == brandLight &&
      mapEquals(other.markers, markers);

  @override
  int get hashCode => Object.hash(
    sheet,
    field,
    fieldEdge,
    divider,
    tint,
    brand,
    onBrand,
    brandHint,
    brandLight,
    Object.hashAll([for (final color in MarkerColor.values) markers[color]]),
  );
}
