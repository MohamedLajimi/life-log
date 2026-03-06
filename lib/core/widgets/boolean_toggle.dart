import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';

class BooleanToggle extends StatelessWidget {
  final bool? value;
  final Color? selectedYesColor;
  final ValueChanged<bool> onChanged;

  const BooleanToggle({
    super.key,
    required this.value,
    this.selectedYesColor,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final yesColor = selectedYesColor ?? context.colorScheme.primary;

    return Container(
      decoration: BoxDecoration(
        borderRadius: .circular(AppDimens.md),
        border: .all(color: context.colorScheme.outlineVariant),
      ),
      child: Row(
        mainAxisSize: .min,
        children: [
          _ToggleOption(
            text: 'log.boolean_no'.tr(),
            isSelected: value == false,
            onTap: () => onChanged(false),
            isLeft: true,
            selectedColor: context.colorScheme.error,
          ),
          _ToggleOption(
            text: 'log.boolean_yes'.tr(),
            isSelected: value == true,
            onTap: () => onChanged(true),
            isLeft: false,
            selectedColor: yesColor,
          ),
        ],
      ),
    );
  }
}

class _ToggleOption extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isLeft;
  final Color selectedColor;

  const _ToggleOption({
    required this.text,
    required this.isSelected,
    required this.onTap,
    required this.isLeft,
    required this.selectedColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const .symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? selectedColor.withValues(alpha: 0.2)
              : Colors.transparent,
          borderRadius: .horizontal(
            left: isLeft ? const .circular(9) : .zero,
            right: !isLeft ? const .circular(9) : .zero,
          ),
        ),
        child: Text(
          text,
          style: context.textTheme.labelMedium?.copyWith(
            color: isSelected
                ? selectedColor
                : context.colorScheme.onSurfaceVariant,
            fontWeight: isSelected ? .w700 : .w500,
          ),
        ),
      ),
    );
  }
}
