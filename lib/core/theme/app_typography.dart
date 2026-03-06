import 'package:flutter/material.dart';
import 'app_colors.dart';

abstract final class AppTypography {
  static const String _fontFamily = 'PlusJakartaSans';

  static TextTheme get textTheme => TextTheme(
    displayLarge: const TextStyle(
      fontFamily: _fontFamily,
      fontSize: 32,
      fontWeight: .w800,
      color: AppColors.textPrimary,
      letterSpacing: -1.0,
      height: 1.15,
    ),
    displayMedium: const TextStyle(
      fontFamily: _fontFamily,
      fontSize: 28,
      fontWeight: .w700,
      color: AppColors.textPrimary,
      letterSpacing: -0.8,
      height: 1.2,
    ),
    displaySmall: const TextStyle(
      fontFamily: _fontFamily,
      fontSize: 24,
      fontWeight: .w700,
      color: AppColors.textPrimary,
      letterSpacing: -0.6,
      height: 1.2,
    ),

    headlineLarge: const TextStyle(
      fontFamily: _fontFamily,
      fontSize: 22,
      fontWeight: .w700,
      color: AppColors.textPrimary,
      letterSpacing: -0.5,
      height: 1.25,
    ),
    headlineMedium: const TextStyle(
      fontFamily: _fontFamily,
      fontSize: 20,
      fontWeight: .w600,
      color: AppColors.textPrimary,
      letterSpacing: -0.5,
      height: 1.25,
    ),
    headlineSmall: const TextStyle(
      fontFamily: _fontFamily,
      fontSize: 18,
      fontWeight: .w600,
      color: AppColors.textPrimary,
      letterSpacing: -0.4,
      height: 1.3,
    ),

    titleLarge: const TextStyle(
      fontFamily: _fontFamily,
      fontSize: 17,
      fontWeight: .w600,
      color: AppColors.textPrimary,
      letterSpacing: -0.3,
      height: 1.3,
    ),
    titleMedium: const TextStyle(
      fontFamily: _fontFamily,
      fontSize: 15,
      fontWeight: .w600,
      color: AppColors.textPrimary,
      letterSpacing: -0.3,
      height: 1.35,
    ),
    titleSmall: const TextStyle(
      fontFamily: _fontFamily,
      fontSize: 13,
      fontWeight: .w600,
      color: AppColors.textPrimary,
      height: 1.35,
    ),

    bodyLarge: const TextStyle(
      fontFamily: _fontFamily,
      fontSize: 16,
      fontWeight: .w400,
      color: AppColors.textPrimary,
      letterSpacing: -0.3,
      height: 1.4,
    ),
    bodyMedium: const TextStyle(
      fontFamily: _fontFamily,
      fontSize: 14,
      fontWeight: .w400,
      color: AppColors.textPrimary,
      letterSpacing: -0.1,
      height: 1.4,
    ),
    bodySmall: const TextStyle(
      fontFamily: _fontFamily,
      fontSize: 12,
      fontWeight: .w400,
      color: AppColors.textSecondary,
      height: 1.4,
    ),

    labelLarge: const TextStyle(
      fontFamily: _fontFamily,
      fontSize: 14,
      fontWeight: .w600,
      color: AppColors.textPrimary,
      letterSpacing: -0.1,
      height: 1.2,
    ),
    labelMedium: const TextStyle(
      fontFamily: _fontFamily,
      fontSize: 12,
      fontWeight: .w500,
      color: AppColors.textSecondary,
      letterSpacing: 0.0,
      height: 1.2,
    ),
    labelSmall: const TextStyle(
      fontFamily: _fontFamily,
      fontSize: 10,
      fontWeight: .w500,
      color: AppColors.textTertiary,
      letterSpacing: 0.1,
      height: 1.2,
    ),
  );
}
