import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_colors.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/domain/models/variable_summary.dart';

class NumberBarChart extends StatelessWidget {
  final List<DataPoint> dataPoints;
  final Color color;
  final double average;

  const NumberBarChart({
    super.key,
    required this.dataPoints,
    required this.color,
    required this.average,
  });

  @override
  Widget build(BuildContext context) {
    if (dataPoints.isEmpty) return const SizedBox.shrink();

    final barGroups = <BarChartGroupData>[];
    for (int i = 0; i < dataPoints.length; i++) {
      barGroups.add(
        BarChartGroupData(
          x: i,
          barRods: [
            BarChartRodData(
              toY: dataPoints[i].value,
              color: color,
              width: _barWidth(),
              borderRadius: const BorderRadius.vertical(top: .circular(3)),
            ),
          ],
        ),
      );
    }

    final maxVal = dataPoints
        .map((p) => p.value)
        .reduce((a, b) => a > b ? a : b);

    return BarChart(
      BarChartData(
        maxY: maxVal * 1.15,
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: _yInterval(maxVal),
          getDrawingHorizontalLine: (_) =>
              FlLine(color: AppColors.border, strokeWidth: 0.5),
        ),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 32,
              getTitlesWidget: (value, _) => Text(
                value.toInt().toString(),
                style: context.textTheme.labelSmall?.copyWith(
                  color: AppColors.textTertiary,
                  fontSize: 10,
                ),
              ),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: _xInterval(),
              getTitlesWidget: (value, _) {
                final idx = value.toInt();
                if (idx < 0 || idx >= dataPoints.length) {
                  return const SizedBox();
                }
                final d = dataPoints[idx].date;
                return Padding(
                  padding: const .only(top: 6),
                  child: Text(
                    '${d.day}/${d.month}',
                    style: context.textTheme.labelSmall,
                  ),
                );
              },
            ),
          ),
        ),
        borderData: FlBorderData(show: false),
        barTouchData: BarTouchData(
          touchTooltipData: BarTouchTooltipData(
            getTooltipColor: (_) => AppColors.surfaceLight,
            getTooltipItem: (group, groupIdx, rod, rodIdx) {
              return BarTooltipItem(
                rod.toY.toStringAsFixed(1),
                TextStyle(color: color, fontWeight: .w600, fontSize: 12),
              );
            },
          ),
        ),
        extraLinesData: ExtraLinesData(
          horizontalLines: [
            HorizontalLine(
              y: average,
              color: color.withValues(alpha: 0.4),
              strokeWidth: 1.5,
              dashArray: [6, 4],
            ),
          ],
        ),
        barGroups: barGroups,
      ),
    );
  }

  double _barWidth() {
    final len = dataPoints.length;
    if (len <= 7) return 16;
    if (len <= 14) return 10;
    if (len <= 30) return 6;
    return 3;
  }

  double _yInterval(double maxY) {
    if (maxY <= 10) return 2;
    if (maxY <= 50) return 10;
    return (maxY / 5).ceilToDouble();
  }

  double _xInterval() {
    final len = dataPoints.length;
    if (len <= 7) return 1;
    if (len <= 30) return 7;
    return 15;
  }
}
