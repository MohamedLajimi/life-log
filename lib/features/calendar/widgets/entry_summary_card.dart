import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/widgets/custom_icon_button.dart';
import 'package:life_log/features/calendar/cubit/calendar_state.dart';

class EntrySummaryCard extends StatelessWidget {
  final CalendarState state;

  const EntrySummaryCard({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    if (state.selectedEntry == null || state.activeVariablesCount == null) {
      return const SizedBox.shrink();
    }

    final entry = state.selectedEntry!;
    return GestureDetector(
      onTap: () => context.push(
        '/calendar/entry/${state.selectedDate.toIso8601String()}',
        extra: entry,
      ),
      child: Card(
        child: Padding(
          padding: const .all(AppDimens.xs),
          child: Column(
            crossAxisAlignment: .stretch,
            children: [
              Padding(
                padding: const .all(AppDimens.lg),
                child: Row(
                  children: [
                    Container(
                      padding: const .all(AppDimens.sm),
                      decoration: BoxDecoration(
                        color: context.colorScheme.primary.withValues(
                          alpha: 0.15,
                        ),
                        shape: .circle,
                      ),
                      child: Icon(
                        CupertinoIcons.checkmark_seal_fill,
                        size: 24,
                        color: context.colorScheme.primary,
                      ),
                    ),
                    const SizedBox(width: AppDimens.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            'calendar.daily_entry'.tr(),
                            style: context.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: context.colorScheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${entry.loggedCount} / ${state.activeVariablesCount} Variables',
                            style: context.textTheme.labelMedium?.copyWith(
                              color: context.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: AppDimens.xs),
                    CustomIconButton(
                      icon: CupertinoIcons.pen,
                      size: 20,
                      onPressed: () => context.push(
                        '/log/${state.selectedDate.toIso8601String().split('T').first}',
                      ),
                    ),
                  ],
                ),
              ),
              if (entry.notes != null && entry.notes!.isNotEmpty) ...[
                Divider(
                  height: 1,
                  thickness: 1,
                  color: context.colorScheme.outlineVariant.withValues(
                    alpha: 0.2,
                  ),
                ),
                Padding(
                  padding: const .all(AppDimens.lg),
                  child: Text(
                    entry.notes!,
                    maxLines: 3,
                    overflow: .ellipsis,
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
