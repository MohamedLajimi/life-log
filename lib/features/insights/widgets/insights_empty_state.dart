import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';

class InsightsEmptyState extends StatelessWidget {
  const InsightsEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const .symmetric(
          horizontal: AppDimens.xxxl,
          vertical: AppDimens.huge,
        ),
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: context.colorScheme.primary.withValues(alpha: 0.1),
                shape: .circle,
              ),
              child: Icon(
                Icons.insights_rounded,
                size: 40,
                color: context.colorScheme.primary.withValues(alpha: 0.5),
              ),
            ),
            const SizedBox(height: AppDimens.xl),
            Text(
              'insights.empty_title'.tr(),
              style: context.textTheme.titleMedium?.copyWith(fontWeight: .w700),
              textAlign: .center,
            ),
            const SizedBox(height: AppDimens.sm),
            Text(
              'insights.empty_subtitle'.tr(),
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
                height: 1.5,
              ),
              textAlign: .center,
            ),
          ],
        ),
      ),
    );
  }
}
