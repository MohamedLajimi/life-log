import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_colors.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/domain/models/variable_summary.dart';

class ScaleLineChart extends StatelessWidget {
  final List<DataPoint> dataPoints;
  final Color color;
  final double average;
  final double? minY;
  final double? maxY;

  const ScaleLineChart({
    super.key,
    required this.dataPoints,
    required this.color,
    required this.average,
    this.minY,
    this.maxY,
  });

  @override
  Widget build(BuildContext context) {
    if (dataPoints.length < 2) return const SizedBox.shrink();

    final spots = <FlSpot>[];
    for (int i = 0; i < dataPoints.length; i++) {
      spots.add(FlSpot(i.toDouble(), dataPoints[i].value));
    }

    final computedMaxY =
        maxY ??
        dataPoints.map((p) => p.value).reduce((a, b) => a > b ? a : b) * 1.15;
    final computedMinY = minY ?? 0;

    return LineChart(
      LineChartData(
        minY: computedMinY,
        maxY: computedMaxY,
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: _yInterval(computedMaxY),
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
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            getTooltipColor: (_) => AppColors.surfaceLight,
            getTooltipItems: (spots) => spots.map((spot) {
              return LineTooltipItem(
                spot.y.toStringAsFixed(1),
                TextStyle(
                  color: color,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              );
            }).toList(),
          ),
        ),
        extraLinesData: ExtraLinesData(
          horizontalLines: [
            HorizontalLine(
              y: average,
              color: color.withValues(alpha: 0.4),
              strokeWidth: 1.5,
              dashArray: [6, 4],
              label: HorizontalLineLabel(
                show: true,
                alignment: .topRight,
                style: TextStyle(
                  color: color.withValues(alpha: 0.6),
                  fontSize: 10,
                  fontWeight: .w600,
                ),
                labelResolver: (_) => 'avg',
              ),
            ),
          ],
        ),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            curveSmoothness: 0.25,
            color: color,
            barWidth: 2.5,
            isStrokeCapRound: true,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                colors: [
                  color.withValues(alpha: 0.15),
                  color.withValues(alpha: 0.0),
                ],
                begin: .topCenter,
                end: .bottomCenter,
              ),
            ),
          ),
        ],
      ),
    );
  }

  double _yInterval(double maxY) {
    if (maxY <= 5) return 1;
    if (maxY <= 10) return 2;
    return (maxY / 4).ceilToDouble();
  }

  double _xInterval() {
    final len = dataPoints.length;
    if (len <= 7) return 1;
    if (len <= 30) return 7;
    return 15;
  }
}
