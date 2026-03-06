import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:life_log/core/widgets/custom_icon_button.dart';
import 'app_colors.dart';
import 'app_dimens.dart';
import 'app_typography.dart';

abstract final class AppTheme {
  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      brightness: .dark,

      colorScheme: const ColorScheme.dark(
        primary: AppColors.primary,
        onPrimary: AppColors.textOnPrimary,
        primaryContainer: AppColors.primaryMuted,
        secondary: AppColors.primaryLight,
        onSecondary: AppColors.textOnPrimary,
        surface: AppColors.surface,
        onSurface: AppColors.textPrimary,
        onSurfaceVariant: AppColors.textSecondary,
        error: AppColors.error,
        onError: AppColors.textOnPrimary,
        outline: AppColors.border,
        outlineVariant: AppColors.borderLight,
      ),
      scaffoldBackgroundColor: AppColors.background,

      textTheme: AppTypography.textTheme,

      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: AppTypography.textTheme.titleLarge?.copyWith(
          color: AppColors.textPrimary,
          fontWeight: .w700,
        ),
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: .light,
          statusBarBrightness: .dark,
          systemNavigationBarColor: AppColors.navBackground,
          systemNavigationBarIconBrightness: Brightness.light,
        ),
        iconTheme: const IconThemeData(color: AppColors.textPrimary, size: 22),
      ),

      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.navBackground,
        selectedItemColor: AppColors.navActive,
        unselectedItemColor: AppColors.navInactive,
        type: .fixed,
        elevation: 0,
        showUnselectedLabels: true,
        selectedLabelStyle: TextStyle(
          fontSize: 11,
          fontWeight: .w600,
          height: 1.8,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 11,
          fontWeight: .w500,
          height: 1.8,
        ),
      ),

      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.navBackground,
        indicatorColor: AppColors.primary.withValues(alpha: 0.15),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        height: 70,
        labelBehavior: .alwaysShow,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: AppColors.navActive, size: 24);
          }
          return const IconThemeData(color: AppColors.navInactive, size: 22);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              fontSize: 11,
              fontWeight: .w600,
              color: AppColors.navActive,
            );
          }
          return const TextStyle(
            fontSize: 11,
            fontWeight: .w500,
            color: AppColors.navInactive,
          );
        }),
      ),

      cardTheme: CardThemeData(
        color: AppColors.surfaceCard,
        elevation: 0,
        shape: RoundedSuperellipseBorder(
          borderRadius: .circular(AppDimens.radiusMd),
          side: const BorderSide(color: AppColors.border, width: 0.5),
        ),
        margin: EdgeInsets.zero,
      ),

      timePickerTheme: TimePickerThemeData(
        backgroundColor: AppColors.surfaceCard,
        hourMinuteColor: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppColors.primary.withValues(alpha: 0.15)
              : AppColors.surfaceLight,
        ),
        hourMinuteTextColor: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppColors.primary
              : AppColors.textPrimary,
        ),
        dayPeriodColor: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppColors.primary.withValues(alpha: 0.15)
              : Colors.transparent,
        ),
        dayPeriodTextColor: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppColors.primary
              : AppColors.textSecondary,
        ),
        dayPeriodBorderSide: const BorderSide(color: AppColors.border),
        dayPeriodShape: RoundedSuperellipseBorder(
          borderRadius: .circular(AppDimens.radiusMd),
        ),
        dayPeriodTextStyle: AppTypography.textTheme.bodyLarge?.copyWith(
          fontWeight: .w600,
        ),
        hourMinuteShape: RoundedSuperellipseBorder(
          borderRadius: .circular(AppDimens.radiusLg),
        ),
        hourMinuteTextStyle: AppTypography.textTheme.displayMedium?.copyWith(
          fontWeight: .w700,
        ),
        dialBackgroundColor: AppColors.surfaceLight,
        dialHandColor: AppColors.primary,
        dialTextColor: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppColors.textOnPrimary
              : AppColors.textPrimary,
        ),
        entryModeIconColor: AppColors.primaryLight,
        helpTextStyle: AppTypography.textTheme.labelMedium?.copyWith(
          color: AppColors.textSecondary,
        ),
        confirmButtonStyle: TextButton.styleFrom(
          textStyle: TextStyle(
            fontSize: 14,
            fontWeight: .w500,
            fontFamily: 'PlusJakartaSans',
          ),
          foregroundColor: AppColors.primary,
        ),
        cancelButtonStyle: TextButton.styleFrom(
          textStyle: TextStyle(
            fontSize: 14,
            fontWeight: .w500,
            fontFamily: 'PlusJakartaSans',
          ),
          foregroundColor: AppColors.textSecondary,
        ),
      ),

      listTileTheme: ListTileThemeData(
        tileColor: AppColors.surfaceCard,
        shape: RoundedSuperellipseBorder(
          borderRadius: .circular(AppDimens.radiusMd),
          side: const BorderSide(color: AppColors.border, width: 0.5),
        ),
        contentPadding: const .symmetric(horizontal: 16, vertical: 0),
        iconColor: AppColors.primaryLight,
        textColor: AppColors.textPrimary,
        titleTextStyle: AppTypography.textTheme.bodyMedium?.copyWith(
          color: AppColors.textPrimary,
          fontWeight: .w500,
        ),
        subtitleTextStyle: AppTypography.textTheme.bodySmall?.copyWith(
          color: AppColors.textTertiary,
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.textOnPrimary,
          elevation: 0,
          padding: const .symmetric(horizontal: 32, vertical: 16),
          minimumSize: const Size(.infinity, 56),
          shape: RoundedSuperellipseBorder(borderRadius: .circular(16)),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: .w600,
            letterSpacing: 0.3,
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.textPrimary,
          side: const BorderSide(color: AppColors.border, width: 0.5),
          padding: const .symmetric(horizontal: 24, vertical: 14),
          shape: RoundedSuperellipseBorder(borderRadius: .circular(12)),
          textStyle: const TextStyle(fontSize: 14, fontWeight: .w500),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primaryLight,
          textStyle: const TextStyle(fontSize: 14, fontWeight: .w500),
        ),
      ),

      actionIconTheme: ActionIconThemeData(
        backButtonIconBuilder: (context) =>
            const CustomIconButton(icon: Icons.chevron_left_rounded),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceCard,
        contentPadding: const .symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: .circular(12),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: .circular(12),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: .circular(12),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: .circular(12),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        hintStyle: const TextStyle(
          color: AppColors.textTertiary,
          fontSize: 14,
          fontWeight: .w400,
        ),
        labelStyle: const TextStyle(
          color: AppColors.textSecondary,
          fontSize: 14,
          fontWeight: .w500,
        ),
      ),

      chipTheme: ChipThemeData(
        backgroundColor: AppColors.chipUnselected,
        selectedColor: AppColors.chipSelected,
        side: const BorderSide(
          color: AppColors.chipUnselectedBorder,
          width: 0.5,
        ),
        shape: RoundedSuperellipseBorder(borderRadius: .circular(24)),
        padding: const .symmetric(horizontal: 12, vertical: 8),
        labelStyle: const TextStyle(
          color: AppColors.textPrimary,
          fontSize: 14,
          fontWeight: .w500,
        ),
        showCheckmark: false,
      ),

      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.textOnPrimary;
          }
          return AppColors.textSecondary;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.toggleActive;
          }
          return AppColors.toggleInactive;
        }),
        trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
      ),

      sliderTheme: SliderThemeData(
        activeTrackColor: AppColors.primary,
        inactiveTrackColor: AppColors.surfaceLight,
        thumbColor: AppColors.primaryLight,
        overlayColor: AppColors.primary.withValues(alpha: 0.15),
        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
        trackHeight: 4,
        valueIndicatorTextStyle: const TextStyle(
          color: AppColors.textOnPrimary,
          fontSize: 13,
          fontWeight: .w600,
        ),
      ),

      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.surface,
        modalBackgroundColor: AppColors.surface,
        shape: RoundedSuperellipseBorder(
          borderRadius: .vertical(top: Radius.circular(20)),
        ),
        dragHandleColor: AppColors.textTertiary,
        showDragHandle: true,
      ),

      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.surface,
        shape: RoundedSuperellipseBorder(
          borderRadius: .circular(20),
          side: const BorderSide(color: AppColors.border),
        ),
        titleTextStyle: const TextStyle(
          color: AppColors.textPrimary,
          fontSize: 18,
          fontWeight: .w600,
        ),
        contentTextStyle: const TextStyle(
          color: AppColors.textSecondary,
          fontSize: 14,
          fontWeight: .w400,
        ),
      ),

      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.surfaceLight,
        contentTextStyle: const TextStyle(
          color: AppColors.textPrimary,
          fontSize: 14,
        ),
        shape: RoundedSuperellipseBorder(borderRadius: .circular(12)),
        behavior: .floating,
        elevation: 0,
      ),

      dividerTheme: const DividerThemeData(
        color: AppColors.divider,
        thickness: 1,
        space: 1,
      ),

      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.primary,
        linearTrackColor: AppColors.surfaceLight,
        circularTrackColor: AppColors.surfaceLight,
      ),

      iconTheme: const IconThemeData(color: AppColors.textSecondary, size: 22),

      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textOnPrimary,
        elevation: 4,
        shape: RoundedSuperellipseBorder(borderRadius: .circular(16)),
      ),

      splashColor: AppColors.primary.withValues(alpha: 0.08),
      highlightColor: AppColors.primary.withValues(alpha: 0.05),
    );
  }

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      brightness: .light,

      colorScheme: const ColorScheme.light(
        primary: AppColorsLight.primary,
        onPrimary: AppColorsLight.textOnPrimary,
        primaryContainer: AppColorsLight.primaryMuted,
        secondary: AppColorsLight.primaryLight,
        onSecondary: AppColorsLight.textOnPrimary,
        surface: AppColorsLight.surface,
        onSurface: AppColorsLight.textPrimary,
        onSurfaceVariant: AppColorsLight.textSecondary,
        error: AppColorsLight.error,
        onError: AppColorsLight.textOnPrimary,
        outline: AppColorsLight.border,
        outlineVariant: AppColorsLight.borderLight,
      ),
      scaffoldBackgroundColor: AppColorsLight.background,

      textTheme: AppTypography.textTheme.apply(
        bodyColor: AppColorsLight.textPrimary,
        displayColor: AppColorsLight.textPrimary,
      ),

      appBarTheme: AppBarTheme(
        backgroundColor: AppColorsLight.background,
        foregroundColor: AppColorsLight.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: AppTypography.textTheme.titleLarge?.copyWith(
          color: AppColorsLight.textPrimary,
          fontWeight: .w700,
        ),
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: .dark,
          statusBarBrightness: .light,
          systemNavigationBarColor: AppColorsLight.navBackground,
          systemNavigationBarIconBrightness: Brightness.dark,
        ),
        iconTheme: const IconThemeData(
          color: AppColorsLight.textPrimary,
          size: 22,
        ),
      ),

      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColorsLight.navBackground,
        selectedItemColor: AppColorsLight.navActive,
        unselectedItemColor: AppColorsLight.navInactive,
        type: .fixed,
        elevation: 0,
        showUnselectedLabels: true,
        selectedLabelStyle: TextStyle(
          fontSize: 11,
          fontWeight: .w600,
          height: 1.8,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 11,
          fontWeight: .w500,
          height: 1.8,
        ),
      ),

      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColorsLight.navBackground,
        indicatorColor: AppColorsLight.primary.withValues(alpha: 0.12),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        height: 70,
        labelBehavior: .alwaysShow,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(
              color: AppColorsLight.navActive,
              size: 24,
            );
          }
          return const IconThemeData(
            color: AppColorsLight.navInactive,
            size: 22,
          );
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              fontSize: 11,
              fontWeight: .w600,
              color: AppColorsLight.navActive,
            );
          }
          return const TextStyle(
            fontSize: 11,
            fontWeight: .w500,
            color: AppColorsLight.navInactive,
          );
        }),
      ),

      cardTheme: CardThemeData(
        color: AppColorsLight.surfaceCard,
        elevation: 0,
        shape: RoundedSuperellipseBorder(
          borderRadius: .circular(AppDimens.radiusMd),
          side: const BorderSide(color: AppColorsLight.border, width: 0.5),
        ),
        margin: EdgeInsets.zero,
      ),

      timePickerTheme: TimePickerThemeData(
        backgroundColor: AppColorsLight.surface,
        hourMinuteColor: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppColorsLight.primary.withValues(alpha: 0.12)
              : AppColorsLight.surfaceLight,
        ),
        hourMinuteTextColor: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppColorsLight.primary
              : AppColorsLight.textPrimary,
        ),
        dayPeriodColor: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppColorsLight.primary.withValues(alpha: 0.12)
              : Colors.transparent,
        ),
        dayPeriodTextColor: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppColorsLight.primary
              : AppColorsLight.textSecondary,
        ),
        dayPeriodBorderSide: const BorderSide(color: AppColorsLight.border),
        dayPeriodShape: RoundedSuperellipseBorder(
          borderRadius: .circular(AppDimens.radiusMd),
        ),
        dayPeriodTextStyle: AppTypography.textTheme.bodyLarge?.copyWith(
          fontWeight: .w600,
          color: AppColorsLight.textPrimary,
        ),
        hourMinuteShape: RoundedSuperellipseBorder(
          borderRadius: .circular(AppDimens.radiusLg),
        ),
        hourMinuteTextStyle: AppTypography.textTheme.displayMedium?.copyWith(
          fontWeight: .w700,
          color: AppColorsLight.textPrimary,
        ),
        dialBackgroundColor: AppColorsLight.surfaceLight,
        dialHandColor: AppColorsLight.primary,
        dialTextColor: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppColorsLight.textOnPrimary
              : AppColorsLight.textPrimary,
        ),
        entryModeIconColor: AppColorsLight.primaryLight,
        helpTextStyle: AppTypography.textTheme.labelMedium?.copyWith(
          color: AppColorsLight.textSecondary,
        ),
        confirmButtonStyle: TextButton.styleFrom(
          textStyle: TextStyle(
            fontSize: 14,
            fontWeight: .w500,
            fontFamily: 'PlusJakartaSans',
          ),
          foregroundColor: AppColorsLight.primary,
        ),
        cancelButtonStyle: TextButton.styleFrom(
          textStyle: TextStyle(
            fontSize: 14,
            fontWeight: .w500,
            fontFamily: 'PlusJakartaSans',
          ),
          foregroundColor: AppColorsLight.textSecondary,
        ),
      ),

      listTileTheme: ListTileThemeData(
        tileColor: AppColorsLight.surfaceCard,
        shape: RoundedSuperellipseBorder(
          borderRadius: .circular(AppDimens.radiusMd),
          side: const BorderSide(color: AppColorsLight.border, width: 0.5),
        ),
        contentPadding: const .symmetric(horizontal: 16, vertical: 0),
        iconColor: AppColorsLight.primaryLight,
        textColor: AppColorsLight.textPrimary,
        titleTextStyle: AppTypography.textTheme.bodyMedium?.copyWith(
          color: AppColorsLight.textPrimary,
          fontWeight: .w500,
        ),
        subtitleTextStyle: AppTypography.textTheme.bodySmall?.copyWith(
          color: AppColorsLight.textTertiary,
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColorsLight.primary,
          foregroundColor: AppColorsLight.textOnPrimary,
          elevation: 0,
          padding: const .symmetric(horizontal: 32, vertical: 16),
          minimumSize: const Size(.infinity, 56),
          shape: RoundedSuperellipseBorder(borderRadius: .circular(16)),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: .w600,
            letterSpacing: 0.3,
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColorsLight.textPrimary,
          side: const BorderSide(color: AppColorsLight.border, width: 0.5),
          padding: const .symmetric(horizontal: 24, vertical: 14),
          shape: RoundedSuperellipseBorder(borderRadius: .circular(12)),
          textStyle: const TextStyle(fontSize: 14, fontWeight: .w500),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColorsLight.primaryLight,
          textStyle: const TextStyle(fontSize: 14, fontWeight: .w500),
        ),
      ),

      actionIconTheme: ActionIconThemeData(
        backButtonIconBuilder: (context) =>
            const CustomIconButton(icon: Icons.chevron_left_rounded),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColorsLight.surfaceCard,
        contentPadding: const .symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: .circular(12),
          borderSide: const BorderSide(color: AppColorsLight.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: .circular(12),
          borderSide: const BorderSide(color: AppColorsLight.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: .circular(12),
          borderSide: const BorderSide(
            color: AppColorsLight.primary,
            width: 1.5,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: .circular(12),
          borderSide: const BorderSide(color: AppColorsLight.error),
        ),
        hintStyle: const TextStyle(
          color: AppColorsLight.textTertiary,
          fontSize: 14,
          fontWeight: .w400,
        ),
        labelStyle: const TextStyle(
          color: AppColorsLight.textSecondary,
          fontSize: 14,
          fontWeight: .w500,
        ),
      ),

      chipTheme: ChipThemeData(
        backgroundColor: AppColorsLight.chipUnselected,
        selectedColor: AppColorsLight.chipSelected,
        side: const BorderSide(
          color: AppColorsLight.chipUnselectedBorder,
          width: 0.5,
        ),
        shape: RoundedSuperellipseBorder(borderRadius: .circular(24)),
        padding: const .symmetric(horizontal: 12, vertical: 8),
        labelStyle: const TextStyle(
          color: AppColorsLight.textPrimary,
          fontSize: 14,
          fontWeight: .w500,
        ),
        showCheckmark: false,
      ),

      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColorsLight.textOnPrimary;
          }
          return AppColorsLight.textSecondary;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColorsLight.toggleActive;
          }
          return AppColorsLight.toggleInactive;
        }),
        trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
      ),

      sliderTheme: SliderThemeData(
        activeTrackColor: AppColorsLight.primary,
        inactiveTrackColor: AppColorsLight.surfaceLight,
        thumbColor: AppColorsLight.primaryLight,
        overlayColor: AppColorsLight.primary.withValues(alpha: 0.12),
        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
        trackHeight: 4,
        valueIndicatorTextStyle: const TextStyle(
          color: AppColorsLight.textOnPrimary,
          fontSize: 13,
          fontWeight: .w600,
        ),
      ),

      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColorsLight.surface,
        modalBackgroundColor: AppColorsLight.surface,
        shape: RoundedSuperellipseBorder(
          borderRadius: .vertical(top: Radius.circular(20)),
        ),
        dragHandleColor: AppColorsLight.textTertiary,
        showDragHandle: true,
      ),

      dialogTheme: DialogThemeData(
        backgroundColor: AppColorsLight.surface,
        shape: RoundedSuperellipseBorder(
          borderRadius: .circular(20),
          side: const BorderSide(color: AppColorsLight.border),
        ),
        titleTextStyle: const TextStyle(
          color: AppColorsLight.textPrimary,
          fontSize: 18,
          fontWeight: .w600,
        ),
        contentTextStyle: const TextStyle(
          color: AppColorsLight.textSecondary,
          fontSize: 14,
          fontWeight: .w400,
        ),
      ),

      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColorsLight.surfaceCard,
        contentTextStyle: const TextStyle(
          color: AppColorsLight.textPrimary,
          fontSize: 14,
        ),
        shape: RoundedSuperellipseBorder(borderRadius: .circular(12)),
        behavior: .floating,
        elevation: 2,
      ),

      dividerTheme: const DividerThemeData(
        color: AppColorsLight.divider,
        thickness: 1,
        space: 1,
      ),

      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColorsLight.primary,
        linearTrackColor: AppColorsLight.surfaceLight,
        circularTrackColor: AppColorsLight.surfaceLight,
      ),

      iconTheme: const IconThemeData(
        color: AppColorsLight.textSecondary,
        size: 22,
      ),

      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColorsLight.primary,
        foregroundColor: AppColorsLight.textOnPrimary,
        elevation: 2,
        shape: RoundedSuperellipseBorder(borderRadius: .circular(16)),
      ),

      splashColor: AppColorsLight.primary.withValues(alpha: 0.06),
      highlightColor: AppColorsLight.primary.withValues(alpha: 0.04),
    );
  }
}
