import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF0F766E);
  static const primaryDark = Color(0xFF134E4A);
  static const accent = Color(0xFFF4B942);
  static const background = Color(0xFFF4F7F6);
  static const surface = Colors.white;
  static const income = Color(0xFF16A34A);
  static const expense = Color(0xFFE11D48);
  static const textPrimary = Color(0xFF16302E);
  static const textSecondary = Color(0xFF6B7F7D);
}

class AppTheme {
  static ThemeData get light => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          secondary: AppColors.accent,
        ),
      );
}
