import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/features/settings/cubit/settings_cubit.dart';
import 'package:life_log/features/settings/cubit/settings_state.dart';

void showThemeSheet(
  BuildContext context,
  SettingsCubit cubit,
  SettingsState state,
) {
  showModalBottomSheet(
    context: context,
    builder: (ctx) => SafeArea(
      child: Padding(
        padding: const .all(AppDimens.xl),
        child: Column(
          mainAxisSize: .min,
          crossAxisAlignment: .start,
          children: [
            Text(
              'settings.theme'.tr(),
              style: context.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: AppDimens.lg),
            _ThemeOption(
              label: 'settings.theme_light'.tr(),
              icon: Icons.light_mode_rounded,
              isSelected: state.settings.themeMode == 'light',
              onTap: () {
                cubit.setThemeMode('light');
                context.pop();
              },
            ),
            const SizedBox(height: AppDimens.sm),
            _ThemeOption(
              label: 'settings.theme_dark'.tr(),
              icon: Icons.dark_mode_rounded,
              isSelected: state.settings.themeMode == 'dark',
              onTap: () {
                cubit.setThemeMode('dark');
                context.pop();
              },
            ),
            const SizedBox(height: AppDimens.sm),
            _ThemeOption(
              label: 'settings.theme_system'.tr(),
              icon: Icons.settings_suggest_rounded,
              isSelected: state.settings.themeMode == 'system',
              onTap: () {
                cubit.setThemeMode('system');
                context.pop();
              },
            ),
            const SizedBox(height: AppDimens.lg),
          ],
        ),
      ),
    ),
  );
}

class ThemeChip extends StatelessWidget {
  final String themeMode;
  final VoidCallback onTap;

  const ThemeChip({super.key, required this.themeMode, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final (icon, label) = switch (themeMode) {
      'light' => (Icons.light_mode_rounded, 'settings.theme_light'.tr()),
      'system' => (
        Icons.settings_suggest_rounded,
        'settings.theme_system'.tr(),
      ),
      _ => (Icons.dark_mode_rounded, 'settings.theme_dark'.tr()),
    };

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: context.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: context.colorScheme.outline),
        ),
        child: Row(
          mainAxisSize: .min,
          children: [
            Icon(icon, size: 14, color: context.colorScheme.onSurfaceVariant),
            const SizedBox(width: 4),
            Text(
              label,
              style: context.textTheme.labelMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ThemeOption extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _ThemeOption({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      color: isSelected
          ? context.colorScheme.primaryContainer
          : context.theme.cardTheme.color,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimens.radiusMd),
        side: BorderSide(
          color: isSelected
              ? context.colorScheme.primary
              : context.colorScheme.outline.withValues(alpha: 0.5),
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimens.radiusMd),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimens.lg,
            vertical: AppDimens.md,
          ),
          child: Row(
            children: [
              Icon(
                icon,
                size: 22,
                color: isSelected
                    ? context.colorScheme.primary
                    : context.colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: AppDimens.md),
              Expanded(
                child: Text(
                  label,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onSurface,
                    fontWeight: isSelected ? .w600 : .w400,
                  ),
                ),
              ),
              if (isSelected)
                Icon(
                  Icons.check_rounded,
                  color: context.colorScheme.primary,
                  size: 20,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
