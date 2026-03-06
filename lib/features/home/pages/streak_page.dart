import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:life_log/core/theme/app_colors.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/domain/models/streak.dart';

class StreakPage extends StatelessWidget {
  final Streak streak;

  const StreakPage({super.key, required this.streak});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('streak.title'.tr())),
      body: SingleChildScrollView(
        padding: AppDimens.pageWithTop,
        child: Column(
          children: [
            _StatsGrid(
              streak: streak,
            ).animate().fadeIn(duration: 400.ms, delay: 150.ms),
            const SizedBox(height: AppDimens.xxl),

            _MilestonesSection(
              streak: streak,
            ).animate().fadeIn(duration: 400.ms, delay: 300.ms),
          ],
        ),
      ),
    );
  }
}

class _StatsGrid extends StatelessWidget {
  final Streak streak;

  const _StatsGrid({required this.streak});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            icon: Icons.local_fire_department_rounded,
            label: 'streak.current'.tr(),
            value: '${streak.currentStreak}',
            color: AppColors.streakOrange,
          ),
        ),
        const SizedBox(width: AppDimens.md),
        Expanded(
          child: _StatCard(
            icon: Icons.emoji_events_rounded,
            label: 'streak.longest'.tr(),
            value: '${streak.longestStreak}',
            color: AppColors.success,
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: AppDimens.cardPadding,
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: AppDimens.sm),
            Text(
              value,
              style: context.textTheme.headlineMedium?.copyWith(
                fontWeight: .w800,
                color: color,
              ),
            ),
            const SizedBox(height: 2),
            Text(label, style: context.textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}

class _MilestonesSection extends StatelessWidget {
  final Streak streak;

  const _MilestonesSection({required this.streak});

  @override
  Widget build(BuildContext context) {
    const milestones = [7, 14, 30, 60, 90, 180, 365];
    final emojis = ['⭐', '🌟', '🏅', '💎', '🏆', '👑', '🎯'];

    return Card(
      child: Padding(
        padding: AppDimens.cardPadding,
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              'streak.milestones'.tr(),
              style: context.textTheme.titleSmall?.copyWith(fontWeight: .w700),
            ),
            const SizedBox(height: AppDimens.md),
            ...List.generate(milestones.length, (i) {
              final m = milestones[i];
              final reached = streak.longestStreak >= m;

              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    Text(
                      emojis[i],
                      style: TextStyle(
                        fontSize: 20,
                        color: reached ? null : AppColors.textTertiary,
                      ),
                    ),
                    const SizedBox(width: AppDimens.md),
                    Expanded(
                      child: Text(
                        '$m ${'streak.days_label'.tr()}',
                        style: context.textTheme.bodyMedium?.copyWith(
                          fontWeight: reached ? .w600 : .w400,
                          color: reached ? null : AppColors.textTertiary,
                        ),
                      ),
                    ),
                    if (reached)
                      Icon(
                        Icons.check_circle_rounded,
                        size: 18,
                        color: AppColors.success,
                      )
                    else
                      Icon(
                        Icons.radio_button_unchecked_rounded,
                        size: 18,
                        color: AppColors.textTertiary,
                      ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
