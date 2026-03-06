import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_colors.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/domain/models/variable_summary.dart';

class TrendBadge extends StatelessWidget {
  final TrendDirection trend;
  final double percentage;

  const TrendBadge({super.key, required this.trend, required this.percentage});

  @override
  Widget build(BuildContext context) {
    final (IconData icon, Color color) = switch (trend) {
      TrendDirection.up => (Icons.trending_up_rounded, AppColors.success),
      TrendDirection.down => (Icons.trending_down_rounded, AppColors.error),
      TrendDirection.stable => (
        Icons.trending_flat_rounded,
        AppColors.textTertiary,
      ),
    };

    return Container(
      padding: const .symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: .circular(AppDimens.radiusSm),
      ),
      child: Row(
        mainAxisSize: .min,
        children: [
          Icon(icon, size: 14, color: color),
          if (percentage > 0 && !trend.isStable) ...[
            const SizedBox(width: 2),
            Text(
              '${percentage.round()}%',
              style: context.textTheme.labelSmall?.copyWith(
                color: color,
                fontWeight: .w600,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
