import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:life_log/core/di/injection.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/widgets/variable_icon.dart';
import 'package:life_log/domain/engine/insights_engine.dart';
import 'package:life_log/domain/models/variable.dart';
import 'package:life_log/domain/models/variable_summary.dart';
import 'package:life_log/features/insights/widgets/charts/boolean_donut_chart.dart';
import 'package:life_log/features/insights/widgets/charts/duration_bar_chart.dart';
import 'package:life_log/features/insights/widgets/charts/number_bar_chart.dart';
import 'package:life_log/features/insights/widgets/charts/scale_line_chart.dart';
import 'package:life_log/features/insights/widgets/detail_stats_widgets.dart';
import 'package:life_log/features/insights/widgets/variable_insight_chip.dart';

class VariableDetailSheet extends StatelessWidget {
  final VariableSummary summary;

  const VariableDetailSheet({super.key, required this.summary});

  static void show(BuildContext context, VariableSummary summary) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.colorScheme.surface,
      builder: (_) => VariableDetailSheet(summary: summary),
    );
  }

  @override
  Widget build(BuildContext context) {
    final variable = summary.variable;
    final varColor = Color(variable.color);
    final engine = getIt<InsightsEngine>();
    final insights = engine.computeVariableInsights(
      dataPoints: summary.dataPoints,
      variable: variable,
    );

    return Container(
      constraints: BoxConstraints(maxHeight: context.screenHeight * 0.75),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: .min,
          children: [
            _SheetHeader(variable: variable, color: varColor),
            const Divider(height: 1),

            Padding(
              padding: const .all(AppDimens.xl),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  DetailStatsRow(summary: summary, color: varColor),
                  const SizedBox(height: AppDimens.lg),

                  if (summary.dataPoints.length >= 2)
                    SizedBox(
                      height: 200,
                      child: _buildChart(variable.type, varColor),
                    ),
                  const SizedBox(height: AppDimens.lg),

                  if (insights.isNotEmpty) ...[
                    VariableInsightsRow(insights: insights),
                    const SizedBox(height: AppDimens.lg),
                  ],

                  if (summary.goalProgress != null)
                    DetailGoalSection(
                      progress: summary.goalProgress!,
                      goalValue: variable.goalValue!,
                      variableType: variable.type,
                      color: varColor,
                    ),
                ],
              ),
            ),
            SizedBox(height: context.bottomPadding + AppDimens.md),
          ],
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

class _SheetHeader extends StatelessWidget {
  final Variable variable;
  final Color color;

  const _SheetHeader({required this.variable, required this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .all(AppDimens.xl),
      child: Row(
        children: [
          VariableIcon(iconStr: variable.icon, color: color, size: 24),
          const SizedBox(width: AppDimens.md),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  variable.displayName,
                  style: context.textTheme.titleLarge?.copyWith(
                    fontWeight: .w700,
                  ),
                ),
                Text(
                  variable.type.displayName,
                  style: context.textTheme.bodySmall,
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close_rounded, size: 20),
            onPressed: () => context.pop(),
          ),
        ],
      ),
    );
  }
}
