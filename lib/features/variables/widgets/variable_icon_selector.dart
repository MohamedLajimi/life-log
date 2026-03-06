import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_colors.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/utils/app_icons.dart';
import 'package:life_log/core/widgets/variable_icon.dart';

class VariableIconSelector extends StatelessWidget {
  final String selectedIcon;
  final ValueChanged<String> onChanged;

  const VariableIconSelector({
    super.key,
    required this.selectedIcon,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: AppDimens.cardPadding,
        child: GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 6,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
          ),
          itemCount: AppIcons.availableIcons.length,
          itemBuilder: (context, index) {
            final iconStr = AppIcons.availableIcons[index];
            final isSelected = iconStr == selectedIcon;
            return GestureDetector(
              onTap: () => onChanged(iconStr),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  color: isSelected
                      ? context.colorScheme.primary.withValues(alpha: 0.2)
                      : Colors.transparent,
                  borderRadius: .circular(12),
                  border: .all(
                    color: isSelected
                        ? context.colorScheme.primary
                        : Colors.transparent,
                    width: 1.5,
                  ),
                ),
                alignment: .center,
                child: VariableIcon(
                  iconStr: iconStr,
                  size: 28,
                  color: isSelected
                      ? context.colorScheme.primary
                      : AppColors.textPrimary,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
