import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'variable_header.dart';

class ScaleInput extends StatelessWidget {
  final String label;
  final String icon;
  final Color color;
  final int maxValue;
  final int? currentValue;
  final ValueChanged<int> onChanged;

  const ScaleInput({
    super.key,
    required this.label,
    required this.icon,
    required this.color,
    required this.maxValue,
    this.currentValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: AppDimens.cardPadding,
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Row(
              children: [
                Expanded(
                  child: VariableHeader(
                    iconStr: icon,
                    color: color,
                    label: label,
                  ),
                ),
                if (currentValue != null)
                  Container(
                    padding: const .symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.15),
                      borderRadius: .circular(8),
                    ),
                    child: Text(
                      'log.scale_label'.tr(
                        namedArgs: {
                          'value': '$currentValue',
                          'max': '$maxValue',
                        },
                      ),
                      style: context.textTheme.labelSmall?.copyWith(
                        color: color,
                        fontWeight: .w700,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: AppDimens.lg),

            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                showValueIndicator: .never,
                trackHeight: 8,
                activeTrackColor: color,
                thumbColor: color,
                overlayColor: color.withValues(alpha: 0.15),
                activeTickMarkColor: context.colorScheme.onPrimary.withValues(
                  alpha: 0.5,
                ),
                inactiveTickMarkColor: color.withValues(alpha: 0.5),
              ),
              child: Slider(
                value: (currentValue ?? 1).toDouble(),
                min: 1,
                max: maxValue.toDouble(),
                divisions: maxValue - 1,
                label: '${currentValue ?? 1}',
                onChanged: (val) => onChanged(val.toInt()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
