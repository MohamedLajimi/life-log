import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/features/settings/cubit/settings_cubit.dart';
import 'package:life_log/features/settings/cubit/settings_state.dart';

void showLanguageSheet(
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
              'settings.language'.tr(),
              style: context.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: AppDimens.lg),
            _LanguageOption(
              label: 'settings.language_en'.tr(),
              flag: '🇬🇧',
              isSelected: state.settings.locale == 'en',
              onTap: () {
                cubit.setLocale('en');
                context.setLocale(const Locale('en'));
                context.pop();
              },
            ),
            const SizedBox(height: AppDimens.sm),
            _LanguageOption(
              label: 'settings.language_fr'.tr(),
              flag: '🇫🇷',
              isSelected: state.settings.locale == 'fr',
              onTap: () {
                cubit.setLocale('fr');
                context.setLocale(const Locale('fr'));
                Navigator.of(ctx).pop();
              },
            ),
            const SizedBox(height: AppDimens.lg),
          ],
        ),
      ),
    ),
  );
}

class LanguageChip extends StatelessWidget {
  final String locale;
  final VoidCallback onTap;

  const LanguageChip({super.key, required this.locale, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: context.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: context.colorScheme.outline),
        ),
        child: Text(
          locale == 'fr' ? '🇫🇷 FR' : '🇬🇧 EN',
          style: context.textTheme.labelMedium?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

class _LanguageOption extends StatelessWidget {
  final String label;
  final String flag;
  final bool isSelected;
  final VoidCallback onTap;

  const _LanguageOption({
    required this.label,
    required this.flag,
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
              Text(flag, style: const TextStyle(fontSize: 24)),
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
