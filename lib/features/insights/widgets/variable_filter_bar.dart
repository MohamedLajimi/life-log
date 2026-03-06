import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/widgets/variable_icon.dart';
import 'package:life_log/domain/models/variable.dart';

class VariableFilterBar extends StatelessWidget {
  final List<Variable> variables;
  final String? selectedId;
  final ValueChanged<String?> onSelected;

  const VariableFilterBar({
    super.key,
    required this.variables,
    required this.selectedId,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: .horizontal,
        itemCount: variables.length + 1,
        separatorBuilder: (_, _) => const SizedBox(width: AppDimens.xs),
        itemBuilder: (context, index) {
          if (index == 0) {
            return _Chip(
              label: 'All',
              isSelected: selectedId == null,
              onTap: () => onSelected(null),
            );
          }
          final variable = variables[index - 1];
          final isSelected = selectedId == variable.id;
          final varColor = Color(variable.color);

          return _VariableChip(
            variable: variable,
            color: varColor,
            isSelected: isSelected,
            onTap: () => onSelected(variable.id),
          );
        },
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _Chip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const .symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? context.colorScheme.primary.withValues(alpha: 0.15)
              : context.colorScheme.surface,
          borderRadius: .circular(AppDimens.radiusFull),
          border: .all(
            color: isSelected
                ? context.colorScheme.primary
                : context.colorScheme.outline,
          ),
        ),
        child: Text(
          label,
          style: context.textTheme.labelMedium?.copyWith(
            color: isSelected
                ? context.colorScheme.primary
                : context.colorScheme.onSurfaceVariant,
            fontWeight: isSelected ? .w600 : .w400,
          ),
        ),
      ),
    );
  }
}

class _VariableChip extends StatelessWidget {
  final Variable variable;
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  const _VariableChip({
    required this.variable,
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const .symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? color.withValues(alpha: 0.15)
              : context.colorScheme.surface,
          borderRadius: .circular(AppDimens.radiusFull),
          border: .all(color: isSelected ? color : context.colorScheme.outline),
        ),
        child: Row(
          mainAxisSize: .min,
          children: [
            VariableIcon(iconStr: variable.icon, color: color, size: 14),
            const SizedBox(width: 6),
            Text(
              variable.displayName,
              style: context.textTheme.labelMedium?.copyWith(
                color: isSelected
                    ? color
                    : context.colorScheme.onSurfaceVariant,
                fontWeight: isSelected ? .w600 : .w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
