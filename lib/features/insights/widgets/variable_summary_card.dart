import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/widgets/variable_icon.dart';
import 'package:life_log/domain/models/variable.dart';
import 'package:life_log/domain/models/variable_summary.dart';
import 'package:life_log/features/insights/widgets/charts/boolean_donut_chart.dart';
import 'package:life_log/features/insights/widgets/charts/duration_bar_chart.dart';
import 'package:life_log/features/insights/widgets/charts/number_bar_chart.dart';
import 'package:life_log/features/insights/widgets/charts/scale_line_chart.dart';
import 'package:life_log/features/insights/widgets/goal_progress_badge.dart';
import 'package:life_log/features/insights/widgets/trend_badge.dart';

class VariableSummaryCard extends StatelessWidget {
  final VariableSummary summary;
  final VoidCallback? onTap;
  final bool expanded;

  const VariableSummaryCard({
    super.key,
    required this.summary,
    this.onTap,
    this.expanded = false,
  });

  @override
  Widget build(BuildContext context) {
    final variable = summary.variable;
    final varColor = Color(variable.color);

    return GestureDetector(
      onTap: onTap,
      child: Card(
        child: Padding(
          padding: AppDimens.cardPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _CardHeader(summary: summary, color: varColor),
              const SizedBox(height: AppDimens.md),

              _ValueRow(summary: summary, color: varColor),
              const SizedBox(height: AppDimens.sm),

              if (summary.dataPoints.length >= 2)
                SizedBox(
                  height: expanded ? 180 : 80,
                  child: _buildChart(variable.type, varColor),
                ),
              const SizedBox(height: AppDimens.md),

              _CardFooter(summary: summary),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChart(VariableType type, Color color) {
    return switch (type) {
      VariableType.boolean_ => BooleanDonutChart(
        dataPoints: summary.dataPoints,
        color: color,
      ),
      VariableType.scale5 => ScaleLineChart(
        dataPoints: summary.dataPoints,
        color: color,
        average: summary.average,
        maxY: 5,
      ),
      VariableType.scale10 => ScaleLineChart(
        dataPoints: summary.dataPoints,
        color: color,
        average: summary.average,
        maxY: 10,
      ),
      VariableType.duration => DurationBarChart(
        dataPoints: summary.dataPoints,
        color: color,
        average: summary.average,
      ),
      VariableType.number => NumberBarChart(
        dataPoints: summary.dataPoints,
        color: color,
        average: summary.average,
      ),
      _ => const SizedBox.shrink(),
    };
  }
}

class _CardHeader extends StatelessWidget {
  final VariableSummary summary;
  final Color color;

  const _CardHeader({required this.summary, required this.color});

  @override
  Widget build(BuildContext context) {
    final variable = summary.variable;
    return Row(
      children: [
        VariableIcon(iconStr: variable.icon, color: color, size: 20),
        const SizedBox(width: AppDimens.sm),
        Expanded(
          child: Text(
            variable.displayName,
            style: context.textTheme.titleSmall?.copyWith(fontWeight: .w600),
            maxLines: 1,
            overflow: .ellipsis,
          ),
        ),
        TrendBadge(trend: summary.trend, percentage: summary.trendPercentage),
      ],
    );
  }
}

class _ValueRow extends StatelessWidget {
  final VariableSummary summary;
  final Color color;

  const _ValueRow({required this.summary, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: .baseline,
      textBaseline: .alphabetic,
      children: [
        Text(
          summary.formattedAverage,
          style: context.textTheme.headlineMedium?.copyWith(
            fontWeight: .w700,
            color: color,
          ),
        ),
        if (summary.scaleLabel.isNotEmpty) ...[
          const SizedBox(width: 4),
          Text(summary.scaleLabel, style: context.textTheme.labelSmall),
        ],
      ],
    );
  }
}

class _CardFooter extends StatelessWidget {
  final VariableSummary summary;

  const _CardFooter({required this.summary});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.calendar_today_rounded, size: 14),
        const SizedBox(width: 4),
        Text(
          'insights.logged_days'.tr(
            namedArgs: {
              'count': '${summary.loggedDays}',
              'total': '${summary.totalDays}',
            },
          ),
          style: context.textTheme.labelSmall,
        ),
        const Spacer(),
        if (summary.goalProgress != null)
          GoalProgressBadge(progress: summary.goalProgress!),
      ],
    );
  }
}
