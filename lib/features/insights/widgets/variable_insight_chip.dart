import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/domain/models/variable_insight.dart';

class VariableInsightChip extends StatelessWidget {
  final VariableInsight insight;

  const VariableInsightChip({super.key, required this.insight});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const .symmetric(horizontal: 10, vertical: 6),
        child: Row(
          mainAxisSize: .min,
          children: [
            if (insight.emoji != null) ...[
              Text(insight.emoji!, style: const TextStyle(fontSize: 14)),
              const SizedBox(width: 6),
            ],
            Text(insight.label, style: context.textTheme.labelSmall),
            const SizedBox(width: 4),
            Text(
              insight.value,
              style: context.textTheme.labelSmall?.copyWith(fontWeight: .w700),
            ),
          ],
        ),
      ),
    );
  }
}

class VariableInsightsRow extends StatelessWidget {
  final List<VariableInsight> insights;

  const VariableInsightsRow({super.key, required this.insights});

  @override
  Widget build(BuildContext context) {
    if (insights.isEmpty) return const SizedBox.shrink();

    return Wrap(
      spacing: AppDimens.xs,
      runSpacing: AppDimens.xs,
      children: insights.map((i) => VariableInsightChip(insight: i)).toList(),
    );
  }
}
