import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_colors.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/domain/models/streak.dart';

class StreakCard extends StatelessWidget {
  final Streak streak;
  final VoidCallback? onTap;

  const StreakCard({super.key, required this.streak, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        child: Padding(
          padding: AppDimens.cardPadding,
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: streak.isActive
                      ? AppColors.streakBackground
                      : AppColors.surfaceLight,
                  borderRadius: .circular(14),
                ),
                child: Center(
                  child: Text(
                    streak.isActive ? '🔥' : '💤',
                    style: const TextStyle(fontSize: 24),
                  ),
                ),
              ),
              const SizedBox(width: AppDimens.lg),

              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      'home.streak_days'.tr(
                        namedArgs: {'count': '${streak.currentStreak}'},
                      ),
                      style: context.textTheme.titleLarge?.copyWith(
                        color: streak.isActive
                            ? AppColors.streakOrange
                            : AppColors.textSecondary,
                        fontWeight: .w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'streak.current_streak'.tr(),
                      style: context.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),

              if (streak.isAtRisk)
                Container(
                  padding: const .symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.errorMuted,
                    borderRadius: .circular(8),
                    border: .all(
                      color: context.colorScheme.error.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: .min,
                    children: [
                      Icon(
                        Icons.warning_amber_rounded,
                        size: 14,
                        color: context.colorScheme.error,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'home.at_risk'.tr(),
                        style: context.textTheme.labelSmall?.copyWith(
                          color: context.colorScheme.error,
                          fontWeight: .w600,
                        ),
                      ),
                    ],
                  ),
                ),

              if (streak.milestoneReached != null)
                Container(
                  padding: const .symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.successMuted,
                    borderRadius: .circular(8),
                    border: .all(
                      color: AppColors.success.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: .min,
                    children: [
                      const Text('🎉', style: TextStyle(fontSize: 12)),
                      const SizedBox(width: 4),
                      Text(
                        'streak.milestone_reached'.tr(),
                        style: context.textTheme.labelSmall?.copyWith(
                          color: AppColors.success,
                          fontWeight: .w600,
                        ),
                      ),
                    ],
                  ),
                ),

              const SizedBox(width: AppDimens.xs),
              const Icon(Icons.chevron_right_rounded, size: 24),
            ],
          ),
        ),
      ),
    );
  }
}
