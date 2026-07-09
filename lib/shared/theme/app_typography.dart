import 'package:flutter/material.dart';
import 'package:medical_records/shared/theme/app_colors.dart';

class AppTypography {
  static const TextTheme _lightTextTheme = TextTheme(
    displayLarge: TextStyle(
      fontSize: 57,
      fontWeight: FontWeight.w400,
      height: 64 / 57,
      color: AppColors.onBackgroundLight,
    ),
    headlineLarge: TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.w400,
      height: 40 / 32,
      color: AppColors.onBackgroundLight,
    ),
    headlineMedium: TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.w400,
      height: 36 / 28,
      color: AppColors.onBackgroundLight,
    ),
    headlineSmall: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w400,
      height: 32 / 24,
      color: AppColors.onBackgroundLight,
    ),
    titleLarge: TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.w500,
      height: 28 / 22,
      color: AppColors.onBackgroundLight,
    ),
    titleMedium: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      height: 24 / 16,
      color: AppColors.onBackgroundLight,
    ),
    bodyLarge: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      height: 24 / 16,
      color: AppColors.onBackgroundLight,
    ),
    bodyMedium: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      height: 20 / 14,
      color: AppColors.onSurfaceVariantLight,
    ),
    labelLarge: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      height: 20 / 14,
      color: AppColors.onBackgroundLight,
    ),
    labelSmall: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      height: 16 / 12,
      color: AppColors.onSurfaceVariantLight,
    ),
  );

  static const TextTheme _darkTextTheme = TextTheme(
    displayLarge: TextStyle(
      fontSize: 57,
      fontWeight: FontWeight.w400,
      height: 64 / 57,
      color: AppColors.onBackgroundDark,
    ),
    headlineLarge: TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.w400,
      height: 40 / 32,
      color: AppColors.onBackgroundDark,
    ),
    headlineMedium: TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.w400,
      height: 36 / 28,
      color: AppColors.onBackgroundDark,
    ),
    headlineSmall: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w400,
      height: 32 / 24,
      color: AppColors.onBackgroundDark,
    ),
    titleLarge: TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.w500,
      height: 28 / 22,
      color: AppColors.onBackgroundDark,
    ),
    titleMedium: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      height: 24 / 16,
      color: AppColors.onBackgroundDark,
    ),
    bodyLarge: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      height: 24 / 16,
      color: AppColors.onBackgroundDark,
    ),
    bodyMedium: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      height: 20 / 14,
      color: AppColors.onSurfaceVariantDark,
    ),
    labelLarge: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      height: 20 / 14,
      color: AppColors.onBackgroundDark,
    ),
    labelSmall: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      height: 16 / 12,
      color: AppColors.onSurfaceVariantDark,
    ),
  );

  static TextTheme get textTheme => _lightTextTheme;
  static TextTheme get lightTextTheme => _lightTextTheme;
  static TextTheme get darkTextTheme => _darkTextTheme;

  // Convenience getters
  static TextStyle get displayLarge => _lightTextTheme.displayLarge!;
  static TextStyle get headlineLarge => _lightTextTheme.headlineLarge!;
  static TextStyle get headlineMedium => _lightTextTheme.headlineMedium!;
  static TextStyle get headlineSmall => _lightTextTheme.headlineSmall!;
  static TextStyle get titleLarge => _lightTextTheme.titleLarge!;
  static TextStyle get titleMedium => _lightTextTheme.titleMedium!;
  static TextStyle get bodyLarge => _lightTextTheme.bodyLarge!;
  static TextStyle get bodyMedium => _lightTextTheme.bodyMedium!;
  static TextStyle get labelLarge => _lightTextTheme.labelLarge!;
  static TextStyle get labelSmall => _lightTextTheme.labelSmall!;
}