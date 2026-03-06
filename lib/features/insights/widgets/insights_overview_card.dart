import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:life_log/core/theme/app_colors.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/domain/models/variable_summary.dart';

class InsightsOverviewCard extends StatelessWidget {
  final List<DataPoint> completionHistory;
  final double averageCompletion;
  final int totalLogs;
  final int periodDays;

  const InsightsOverviewCard({
    super.key,
    required this.completionHistory,
    required this.averageCompletion,
    required this.totalLogs,
    required this.periodDays,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: AppDimens.cardPaddingLarge,
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.insights_rounded,
                  color: context.colorScheme.primary,
                  size: 20,
                ),
                const SizedBox(width: AppDimens.sm),
                Text(
                  'insights.overview_title'.tr(),
                  style: context.textTheme.titleSmall?.copyWith(
                    fontWeight: .w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimens.lg),

            // Stats row
            Row(
              children: [
                _StatChip(
                  label: 'insights.avg_completion'.tr(),
                  value: '${(averageCompletion * 100).round()}%',
                  color: context.colorScheme.primary,
                ),
                const SizedBox(width: AppDimens.md),
                _StatChip(
                  label: 'insights.days_logged'.tr(),
                  value: '$totalLogs / $periodDays',
                  color: AppColors.success,
                ),
              ],
            ),
            const SizedBox(height: AppDimens.lg),

            if (completionHistory.isNotEmpty)
              SizedBox(
                height: 140,
                child: _CompletionChart(data: completionHistory),
              ),
          ],
        ),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatChip({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const .symmetric(
          vertical: AppDimens.sm,
          horizontal: AppDimens.md,
        ),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: .circular(AppDimens.radiusSm),
          border: .all(color: color.withValues(alpha: 0.2)),
        ),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              value,
              style: context.textTheme.titleMedium?.copyWith(
                color: color,
                fontWeight: .w700,
              ),
            ),
            const SizedBox(height: 2),
            Text(label, style: context.textTheme.labelSmall),
          ],
        ),
      ),
    );
  }
}

class _CompletionChart extends StatelessWidget {
  final List<DataPoint> data;

  const _CompletionChart({required this.data});

  @override
  Widget build(BuildContext context) {
    final spots = <FlSpot>[];
    for (int i = 0; i < data.length; i++) {
      spots.add(FlSpot(i.toDouble(), data[i].value * 100));
    }

    return LineChart(
      LineChartData(
        minY: 0,
        maxY: 100,
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: 25,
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
              interval: 25,
              getTitlesWidget: (value, _) => Text(
                '${value.round()}%',
                style: context.textTheme.labelSmall?.copyWith(
                  color: AppColors.textTertiary,
                  fontSize: 9,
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
                if (idx < 0 || idx >= data.length) return const SizedBox();
                final d = data[idx].date;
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
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            getTooltipColor: (_) => AppColors.surfaceLight,
            getTooltipItems: (spots) => spots.map((spot) {
              return LineTooltipItem(
                '${spot.y.round()}%',
                TextStyle(
                  color: context.colorScheme.primary,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              );
            }).toList(),
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            curveSmoothness: 0.3,
            color: context.colorScheme.primary,
            barWidth: 2.5,
            isStrokeCapRound: true,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                colors: [
                  context.colorScheme.primary.withValues(alpha: 0.2),
                  context.colorScheme.primary.withValues(alpha: 0.0),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ],
      ),
    );
  }

  double _xInterval() {
    final len = data.length;
    if (len <= 7) return 1;
    if (len <= 30) return 7;
    return 15;
  }
}
