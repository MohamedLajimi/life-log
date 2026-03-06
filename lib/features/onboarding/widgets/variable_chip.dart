import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:life_log/core/theme/app_colors.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/domain/models/variable.dart';
import 'package:life_log/core/widgets/variable_icon.dart';

class VariableChip extends StatelessWidget {
  final Variable variable;
  final bool isSelected;
  final VoidCallback onTap;

  const VariableChip({
    super.key,
    required this.variable,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      child: Card(
        color: isSelected ? AppColors.chipSelected : AppColors.chipUnselected,
        elevation: isSelected ? 4 : 2,
        child: Padding(
          padding: const .all(AppDimens.lg),
          child: Row(
            children: [
              VariableIcon(
                iconStr: variable.icon,
                size: 24,
                color: isSelected
                    ? context.colorScheme.primary
                    : context.colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: AppDimens.xl),
              Expanded(
                child: Text(
                  variable.displayName,
                  style: context.textTheme.titleSmall?.copyWith(
                    color: isSelected
                        ? context.colorScheme.onSurface
                        : context.colorScheme.onSurfaceVariant,
                  ),
                  overflow: .ellipsis,
                ),
              ),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: isSelected
                    ? Container(
                        key: const ValueKey('check'),
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: context.colorScheme.primary,
                          borderRadius: .circular(6),
                        ),
                        child: const Icon(
                          Icons.check_rounded,
                          size: 14,
                          color: AppColors.textOnPrimary,
                        ),
                      )
                    : const SizedBox(
                        key: ValueKey('empty'),
                        width: AppDimens.xs,
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
