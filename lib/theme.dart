import 'package:flutter/material.dart';

/// High-contrast, large-text theme aimed at elderly users:
/// warm cream background, dark navy text, generous tap targets.
class AppColors {
  static const Color background = Color(0xFFFBF6EC);
  static const Color primary = Color(0xFF14476A);
  static const Color accent = Color(0xFFC96A1F);
  static const Color resultBackground = Color(0xFFE7F0E5);
  static const Color text = Color(0xFF1A1A2E);
  static const Color error = Color(0xFFB3261E);
}

ThemeData buildAppTheme() {
  final base = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.light,
      primary: AppColors.primary,
      secondary: AppColors.accent,
      surface: AppColors.background,
    ),
  );

  return base.copyWith(
    textTheme: base.textTheme.apply(
      bodyColor: AppColors.text,
      displayColor: AppColors.text,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      centerTitle: true,
      toolbarHeight: 72,
      titleTextStyle: TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.w700,
        color: Colors.white,
      ),
    ),
    tabBarTheme: const TabBarThemeData(
      labelColor: Colors.white,
      unselectedLabelColor: Color(0xCCFFFFFF),
      labelStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
      unselectedLabelStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
      indicator: UnderlineTabIndicator(
        borderSide: BorderSide(color: AppColors.accent, width: 4),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: AppColors.primary.withValues(alpha: 0.35), width: 2),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: AppColors.primary.withValues(alpha: 0.35), width: 2),
      ),
      focusedBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(14)),
        borderSide: BorderSide(color: AppColors.accent, width: 3),
      ),
    ),
  );
}
