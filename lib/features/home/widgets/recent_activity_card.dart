import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_colors.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/domain/models/daily_entry.dart';

class RecentActivityCard extends StatelessWidget {
  final List<DailyEntry> recentEntries;
  final int totalVariables;
  final void Function(DailyEntry entry) onEntryTap;

  const RecentActivityCard({
    super.key,
    required this.recentEntries,
    required this.totalVariables,
    required this.onEntryTap,
  });

  @override
  Widget build(BuildContext context) {
    if (recentEntries.isEmpty) return const SizedBox.shrink();

    return Card(
      child: Padding(
        padding: AppDimens.cardPadding,
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              'home.recent_activity'.tr(),
              style: context.textTheme.titleSmall?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
                fontWeight: .w600,
              ),
            ),
            const SizedBox(height: AppDimens.md),
            ...recentEntries.map(
              (entry) => _EntryRow(
                entry: entry,
                totalVariables: totalVariables,
                onTap: () => onEntryTap(entry),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EntryRow extends StatelessWidget {
  final DailyEntry entry;
  final int totalVariables;
  final VoidCallback onTap;

  const _EntryRow({
    required this.entry,
    required this.totalVariables,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final pct = totalVariables > 0
        ? ((entry.loggedCount / totalVariables) * 100).round()
        : 0;
    final isComplete = pct >= 100;
    final dateStr = DateFormat('EEE, MMM d').format(entry.date);

    return InkWell(
      onTap: onTap,
      borderRadius: .circular(AppDimens.radiusSm),
      child: Padding(
        padding: const .symmetric(vertical: 8),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: isComplete
                    ? AppColors.success.withValues(alpha: 0.12)
                    : AppColors.surfaceLight,
                borderRadius: .circular(10),
              ),
              child: Center(
                child: Text(
                  '${entry.date.day}',
                  style: context.textTheme.labelLarge?.copyWith(
                    fontWeight: .w700,
                    color: isComplete
                        ? AppColors.success
                        : AppColors.textSecondary,
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppDimens.md),

            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    dateStr,
                    style: context.textTheme.bodyMedium?.copyWith(
                      fontWeight: .w500,
                    ),
                  ),
                  Text(
                    '${entry.loggedCount}/$totalVariables '
                    '${'home.logged'.tr()}',
                    style: context.textTheme.bodySmall,
                  ),
                ],
              ),
            ),

            Container(
              padding: const .symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: _badgeColor(pct).withValues(alpha: 0.12),
                borderRadius: .circular(12),
              ),
              child: Text(
                '$pct%',
                style: context.textTheme.labelSmall?.copyWith(
                  color: _badgeColor(pct),
                  fontWeight: .w700,
                ),
              ),
            ),
            const SizedBox(width: 4),
            const Icon(
              Icons.chevron_right_rounded,
              size: 16,
              color: AppColors.textTertiary,
            ),
          ],
        ),
      ),
    );
  }

  Color _badgeColor(int pct) {
    if (pct >= 100) return AppColors.success;
    if (pct >= 50) return AppColors.warning;
    return AppColors.textTertiary;
  }
}
