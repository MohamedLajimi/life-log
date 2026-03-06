import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_colors.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/domain/models/daily_entry.dart';

class WeeklySnapshotCard extends StatelessWidget {
  final List<DailyEntry> weekEntries;
  final int totalVariables;

  const WeeklySnapshotCard({
    super.key,
    required this.weekEntries,
    required this.totalVariables,
  });

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final days = List.generate(7, (i) {
      return DateTime(
        today.year,
        today.month,
        today.day,
      ).subtract(Duration(days: 6 - i));
    });

    final entryMap = <String, DailyEntry>{};
    final df = DateFormat('yyyy-MM-dd');
    for (final e in weekEntries) {
      entryMap[df.format(e.date)] = e;
    }

    int totalLogged = 0;
    for (final e in weekEntries) {
      totalLogged += e.loggedCount;
    }
    final weeklyAvg = totalVariables > 0 && weekEntries.isNotEmpty
        ? (totalLogged / (7 * totalVariables) * 100).round()
        : 0;

    return Card(
      child: Padding(
        padding: AppDimens.cardPaddingLarge,
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text(
                  'home.weekly_snapshot'.tr(),
                  style: context.textTheme.titleSmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                    fontWeight: .w600,
                  ),
                ),
                Container(
                  padding: const .symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: context.colorScheme.primary.withValues(alpha: 0.12),
                    borderRadius: .circular(12),
                  ),
                  child: Text(
                    '$weeklyAvg% avg',
                    style: context.textTheme.labelSmall?.copyWith(
                      color: context.colorScheme.primary,
                      fontWeight: .w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimens.xl),

            SizedBox(
              height: 130,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: days.map((day) {
                  final key = df.format(day);
                  final entry = entryMap[key];
                  final logged = entry?.loggedCount ?? 0;
                  final percent = totalVariables > 0
                      ? logged / totalVariables
                      : 0.0;
                  final pctRound = (percent * 100).round();
                  final isToday =
                      day.day == today.day &&
                      day.month == today.month &&
                      day.year == today.year;

                  return Expanded(
                    child: Padding(
                      padding: const .symmetric(horizontal: 3),
                      child: Column(
                        mainAxisAlignment: .end,
                        children: [
                          Text(
                            percent > 0 ? '$pctRound%' : '–',
                            style: context.textTheme.labelSmall?.copyWith(
                              color: percent > 0
                                  ? (isToday
                                        ? context.colorScheme.primary
                                        : AppColors.textSecondary)
                                  : AppColors.textTertiary,
                              fontWeight: .w600,
                              fontSize: 9,
                            ),
                          ),
                          const SizedBox(height: 4),

                          Expanded(
                            child: Align(
                              alignment: Alignment.bottomCenter,
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 500),
                                curve: Curves.easeOutCubic,
                                width: double.infinity,
                                height: percent > 0
                                    ? (percent * 70).clamp(6.0, 70.0)
                                    : 6,
                                decoration: BoxDecoration(
                                  color: _barColor(percent, isToday),
                                  borderRadius: BorderRadius.circular(4),
                                  boxShadow: isToday && percent > 0
                                      ? [
                                          BoxShadow(
                                            color: context.colorScheme.primary
                                                .withValues(alpha: 0.3),
                                            blurRadius: 8,
                                            offset: const Offset(0, 2),
                                          ),
                                        ]
                                      : null,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),

                          Text(
                            DateFormat('E').format(day).substring(0, 2),
                            style: context.textTheme.labelSmall?.copyWith(
                              color: isToday
                                  ? context.colorScheme.primary
                                  : AppColors.textTertiary,
                              fontWeight: isToday ? .w700 : .w500,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: AppDimens.md),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _LegendDot(
                  color: AppColors.chartPurple,
                  label: 'home.today_label'.tr(),
                ),
                const SizedBox(width: 16),
                _LegendDot(
                  color: AppColors.chartPurpleLight.withValues(alpha: 0.5),
                  label: 'home.past_days'.tr(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _barColor(double percent, bool isToday) {
    if (percent <= 0) return AppColors.chartBarInactive;
    if (isToday) return AppColors.chartPurple;
    if (percent >= 1.0) return AppColors.success.withValues(alpha: 0.7);
    return AppColors.chartPurpleLight.withValues(alpha: 0.5);
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: .min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, borderRadius: .circular(2)),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: context.textTheme.labelSmall?.copyWith(fontSize: 10),
        ),
      ],
    );
  }
}
