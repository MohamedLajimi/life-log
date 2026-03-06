import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_colors.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/features/insights/cubit/insights_state.dart';

class PeriodSelector extends StatelessWidget {
  final InsightsPeriod selected;
  final ValueChanged<InsightsPeriod> onChanged;
  final VoidCallback onCustomTap;
  final DateTime? customStart;
  final DateTime? customEnd;

  const PeriodSelector({
    super.key,
    required this.selected,
    required this.onChanged,
    required this.onCustomTap,
    this.customStart,
    this.customEnd,
  });

  @override
  Widget build(BuildContext context) {
    final presets = [
      InsightsPeriod.week,
      InsightsPeriod.month,
      InsightsPeriod.quarter,
    ];

    return Card(
      child: Padding(
        padding: const .symmetric(horizontal: AppDimens.sm),
        child: Row(
          children: [
            ...presets.map(
              (period) => Expanded(
                child: _PeriodChip(
                  label: _label(period),
                  isSelected: period == selected,
                  onTap: () => onChanged(period),
                ),
              ),
            ),
            Expanded(
              child: _PeriodChip(
                label: _customLabel(),
                isSelected: selected == InsightsPeriod.custom,
                onTap: onCustomTap,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _customLabel() {
    if (selected == InsightsPeriod.custom &&
        customStart != null &&
        customEnd != null) {
      final fmt = DateFormat('d/M');
      return '${fmt.format(customStart!)}–${fmt.format(customEnd!)}';
    }
    return 'insights.period_custom'.tr();
  }

  String _label(InsightsPeriod period) => switch (period) {
    InsightsPeriod.week => 'insights.period_week'.tr(),
    InsightsPeriod.month => 'insights.period_month'.tr(),
    InsightsPeriod.quarter => 'insights.period_quarter'.tr(),
    InsightsPeriod.custom => 'insights.period_custom'.tr(),
  };
}

class _PeriodChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _PeriodChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const .symmetric(vertical: AppDimens.md),
        decoration: BoxDecoration(
          color: isSelected
              ? context.colorScheme.primary.withValues(alpha: 0.15)
              : Colors.transparent,
          borderRadius: .circular(AppDimens.radiusSm),
          border: .all(
            color: isSelected
                ? context.colorScheme.primary
                : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Text(
          label,
          textAlign: .center,
          style: context.textTheme.labelSmall?.copyWith(
            color: isSelected
                ? context.colorScheme.primary
                : AppColors.textSecondary,
            fontWeight: isSelected ? .w700 : .w500,
            fontSize: 11,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}
