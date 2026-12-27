import 'package:flutter/material.dart';

class AppColors {
  static Color navy = const Color(0xFF0F2137);
  static Color navyLight = const Color(0xFF173252);
  static Color gold = const Color(0xFFB45309);
  static Color background = const Color(0xFFEEF2F6);
  static Color surface = const Color(0xFFFFFFFF);
  static Color textPrimary = const Color(0xFF162230);
}

ThemeData buildAppTheme() {
  return ThemeData(
    useMaterial3: true,
    fontFamily: 'Cairo',
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF0F2137),
      primary: const Color(0xFF0F2137),
      secondary: const Color(0xFFB45309),
      surface: const Color(0xFFFFFFFF),
    ),
    scaffoldBackgroundColor: AppColors.background,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.navy,
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
    ),
    cardTheme: CardThemeData(
      color: AppColors.surface,
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
    ),
  );
}
