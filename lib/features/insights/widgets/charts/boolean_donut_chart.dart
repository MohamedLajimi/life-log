import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_colors.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/domain/models/variable_summary.dart';

class BooleanDonutChart extends StatelessWidget {
  final List<DataPoint> dataPoints;
  final Color color;

  const BooleanDonutChart({
    super.key,
    required this.dataPoints,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    if (dataPoints.isEmpty) return const SizedBox.shrink();

    final yesCount = dataPoints.where((p) => p.value >= 0.5).length;
    final noCount = dataPoints.length - yesCount;
    final yesPct = (yesCount / dataPoints.length * 100).round();
    final noPct = 100 - yesPct;

    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 120,
            child: PieChart(
              PieChartData(
                sectionsSpace: 3,
                centerSpaceRadius: 30,
                startDegreeOffset: -90,
                sections: [
                  PieChartSectionData(
                    value: yesCount.toDouble(),
                    color: color,
                    radius: 22,
                    showTitle: false,
                  ),
                  PieChartSectionData(
                    value: noCount.toDouble(),
                    color: AppColors.chartMuted,
                    radius: 18,
                    showTitle: false,
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: AppDimens.lg),
        Column(
          crossAxisAlignment: .start,
          mainAxisSize: .min,
          children: [
            _LegendItem(
              color: color,
              label: 'Yes',
              value: '$yesPct%',
              context: context,
            ),
            const SizedBox(height: AppDimens.sm),
            _LegendItem(
              color: AppColors.chartMuted,
              label: 'No',
              value: '$noPct%',
              context: context,
            ),
          ],
        ),
        const SizedBox(width: AppDimens.lg),
      ],
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;
  final String value;
  final BuildContext context;

  const _LegendItem({
    required this.color,
    required this.label,
    required this.value,
    required this.context,
  });

  @override
  Widget build(BuildContext _) {
    return Row(
      mainAxisSize: .min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, borderRadius: .circular(3)),
        ),
        const SizedBox(width: 6),
        Text('$label  ', style: context.textTheme.labelSmall),
        Text(
          value,
          style: context.textTheme.labelMedium?.copyWith(fontWeight: .w700),
        ),
      ],
    );
  }
}
