import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';

void main() {
  group(AppPalette, () {
    final light = AppPalette.from(AppColors.light);
    final other = AppPalette(
      sheet: const Color(0xFF000000),
      field: const Color(0xFF000001),
      fieldEdge: const Color(0xFF000002),
      divider: const Color(0xFF000003),
      tint: const Color(0xFF000004),
      brand: const Color(0xFF000005),
      onBrand: const Color(0xFF000006),
      brandHint: const Color(0xFF000007),
      brandLight: const Color(0xFF000008),
      markers: {
        for (final color in MarkerColor.values) color: const Color(0xFF123456),
      },
    );

    test('from takes the palette colours', () {
      expect(light.sheet, AppColors.light.sheet);
      expect(light.field, AppColors.light.field);
      expect(light.fieldEdge, AppColors.light.fieldEdge);
      expect(light.divider, AppColors.light.divider);
      expect(light.tint, AppColors.light.tint);
      expect(light.brand, AppColors.light.brand);
      expect(light.onBrand, AppColors.light.onBrand);
      expect(light.brandHint, AppColors.light.brandHint);
      expect(light.brandLight, AppColors.light.brandLight);
      expect(light.markers, AppColors.light.markers);
    });

    test('has a shade of every marker in both themes', () {
      for (final palette in [AppColors.light, AppColors.dark]) {
        final colors = AppPalette.from(palette);
        for (final marker in MarkerColor.values) {
          expect(colors.marker(marker), palette.markers[marker]);
        }
      }
    });

    test('copyWith replaces only the given colours', () {
      expect(light.copyWith(), light);
      expect(
        light.copyWith(
          sheet: other.sheet,
          field: other.field,
          fieldEdge: other.fieldEdge,
          divider: other.divider,
          tint: other.tint,
          brand: other.brand,
          onBrand: other.onBrand,
          brandHint: other.brandHint,
          brandLight: other.brandLight,
          markers: other.markers,
        ),
        other,
      );
    });

    test('lerp blends towards the other colours', () {
      expect(light.lerp(other, 1), other);
      expect(light.lerp(other, 0), light);
      expect(light.lerp(null, 0.5), light);
    });

    test('compares by value', () {
      expect(light, AppPalette.from(AppColors.light));
      expect(light.hashCode, AppPalette.from(AppColors.light).hashCode);
      expect(light, isNot(AppPalette.from(AppColors.dark)));
    });

    testWidgets('of reads the theme', (tester) async {
      late AppPalette colors;
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: Builder(
            builder: (context) {
              colors = AppPalette.of(context);
              return const SizedBox();
            },
          ),
        ),
      );

      expect(colors, light);
    });
  });
}
