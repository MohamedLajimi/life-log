import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_colors.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/domain/models/variable_summary.dart';

class CompareOverlayChart extends StatelessWidget {
  final List<DataPoint> dataPointsA;
  final List<DataPoint> dataPointsB;
  final String nameA;
  final String nameB;
  final Color colorA;
  final Color colorB;

  const CompareOverlayChart({
    super.key,
    required this.dataPointsA,
    required this.dataPointsB,
    required this.nameA,
    required this.nameB,
    required this.colorA,
    required this.colorB,
  });

  @override
  Widget build(BuildContext context) {
    if (dataPointsA.length < 2 || dataPointsB.length < 2) {
      return const SizedBox.shrink();
    }

    final spotsA = _toSpots(dataPointsA);
    final spotsB = _toSpots(dataPointsB);
    final maxLen = spotsA.length > spotsB.length
        ? spotsA.length
        : spotsB.length;

    return Column(
      crossAxisAlignment: .start,
      children: [
        Row(
          children: [
            _LegendDot(color: colorA, label: nameA),
            const SizedBox(width: 16),
            _LegendDot(color: colorB, label: nameB),
          ],
        ),
        const SizedBox(height: 12),
        Expanded(
          child: LineChart(
            LineChartData(
              gridData: FlGridData(
                show: true,
                drawVerticalLine: false,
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
                leftTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    interval: _xInterval(maxLen),
                    getTitlesWidget: (value, _) {
                      final idx = value.toInt();
                      final source = dataPointsA.length >= dataPointsB.length
                          ? dataPointsA
                          : dataPointsB;
                      if (idx < 0 || idx >= source.length) {
                        return const SizedBox();
                      }
                      final d = source[idx].date;
                      return Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text(
                          '${d.day}/${d.month}',
                          style: context.textTheme.labelSmall?.copyWith(
                            color: AppColors.textTertiary,
                            fontSize: 9,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              borderData: FlBorderData(show: false),
              lineTouchData: const LineTouchData(enabled: false),
              lineBarsData: [
                _lineBar(spotsA, colorA),
                _lineBar(spotsB, colorB),
              ],
            ),
          ),
        ),
      ],
    );
  }

  List<FlSpot> _toSpots(List<DataPoint> points) {
    return List.generate(
      points.length,
      (i) => FlSpot(i.toDouble(), points[i].value),
    );
  }

  LineChartBarData _lineBar(List<FlSpot> spots, Color color) {
    return LineChartBarData(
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
          colors: [color.withValues(alpha: 0.1), color.withValues(alpha: 0.0)],
          begin: .topCenter,
          end: .bottomCenter,
        ),
      ),
    );
  }

  double _xInterval(int len) {
    if (len <= 7) return 1;
    if (len <= 30) return 7;
    return 15;
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: .min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, borderRadius: .circular(3)),
        ),
        const SizedBox(width: 6),
        Text(label, style: context.textTheme.labelSmall),
      ],
    );
  }
}
