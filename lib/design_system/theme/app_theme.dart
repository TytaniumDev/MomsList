import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/theme/app_palette.dart';
import 'package:moms_list/design_system/tokens/app_colors.dart';
import 'package:moms_list/design_system/tokens/app_spacing.dart';
import 'package:moms_list/design_system/tokens/app_text_theme.dart';

/// The app's themes from Mom's List design system
/// (https://claude.ai/artifact/LAZBw61TibWwNXD6CKWv1G): a plain page under
/// a navy header, with rounded controls and Lato throughout.
abstract final class AppTheme {
  /// Light mode: a white page.
  static ThemeData light() => _theme(AppColors.light, Brightness.light);

  /// Dark mode: a near-black page.
  static ThemeData dark() => _theme(AppColors.dark, Brightness.dark);

  static ThemeData _theme(AppColors colors, Brightness brightness) {
    final colorScheme = ColorScheme(
      brightness: brightness,
      // Marks on the page. The navy itself is set directly on the app bar
      // and filled buttons, since navy on black is 1.5:1.
      primary: colors.accent,
      onPrimary: colors.page,
      secondary: colors.accent,
      onSecondary: colors.page,
      secondaryContainer: colors.tint,
      onSecondaryContainer: colors.ink,
      surface: colors.page,
      onSurface: colors.ink,
      onSurfaceVariant: colors.inkMuted,
      surfaceContainerHighest: colors.field,
      error: colors.error,
      onError: colors.page,
      outline: colors.fieldEdge,
      outlineVariant: colors.divider,
    );
    final textTheme = appTextTheme(color: colors.ink);

    return ThemeData(
      colorScheme: colorScheme,
      fontFamily: appFontFamily,
      textTheme: textTheme,
      scaffoldBackgroundColor: colors.page,
      appBarTheme: AppBarTheme(
        backgroundColor: colors.brand,
        foregroundColor: colors.onBrand,
        // Flat, so a text box right under it reads as part of the header.
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: textTheme.titleLarge?.copyWith(color: colors.onBrand),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colors.sheet,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppRadii.lg)),
        ),
        titleTextStyle: textTheme.headlineSmall,
        contentTextStyle: textTheme.bodyLarge,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colors.brand,
          foregroundColor: colors.onBrand,
          shape: const StadiumBorder(),
          textStyle: textTheme.labelLarge,
          minimumSize: const Size.square(AppSpacing.tapTarget),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          shape: const StadiumBorder(),
          textStyle: textTheme.labelLarge,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          minimumSize: const Size.square(AppSpacing.tapTarget),
        ),
      ),
      extensions: [AppPalette.from(colors)],
      // Keep every tappable control at least 48x48, even on web.
      materialTapTargetSize: MaterialTapTargetSize.padded,
      visualDensity: VisualDensity.standard,
    );
  }
}
