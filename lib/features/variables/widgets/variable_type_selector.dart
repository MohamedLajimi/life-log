import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_colors.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/domain/models/variable.dart';

class VariableTypeSelector extends StatelessWidget {
  final VariableType selectedType;
  final bool isEditing;
  final ValueChanged<VariableType> onChanged;

  const VariableTypeSelector({
    super.key,
    required this.selectedType,
    required this.isEditing,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Card(
          child: ClipRRect(
            borderRadius: .circular(16),
            child: Column(
              children: VariableType.values.map((type) {
                final isSelected = type == selectedType;
                return InkWell(
                  onTap: isEditing ? null : () => onChanged(type),
                  child: Container(
                    padding: const .all(AppDimens.md),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? context.colorScheme.primary.withValues(alpha: 0.1)
                          : Colors.transparent,
                      border: Border(
                        bottom: type != VariableType.values.last
                            ? const BorderSide(
                                color: AppColors.border,
                                width: 0.5,
                              )
                            : BorderSide.none,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          type.icon,
                          color: isSelected
                              ? context.colorScheme.primary
                              : AppColors.textTertiary,
                          size: 20,
                        ),
                        const SizedBox(width: AppDimens.md),
                        Expanded(
                          child: Text(
                            type.displayName,
                            style: TextStyle(
                              color: isSelected
                                  ? context.colorScheme.primary
                                  : (isEditing
                                        ? AppColors.textTertiary
                                        : AppColors.textSecondary),
                              fontWeight: isSelected ? .w600 : .normal,
                            ),
                          ),
                        ),
                        if (isSelected)
                          Icon(
                            Icons.check_circle_rounded,
                            color: context.colorScheme.primary,
                            size: 20,
                          ),
                        if (!isSelected && isEditing)
                          const Icon(
                            Icons.lock_outline_rounded,
                            color: AppColors.textTertiary,
                            size: 16,
                          ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
        if (isEditing)
          Padding(
            padding: const EdgeInsets.only(top: AppDimens.md),
            child: Text(
              'variables.type_lock_warning'.tr(),
              style: context.textTheme.bodySmall?.copyWith(
                color: AppColors.warning,
              ),
            ),
          ),
      ],
    );
  }
}
