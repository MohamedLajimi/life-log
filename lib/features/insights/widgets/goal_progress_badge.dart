import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_colors.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';

class GoalProgressBadge extends StatelessWidget {
  final double progress;

  const GoalProgressBadge({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    final pct = (progress * 100).clamp(0, 100).round();
    final color = pct >= 80
        ? AppColors.success
        : pct >= 50
        ? AppColors.warning
        : context.colorScheme.primary;

    return Container(
      padding: const .symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: .circular(AppDimens.radiusSm),
      ),
      child: Row(
        mainAxisSize: .min,
        children: [
          SizedBox(
            width: 14,
            height: 14,
            child: CircularProgressIndicator(
              value: progress.clamp(0.0, 1.0),
              strokeWidth: 2,
              color: color,
              backgroundColor: color.withValues(alpha: 0.2),
            ),
          ),
          const SizedBox(width: 4),
          Text(
            '$pct%',
            style: context.textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: .w600,
            ),
          ),
        ],
      ),
    );
  }
}
