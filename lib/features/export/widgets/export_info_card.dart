import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_colors.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';

class ExportInfoCard extends StatelessWidget {
  final DateTime? lastExportDate;
  final bool canExport;
  final int daysUntilNextExport;

  const ExportInfoCard({
    super.key,
    required this.lastExportDate,
    required this.canExport,
    required this.daysUntilNextExport,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: AppDimens.cardPadding,
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Row(
              children: [
                Icon(
                  canExport
                      ? CupertinoIcons.checkmark_circle_fill
                      : CupertinoIcons.clock_fill,
                  size: 18,
                  color: canExport
                      ? AppColors.success
                      : context.colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: AppDimens.sm),
                Text(
                  canExport
                      ? 'export.ready'.tr()
                      : 'export.cooldown_message'.tr(
                          namedArgs: {'days': daysUntilNextExport.toString()},
                        ),
                  style: context.textTheme.bodyMedium?.copyWith(
                    fontWeight: .w600,
                    color: canExport
                        ? AppColors.success
                        : context.colorScheme.onSurface,
                  ),
                ),
              ],
            ),
            if (lastExportDate != null) ...[
              const SizedBox(height: AppDimens.sm),
              Text(
                'export.last_export'.tr(
                  namedArgs: {
                    'date': DateFormat.yMMMd().format(lastExportDate!),
                  },
                ),
                style: context.textTheme.bodySmall,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
