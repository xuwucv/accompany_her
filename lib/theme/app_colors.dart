import 'package:flutter/material.dart';

class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.brand,
    required this.surfaceRaised,
    required this.success,
    required this.warning,
  });

  final Color brand;
  final Color surfaceRaised;
  final Color success;
  final Color warning;

  static const light = AppColors(
    brand: Color(0xFF1F7A68),
    surfaceRaised: Color(0xFFFFFFFF),
    success: Color(0xFF2E7D32),
    warning: Color(0xFFB26A00),
  );

  @override
  AppColors copyWith({
    Color? brand,
    Color? surfaceRaised,
    Color? success,
    Color? warning,
  }) {
    return AppColors(
      brand: brand ?? this.brand,
      surfaceRaised: surfaceRaised ?? this.surfaceRaised,
      success: success ?? this.success,
      warning: warning ?? this.warning,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) {
      return this;
    }

    return AppColors(
      brand: Color.lerp(brand, other.brand, t)!,
      surfaceRaised: Color.lerp(surfaceRaised, other.surfaceRaised, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
    );
  }
}

extension AppColorsX on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}
