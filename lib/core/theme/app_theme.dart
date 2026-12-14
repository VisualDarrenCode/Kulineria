import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Centralized Material 3 theme builder matching the Kulineria UI Kit.
class AppTheme {
  const AppTheme._();

  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusCard = 16;
  static const double radiusNav = 20;
  static const double radiusPill = 999;

  static BoxDecoration cardDecoration(BuildContext context) {
    final palette = AppColors.of(context);
    return BoxDecoration(
      color: palette.surface,
      borderRadius: BorderRadius.circular(radiusCard),
      boxShadow: palette.cardShadows,
    );
  }

  static Widget cardContainer({
    required BuildContext context,
    required Widget child,
  }) {
    return Container(
      decoration: cardDecoration(context),
      clipBehavior: Clip.antiAlias,
      child: Material(type: MaterialType.transparency, child: child),
    );
  }

  static ThemeData light() => _build(Brightness.light, AppPalette.light);

  static ThemeData dark() => _build(Brightness.dark, AppPalette.dark);

  static ThemeData _build(Brightness brightness, AppPalette p) {
    final bool isDark = brightness == Brightness.dark;
    final ColorScheme scheme = ColorScheme(
      brightness: brightness,
      primary: p.alt,
      onPrimary: p.onAlt,
      secondary: p.hi,
      onSecondary: p.onHi,
      error: p.danger,
      onError: p.onDanger,
      surface: p.surface,
      onSurface: p.text,
      outline: p.line,
      surfaceContainerHighest: p.soft,
    );

    final TextStyle baseStyle = GoogleFonts.dmSans();
    final TextStyle headingStyle = GoogleFonts.bricolageGrotesque();

    final TextTheme textTheme = TextTheme(
      displaySmall: headingStyle.copyWith(
        fontWeight: FontWeight.w800,
        color: p.text,
        letterSpacing: -0.5,
      ),
      headlineMedium: headingStyle.copyWith(
        fontWeight: FontWeight.w800,
        color: p.text,
        letterSpacing: -0.3,
      ),
      headlineSmall: headingStyle.copyWith(
        fontWeight: FontWeight.w700,
        color: p.text,
        letterSpacing: -0.2,
      ),
      titleLarge: headingStyle.copyWith(
        fontWeight: FontWeight.w700,
        color: p.text,
      ),
      titleMedium: headingStyle.copyWith(
        fontWeight: FontWeight.w700,
        color: p.text,
      ),
      titleSmall: baseStyle.copyWith(
        fontWeight: FontWeight.w600,
        color: p.text,
      ),
      bodyLarge: baseStyle.copyWith(
        color: p.text,
        height: 1.5,
      ),
      bodyMedium: baseStyle.copyWith(
        color: p.text,
        height: 1.5,
      ),
      bodySmall: baseStyle.copyWith(
        color: p.muted,
        height: 1.4,
      ),
      labelLarge: baseStyle.copyWith(
        fontWeight: FontWeight.w600,
      ),
      labelMedium: baseStyle.copyWith(
        fontWeight: FontWeight.w500,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: p.bg,
      textTheme: textTheme,
      extensions: [p],
      appBarTheme: AppBarTheme(
        backgroundColor: p.bg,
        foregroundColor: p.text,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: p.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusCard),
        ),
      ),
      dividerTheme: DividerThemeData(color: p.line, thickness: 1, space: 1),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: p.soft,
        hintStyle: TextStyle(
          color: p.muted.withValues(alpha: 0.8),
          fontSize: 15,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: BorderSide(color: p.hi, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: BorderSide(color: p.danger, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: BorderSide(color: p.danger, width: 2),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style:
            FilledButton.styleFrom(
              backgroundColor: isDark ? p.hi : p.alt,
              foregroundColor: isDark ? p.onHi : p.onAlt,
              shadowColor: p.alt.withValues(alpha: 0.75),
              minimumSize: const Size(0, 44),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: const StadiumBorder(),
              textStyle: textTheme.labelLarge?.copyWith(fontSize: 15),
            ).copyWith(
              elevation: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.disabled)) return 0;
                return 8;
              }),
            ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style:
            OutlinedButton.styleFrom(
              foregroundColor: p.text,
              side: BorderSide.none,
              minimumSize: const Size(0, 44),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: const StadiumBorder(),
              textStyle: textTheme.labelLarge?.copyWith(fontSize: 15),
            ).copyWith(
              backgroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.pressed) ||
                    states.contains(WidgetState.hovered)) {
                  return Color.lerp(p.soft, p.text, 0.05);
                }
                return p.soft;
              }),
            ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: p.hi,
          shape: const StadiumBorder(),
          textStyle: textTheme.labelLarge,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(shape: const CircleBorder()),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        shape: CircleBorder(),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: p.text,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: p.bg,
          fontWeight: FontWeight.w600,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMd),
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        side: BorderSide.none,
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return isDark ? p.hi : p.alt;
          }
          return p.line;
        }),
        checkColor: WidgetStateProperty.all(isDark ? p.onHi : p.onAlt),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: p.bg,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: p.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusCard),
        ),
      ),
    );
  }
}
