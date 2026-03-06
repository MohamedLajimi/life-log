import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/domain/models/variable.dart';
import 'package:life_log/domain/models/variable_summary.dart';

class DetailStatsRow extends StatelessWidget {
  final VariableSummary summary;
  final Color color;

  const DetailStatsRow({super.key, required this.summary, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _StatTile(
          label: 'insights.average'.tr(),
          value: summary.formattedAverage,
          color: color,
        ),
        _StatTile(
          label: 'insights.min'.tr(),
          value: summary.min.toStringAsFixed(1),
        ),
        _StatTile(
          label: 'insights.max'.tr(),
          value: summary.max.toStringAsFixed(1),
        ),
        _StatTile(
          label: 'insights.consistency_label'.tr(),
          value: '${(summary.consistency * 100).round()}%',
        ),
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  final String label;
  final String value;
  final Color? color;

  const _StatTile({required this.label, required this.value, this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: context.textTheme.titleMedium?.copyWith(
              fontWeight: .w700,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(label, style: context.textTheme.labelSmall),
        ],
      ),
    );
  }
}

class DetailGoalSection extends StatelessWidget {
  final double progress;
  final double goalValue;
  final VariableType variableType;
  final Color color;

  const DetailGoalSection({
    super.key,
    required this.progress,
    required this.goalValue,
    required this.variableType,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final pct = (progress * 100).clamp(0, 100).round();

    return Container(
      padding: AppDimens.cardPadding,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.06),
        borderRadius: .circular(AppDimens.radiusMd),
        border: .all(color: color.withValues(alpha: 0.15)),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 44,
            height: 44,
            child: CircularProgressIndicator(
              value: progress.clamp(0.0, 1.0),
              strokeWidth: 4,
              color: color,
              backgroundColor: color.withValues(alpha: 0.15),
            ),
          ),
          const SizedBox(width: AppDimens.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  'insights.goal_progress'.tr(),
                  style: context.textTheme.labelSmall,
                ),
                Text(
                  '$pct%',
                  style: context.textTheme.titleLarge?.copyWith(
                    fontWeight: .w700,
                    color: color,
                  ),
                ),
              ],
            ),
          ),
          Text(
            _formatGoal(),
            style: context.textTheme.labelMedium?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  String _formatGoal() {
    return switch (variableType) {
      VariableType.boolean_ => goalValue == 1.0 ? 'Goal: Yes' : 'Goal: No',
      VariableType.duration => 'Goal: ${_formatMinutes(goalValue.toInt())}',
      _ =>
        'Goal: ${goalValue.toStringAsFixed(goalValue == goalValue.roundToDouble() ? 0 : 1)}',
    };
  }

  String _formatMinutes(int minutes) {
    final h = minutes ~/ 60;
    final m = minutes % 60;
    if (h > 0 && m > 0) return '${h}h${m}m';
    if (h > 0) return '${h}h';
    return '${m}m';
  }
}
