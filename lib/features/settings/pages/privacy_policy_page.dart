import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_colors.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('privacy.title'.tr())),
      body: Padding(
        padding: AppDimens.pagePadding,
        child: Column(
          crossAxisAlignment: .start,
          children: [
            _lastUpdated(context),
            const SizedBox(height: AppDimens.sm),
            Expanded(
              child: ListView.separated(
                itemBuilder: (context, index) =>
                    _section(context, _sections[index].$1, _sections[index].$2),
                separatorBuilder: (context, index) =>
                    const SizedBox(height: AppDimens.sm),
                itemCount: _sections.length,
              ),
            ),
            const SizedBox(height: AppDimens.huge),
          ],
        ),
      ),
    );
  }

  List<(String, String)> get _sections => [
    ('privacy.s1_title', 'privacy.s1_body'),
    ('privacy.s2_title', 'privacy.s2_body'),
    ('privacy.s3_title', 'privacy.s3_body'),
    ('privacy.s4_title', 'privacy.s4_body'),
    ('privacy.s5_title', 'privacy.s5_body'),
    ('privacy.s6_title', 'privacy.s6_body'),
  ];

  Widget _lastUpdated(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimens.md,
          vertical: AppDimens.sm,
        ),
        child: Row(
          children: [
            const Icon(Icons.update_rounded, size: 16, color: AppColors.info),
            const SizedBox(width: AppDimens.sm),
            Text(
              'privacy.last_updated'.tr(),
              style: context.textTheme.bodySmall?.copyWith(
                color: AppColors.info,
                fontWeight: .w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _section(BuildContext context, String titleKey, String bodyKey) {
    return Card(
      child: Padding(
        padding: AppDimens.cardPadding,
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              titleKey.tr(),
              style: context.textTheme.titleSmall?.copyWith(fontWeight: .w700),
            ),
            const SizedBox(height: AppDimens.sm),
            Text(
              bodyKey.tr(),
              style: context.textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary,
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
