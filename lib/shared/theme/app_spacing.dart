import 'package:flutter/material.dart';

class AppSpacing {
  static const double space4 = 4;
  static const double space8 = 8;
  static const double space12 = 12;
  static const double space16 = 16;
  static const double space24 = 24;
  static const double space32 = 32;
  static const double space48 = 48;
  static const double space56 = 56;
  static const double space64 = 64;

  // Semantic
  static const double xs = space4;
  static const double sm = space8;
  static const double md = space16;
  static const double lg = space24;
  static const double xl = space32;
  static const double xxl = space48;
}

class AppSpacingTheme extends ThemeExtension<AppSpacingTheme> {
  const AppSpacingTheme();

  @override
  AppSpacingTheme copyWith() => const AppSpacingTheme();

  @override
  AppSpacingTheme lerp(ThemeExtension<AppSpacingTheme>? other, double t) => this;
}

extension AppSpacingExt on BuildContext {
  AppSpacingTheme get spacing => Theme.of(this).extension<AppSpacingTheme>()!;
}