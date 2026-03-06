import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_colors.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/domain/models/variable_summary.dart';

class DurationBarChart extends StatelessWidget {
  final List<DataPoint> dataPoints;
  final Color color;
  final double average;

  const DurationBarChart({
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
      final val = dataPoints[i].value;
      final isAboveAvg = val >= average;
      barGroups.add(
        BarChartGroupData(
          x: i,
          barRods: [
            BarChartRodData(
              toY: val,
              color: isAboveAvg ? color : color.withValues(alpha: 0.45),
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
              reservedSize: 40,
              getTitlesWidget: (value, _) {
                return Text(
                  _formatMinutes(value.toInt()),
                  style: context.textTheme.labelSmall?.copyWith(
                    color: AppColors.textTertiary,
                    fontSize: 9,
                  ),
                );
              },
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
                _formatMinutes(rod.toY.toInt()),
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

  String _formatMinutes(int minutes) {
    final h = minutes ~/ 60;
    final m = minutes % 60;
    if (h > 0 && m > 0) return '${h}h${m}m';
    if (h > 0) return '${h}h';
    return '${m}m';
  }

  double _barWidth() {
    final len = dataPoints.length;
    if (len <= 7) return 16;
    if (len <= 14) return 10;
    if (len <= 30) return 6;
    return 3;
  }

  double _yInterval(double maxY) {
    if (maxY <= 60) return 15;
    if (maxY <= 180) return 30;
    return 60;
  }

  double _xInterval() {
    final len = dataPoints.length;
    if (len <= 7) return 1;
    if (len <= 30) return 7;
    return 15;
  }
}
