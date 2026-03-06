import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/widgets/boolean_toggle.dart';
import 'variable_header.dart';

class BooleanInput extends StatelessWidget {
  final String label;
  final String icon;
  final Color color;
  final bool? currentValue;
  final ValueChanged<bool> onChanged;

  const BooleanInput({
    super.key,
    required this.label,
    required this.icon,
    required this.color,
    this.currentValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: AppDimens.cardPadding,
        child: Row(
          children: [
            Expanded(
              child: VariableHeader(iconStr: icon, color: color, label: label),
            ),
            const SizedBox(width: AppDimens.md),
            BooleanToggle(
              value: currentValue,
              selectedYesColor: color,
              onChanged: onChanged,
            ),
          ],
        ),
      ),
    );
  }
}
