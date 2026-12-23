import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';

void main() {
  group(AppTheme, () {
    group('light', () {
      final theme = AppTheme.light();

      test('is a white page with a navy header', () {
        const colors = AppColors.light;

        expect(theme.colorScheme.brightness, Brightness.light);
        expect(theme.scaffoldBackgroundColor, colors.page);
        expect(theme.colorScheme.surface, colors.page);
        expect(theme.colorScheme.onSurface, colors.ink);
        expect(theme.colorScheme.primary, colors.accent);
        expect(theme.appBarTheme.backgroundColor, colors.brand);
        expect(theme.appBarTheme.foregroundColor, colors.onBrand);
        expect(theme.textTheme.bodyLarge?.color, colors.ink);
        expect(theme.extension<AppPalette>(), AppPalette.from(colors));
      });

      test('uses Lato at the sizes Mom reads', () {
        final text = theme.textTheme;

        expect(text.bodyLarge?.fontFamily, 'Lato');
        expect(text.bodyLarge?.fontSize, 12);
        expect(text.bodyLarge?.fontWeight, FontWeight.w400);
        expect(text.titleLarge?.fontSize, 14);
        expect(text.titleLarge?.fontWeight, FontWeight.w900);
        expect(text.titleSmall?.fontSize, 10.5);
        expect(text.labelLarge?.fontWeight, FontWeight.w700);
        expect(text.bodyMedium?.fontSize, 10.5);
        expect(text.bodyLarge!.fontSize! * text.bodyLarge!.height!, 17);
      });

      test('keeps tap targets padded to the minimum size', () {
        expect(theme.materialTapTargetSize, MaterialTapTargetSize.padded);
      });
    });

    group('dark', () {
      final theme = AppTheme.dark();

      test('is a near-black page with the same navy header', () {
        const colors = AppColors.dark;

        expect(theme.colorScheme.brightness, Brightness.dark);
        expect(theme.scaffoldBackgroundColor, colors.page);
        expect(theme.colorScheme.onSurface, colors.ink);
        expect(theme.colorScheme.primary, colors.accent);
        expect(theme.appBarTheme.backgroundColor, AppColors.light.brand);
        expect(theme.textTheme.bodyLarge?.color, colors.ink);
        expect(theme.extension<AppPalette>(), AppPalette.from(colors));
      });

      test('uses the same type as light', () {
        expect(
          theme.textTheme.bodyLarge?.fontSize,
          AppTheme.light().textTheme.bodyLarge?.fontSize,
        );
      });
    });
  });
}
