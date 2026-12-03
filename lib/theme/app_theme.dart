import 'package:flutter/material.dart';

/// The restrained palette is inspired by the supplied editorial portfolio.
class AppColors {
  const AppColors._();

  static const Color ink = Color(0xFF171717);
  static const Color inkSoft = Color(0xFF242424);
  static const Color orange = Color(0xFFFF6B2C);
  static const Color orangeSoft = Color(0xFFFFAA73);
  static const Color paper = Color(0xFFF5F4EF);
  static const Color white = Color(0xFFFFFFFF);
  static const Color slate = Color(0xFF333B4F);
  static const Color muted = Color(0xFF70737C);
  static const Color line = Color(0xFFE3E0D8);
}

class AppTheme {
  const AppTheme._();

  static ThemeData get light => _buildTheme(Brightness.light);

  static ThemeData get dark => _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final bool isDark = brightness == Brightness.dark;
    final Color background = isDark ? const Color(0xFF101010) : AppColors.paper;
    final Color surface = isDark ? AppColors.inkSoft : AppColors.white;
    final Color foreground = isDark ? AppColors.white : AppColors.ink;

    final ColorScheme colors = ColorScheme.fromSeed(
      seedColor: AppColors.orange,
      brightness: brightness,
      primary: AppColors.orange,
      secondary: AppColors.orangeSoft,
      surface: surface,
      onSurface: foreground,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colors,
      scaffoldBackgroundColor: background,
      fontFamily: 'Poppins',
      textTheme: TextTheme(
        displayLarge: TextStyle(
          fontSize: 58,
          height: 0.98,
          fontWeight: FontWeight.w600,
          letterSpacing: -2.8,
          color: foreground,
        ),
        displaySmall: TextStyle(
          fontSize: 38,
          height: 1.05,
          fontWeight: FontWeight.w600,
          letterSpacing: -1.5,
          color: foreground,
        ),
        headlineMedium: TextStyle(
          fontSize: 28,
          height: 1.15,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.8,
          color: foreground,
        ),
        titleLarge: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.2,
          color: foreground,
        ),
        bodyLarge: TextStyle(
          fontSize: 15,
          height: 1.65,
          fontWeight: FontWeight.w400,
          color: isDark ? const Color(0xFFC8C8C8) : AppColors.muted,
        ),
        bodyMedium: TextStyle(
          fontSize: 13,
          height: 1.55,
          fontWeight: FontWeight.w400,
          color: isDark ? const Color(0xFFBBBBBB) : AppColors.muted,
        ),
      ),
      appBarTheme: AppBarTheme(
        elevation: 0,
        centerTitle: false,
        backgroundColor: background,
        foregroundColor: foreground,
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: BorderSide(
            color: isDark ? const Color(0xFF343434) : AppColors.line,
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 72,
        elevation: 0,
        backgroundColor: surface,
        indicatorColor: AppColors.orange.withValues(alpha: 0.16),
        labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>(
          (Set<WidgetState> states) => TextStyle(
            color: states.contains(WidgetState.selected)
                ? AppColors.orange
                : (isDark ? const Color(0xFFBDBDBD) : AppColors.muted),
            fontFamily: 'Poppins',
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
        iconTheme: WidgetStateProperty.resolveWith<IconThemeData>(
          (Set<WidgetState> states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? AppColors.orange
                : (isDark ? const Color(0xFFBDBDBD) : AppColors.muted),
          ),
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith<Color?>(
          (Set<WidgetState> states) =>
              states.contains(WidgetState.selected) ? AppColors.white : null,
        ),
        trackColor: WidgetStateProperty.resolveWith<Color?>(
          (Set<WidgetState> states) =>
              states.contains(WidgetState.selected) ? AppColors.orange : null,
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor:
            isDark ? const Color(0xFF2D2D2D) : const Color(0xFFF0EEE7),
        side: BorderSide.none,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
        labelStyle: TextStyle(
          color: foreground,
          fontFamily: 'Poppins',
          fontSize: 11,
          fontWeight: FontWeight.w500,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.orange,
          foregroundColor: AppColors.white,
          elevation: 0,
          minimumSize: const Size(170, 54),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
          textStyle: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.ink,
        contentTextStyle: const TextStyle(
          color: AppColors.white,
          fontFamily: 'Poppins',
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }
}
