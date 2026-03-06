import 'package:flutter/material.dart';

abstract final class AppColors {
  // ─── Backgrounds ──────────────────────────────────────────
  static const Color background = Color(
    0xFF0C101F,
  ); // Slightly lighter than 0xFF0A0E1A
  static const Color surface = Color(0xFF121829);
  static const Color surfaceLight = Color(0xFF1A2137);
  static const Color surfaceCard = Color(0xFF151B2E);

  // ─── Primary (Purple / Violet) ────────────────────────────
  static const Color primary = Color(0xFF7C5CFC);
  static const Color primaryLight = Color(0xFF9B7FFF);
  static const Color primaryDark = Color(0xFF5A3FD6);
  static const Color primaryMuted = Color(0xFF2D2554);

  // ─── Gradients ────────────────────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF7C5CFC), Color(0xFFB07CFE)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient primaryButtonGradient = LinearGradient(
    colors: [Color(0xFF7C5CFC), Color(0xFFA78BFA)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient backgroundGradient = LinearGradient(
    colors: [Color(0xFF0F1426), Color(0xFF0C101F)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient cardGlowGradient = LinearGradient(
    colors: [Color(0x207C5CFC), Color(0x00000000)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  // ─── Text ─────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFFF0F0F5);
  static const Color textSecondary = Color(0xFF8E8EA0);
  static const Color textTertiary = Color(0xFF5A5A72);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // ─── Borders & Dividers ───────────────────────────────────
  static const Color border = Color(0xFF252B43);
  static const Color borderLight = Color(0xFF2F3654);
  static const Color borderGlow = Color(0x407C5CFC);
  static const Color divider = Color(0xFF1E2436);

  // ─── Status & Semantic ────────────────────────────────────
  static const Color success = Color(0xFF34D399);
  static const Color successMuted = Color(0xFF0D3B2E);
  static const Color warning = Color(0xFFFBBF24);
  static const Color warningMuted = Color(0xFF3B3010);
  static const Color error = Color(0xFFEF4444);
  static const Color errorMuted = Color(0xFF3B1010);
  static const Color info = Color(0xFF60A5FA);
  static const Color infoMuted = Color(0xFF102B4D);

  // ─── Chart Colors ─────────────────────────────────────────
  static const Color chartPurple = Color(0xFF7C5CFC);
  static const Color chartPurpleLight = Color(0xFFA78BFA);
  static const Color chartMuted = Color(0xFF2A2F4A);
  static const Color chartBar = Color(0xFF7C5CFC);
  static const Color chartBarInactive = Color(0xFF252B43);

  // ─── Correlation Strength ─────────────────────────────────
  static const Color correlationStrong = Color(0xFF34D399);
  static const Color correlationSteady = Color(0xFFFBBF24);
  static const Color correlationImpact = Color(0xFFEF4444);

  // ─── Glassmorphism ────────────────────────────────────────
  static const Color glassBackground = Color(0x15FFFFFF);
  static const Color glassBorder = Color(0x20FFFFFF);

  // ─── Variable Chip (selected vs unselected) ───────────────
  static const Color chipSelected = Color(0xFF1E2745);
  static const Color chipSelectedBorder = Color(0xFF7C5CFC);
  static const Color chipUnselected = Color(0xFF151B2E);
  static const Color chipUnselectedBorder = Color(0xFF252B43);

  // ─── Bottom Nav ───────────────────────────────────────────
  static const Color navBackground = Color(0xFF0D1120);
  static const Color navActive = Color(0xFF7C5CFC);
  static const Color navInactive = Color(0xFF5A5A72);

  // ─── Toggle / Switch ──────────────────────────────────────
  static const Color toggleActive = Color(0xFF7C5CFC);
  static const Color toggleInactive = Color(0xFF252B43);

  // ─── Streak ───────────────────────────────────────────────
  static const Color streakOrange = Color(0xFFFB923C);
  static const Color streakBackground = Color(0xFF2E1A0D);
}

/// Light mode color palette — mirrors every token in [AppColors].
abstract final class AppColorsLight {
  // ─── Backgrounds ──────────────────────────────────────────
  static const Color background = Color(0xFFF6F7FB);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceLight = Color(0xFFEEEFF5);
  static const Color surfaceCard = Color(0xFFF0F1F6);

  // ─── Primary (Purple / Violet) ────────────────────────────
  static const Color primary = Color(0xFF6C4CE6);
  static const Color primaryLight = Color(0xFF8B6FFF);
  static const Color primaryDark = Color(0xFF4E35B5);
  static const Color primaryMuted = Color(0xFFE8E0FF);

  // ─── Gradients ────────────────────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF6C4CE6), Color(0xFF9B7CFE)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient primaryButtonGradient = LinearGradient(
    colors: [Color(0xFF6C4CE6), Color(0xFF8B6FFF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient backgroundGradient = LinearGradient(
    colors: [Color(0xFFF6F7FB), Color(0xFFEEEFF5)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient cardGlowGradient = LinearGradient(
    colors: [Color(0x106C4CE6), Color(0x00000000)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  // ─── Text ─────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFF1A1D2E);
  static const Color textSecondary = Color(0xFF6B7085);
  static const Color textTertiary = Color(0xFF9DA2B5);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // ─── Borders & Dividers ───────────────────────────────────
  static const Color border = Color(0xFFDFE1EB);
  static const Color borderLight = Color(0xFFE8EAF0);
  static const Color borderGlow = Color(0x306C4CE6);
  static const Color divider = Color(0xFFE4E6ED);

  // ─── Status & Semantic ────────────────────────────────────
  static const Color success = Color(0xFF16A34A);
  static const Color successMuted = Color(0xFFDCFCE7);
  static const Color warning = Color(0xFFD97706);
  static const Color warningMuted = Color(0xFFFEF3C7);
  static const Color error = Color(0xFFDC2626);
  static const Color errorMuted = Color(0xFFFEE2E2);
  static const Color info = Color(0xFF2563EB);
  static const Color infoMuted = Color(0xFFDBEAFE);

  // ─── Chart Colors ─────────────────────────────────────────
  static const Color chartPurple = Color(0xFF6C4CE6);
  static const Color chartPurpleLight = Color(0xFF8B6FFF);
  static const Color chartMuted = Color(0xFFE8E0FF);
  static const Color chartBar = Color(0xFF6C4CE6);
  static const Color chartBarInactive = Color(0xFFE4E6ED);

  // ─── Correlation Strength ─────────────────────────────────
  static const Color correlationStrong = Color(0xFF16A34A);
  static const Color correlationSteady = Color(0xFFD97706);
  static const Color correlationImpact = Color(0xFFDC2626);

  // ─── Glassmorphism ────────────────────────────────────────
  static const Color glassBackground = Color(0x10000000);
  static const Color glassBorder = Color(0x18000000);

  // ─── Variable Chip (selected vs unselected) ───────────────
  static const Color chipSelected = Color(0xFFE8E0FF);
  static const Color chipSelectedBorder = Color(0xFF6C4CE6);
  static const Color chipUnselected = Color(0xFFF0F1F6);
  static const Color chipUnselectedBorder = Color(0xFFDFE1EB);

  // ─── Bottom Nav ───────────────────────────────────────────
  static const Color navBackground = Color(0xFFFFFFFF);
  static const Color navActive = Color(0xFF6C4CE6);
  static const Color navInactive = Color(0xFF9DA2B5);

  // ─── Toggle / Switch ──────────────────────────────────────
  static const Color toggleActive = Color(0xFF6C4CE6);
  static const Color toggleInactive = Color(0xFFDFE1EB);

  // ─── Streak ───────────────────────────────────────────────
  static const Color streakOrange = Color(0xFFEA580C);
  static const Color streakBackground = Color(0xFFFFF7ED);
}
