import 'package:flutter/material.dart';

class AppRadius {
  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;
  static const double radiusFull = 999;

  static const BorderRadius borderSm = BorderRadius.all(Radius.circular(radiusSm));
  static const BorderRadius borderMd = BorderRadius.all(Radius.circular(radiusMd));
  static const BorderRadius borderLg = BorderRadius.all(Radius.circular(radiusLg));
  static const BorderRadius borderFull = BorderRadius.all(Radius.circular(radiusFull));

  static BorderRadius verticalTop(double radius) =>
      BorderRadius.vertical(top: Radius.circular(radius));
  static BorderRadius verticalBottom(double radius) =>
      BorderRadius.vertical(bottom: Radius.circular(radius));
}

class AppRadiusTheme extends ThemeExtension<AppRadiusTheme> {
  const AppRadiusTheme();

  @override
  AppRadiusTheme copyWith() => const AppRadiusTheme();

  @override
  AppRadiusTheme lerp(ThemeExtension<AppRadiusTheme>? other, double t) => this;
}

extension AppRadiusExt on BuildContext {
  AppRadiusTheme get radius => Theme.of(this).extension<AppRadiusTheme>()!;
}