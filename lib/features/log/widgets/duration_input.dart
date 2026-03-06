import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/widgets/duration_picker.dart';
import 'variable_header.dart';

class DurationInput extends StatelessWidget {
  final String label;
  final String icon;
  final Color color;
  final int? currentMinutes;
  final ValueChanged<int> onChanged;

  const DurationInput({
    super.key,
    required this.label,
    required this.icon,
    required this.color,
    this.currentMinutes,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: AppDimens.cardPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            VariableHeader(iconStr: icon, color: color, label: label),
            const SizedBox(height: AppDimens.md),
            DurationPicker(
              currentMinutes: currentMinutes,
              onChanged: onChanged,
              fieldStyleBuilder: (ctx) => ctx.textTheme.displayMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
