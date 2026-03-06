import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/widgets/variable_icon.dart';

class VariableHeader extends StatelessWidget {
  final String iconStr;
  final Color color;
  final String label;

  const VariableHeader({
    super.key,
    required this.iconStr,
    required this.color,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        VariableIcon(iconStr: iconStr, size: 20, color: color),
        const SizedBox(width: AppDimens.md),
        Expanded(
          child: Text(
            label.toUpperCase(),
            style: context.textTheme.labelMedium?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
              fontWeight: .w600,
            ),
          ),
        ),
      ],
    );
  }
}
