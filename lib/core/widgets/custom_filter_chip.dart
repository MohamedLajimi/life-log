import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';

class CustomFilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback? onTap;
  final bool isSecondary;

  const CustomFilterChip({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.isSecondary = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const .symmetric(
          horizontal: AppDimens.lg,
          vertical: AppDimens.sm,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? (isSecondary
                    ? context.colorScheme.secondaryContainer
                    : context.colorScheme.primaryContainer)
              : context.colorScheme.surfaceContainerHighest,
          borderRadius: .circular(AppDimens.radiusXl),
          border: .all(
            color: isSelected
                ? (isSecondary
                      ? context.colorScheme.secondary
                      : context.colorScheme.primary)
                : context.colorScheme.outlineVariant,
            width: isSelected ? 1 : 0.5,
          ),
        ),
        child: Text(
          label,
          style: context.textTheme.labelMedium?.copyWith(
            color: isSelected
                ? (isSecondary
                      ? context.colorScheme.onSecondaryContainer
                      : context.colorScheme.onPrimaryContainer)
                : context.colorScheme.onSurfaceVariant,
            fontWeight: isSelected ? .w600 : .normal,
          ),
        ),
      ),
    );
  }
}
