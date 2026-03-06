import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_colors.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/widgets/variable_icon.dart';
import 'package:life_log/domain/models/correlation_result.dart';

class CorrelationCard extends StatelessWidget {
  final CorrelationResult correlation;

  const CorrelationCard({super.key, required this.correlation});

  @override
  Widget build(BuildContext context) {
    final strengthColor = switch (correlation.strength) {
      CorrelationStrength.strong => AppColors.correlationStrong,
      CorrelationStrength.moderate => AppColors.correlationSteady,
      CorrelationStrength.weak => AppColors.textTertiary,
    };

    return Card(
      child: Padding(
        padding: AppDimens.cardPadding,
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Row(
              children: [
                VariableIcon(
                  iconStr: correlation.iconA,
                  color: context.colorScheme.primary,
                  size: 18,
                ),
                const SizedBox(width: AppDimens.sm),
                Flexible(
                  child: Text(
                    correlation.variableNameA,
                    style: context.textTheme.labelMedium?.copyWith(
                      fontWeight: .w600,
                    ),
                    maxLines: 1,
                    overflow: .ellipsis,
                  ),
                ),
                Padding(
                  padding: const .symmetric(horizontal: AppDimens.sm),
                  child: Icon(
                    correlation.isPositive
                        ? Icons.sync_alt_rounded
                        : Icons.compare_arrows_rounded,
                    size: 16,
                    color: strengthColor,
                  ),
                ),
                VariableIcon(
                  iconStr: correlation.iconB,
                  color: context.colorScheme.primary,
                  size: 18,
                ),
                const SizedBox(width: AppDimens.sm),
                Flexible(
                  child: Text(
                    correlation.variableNameB,
                    style: context.textTheme.labelMedium?.copyWith(
                      fontWeight: .w600,
                    ),
                    maxLines: 1,
                    overflow: .ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimens.md),

            Text(
              correlation.insightText,
              style: context.textTheme.bodySmall?.copyWith(height: 1.4),
            ),
            const SizedBox(height: AppDimens.md),

            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: .circular(4),
                    child: LinearProgressIndicator(
                      value: correlation.absCoefficient,
                      minHeight: 6,
                      color: strengthColor,
                      backgroundColor: strengthColor.withValues(alpha: 0.15),
                    ),
                  ),
                ),
                const SizedBox(width: AppDimens.md),
                Container(
                  padding: const .symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: strengthColor.withValues(alpha: 0.12),
                    borderRadius: .circular(AppDimens.radiusSm),
                  ),
                  child: Text(
                    _strengthLabel(correlation.strength),
                    style: context.textTheme.labelSmall?.copyWith(
                      color: strengthColor,
                      fontWeight: .w700,
                      fontSize: 10,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _strengthLabel(CorrelationStrength s) => switch (s) {
    CorrelationStrength.strong => 'insights.strength_strong'.tr(),
    CorrelationStrength.moderate => 'insights.strength_moderate'.tr(),
    CorrelationStrength.weak => 'insights.strength_weak'.tr(),
  };
}
