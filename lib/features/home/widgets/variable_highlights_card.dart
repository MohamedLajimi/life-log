import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_colors.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/widgets/variable_icon.dart';
import 'package:life_log/domain/models/variable.dart';

class VariableHighlightsCard extends StatelessWidget {
  final Variable? bestVariable;
  final Variable? needsAttentionVariable;

  const VariableHighlightsCard({
    super.key,
    this.bestVariable,
    this.needsAttentionVariable,
  });

  @override
  Widget build(BuildContext context) {
    if (bestVariable == null && needsAttentionVariable == null) {
      return const SizedBox.shrink();
    }

    return Card(
      child: Padding(
        padding: AppDimens.cardPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'home.highlights'.tr(),
              style: context.textTheme.titleSmall?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
                fontWeight: .w600,
              ),
            ),
            const SizedBox(height: AppDimens.md),

            if (bestVariable != null)
              _HighlightRow(
                emoji: '🔥',
                label: 'home.best_performing'.tr(),
                variable: bestVariable!,
                accentColor: AppColors.success,
              ),
            if (bestVariable != null && needsAttentionVariable != null)
              const SizedBox(height: AppDimens.sm),
            if (needsAttentionVariable != null)
              _HighlightRow(
                emoji: '⚠️',
                label: 'home.needs_attention'.tr(),
                variable: needsAttentionVariable!,
                accentColor: AppColors.warning,
              ),
          ],
        ),
      ),
    );
  }
}

class _HighlightRow extends StatelessWidget {
  final String emoji;
  final String label;
  final Variable variable;
  final Color accentColor;

  const _HighlightRow({
    required this.emoji,
    required this.label,
    required this.variable,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final varColor = Color(variable.color);

    return Container(
      padding: const .symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: accentColor.withValues(alpha: 0.06),
        borderRadius: .circular(AppDimens.radiusSm),
        border: .all(color: accentColor.withValues(alpha: 0.15)),
      ),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: AppDimens.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: context.textTheme.bodySmall),
                const SizedBox(height: 2),
                Row(
                  children: [
                    VariableIcon(
                      iconStr: variable.icon,
                      color: varColor,
                      size: 14,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      variable.displayName,
                      style: context.textTheme.bodyMedium?.copyWith(
                        fontWeight: .w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
