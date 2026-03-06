import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_colors.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/widgets/gradient_button.dart';
import 'package:life_log/features/home/cubit/home_state.dart';
import 'progress_ring.dart';

class TodayStatusCard extends StatelessWidget {
  final HomeState state;
  final VoidCallback onLogNow;

  const TodayStatusCard({
    super.key,
    required this.state,
    required this.onLogNow,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: AppDimens.cardPadding,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text(
                  'home.today_status'.tr(),
                  style: context.textTheme.titleSmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
                Container(
                  padding: const .symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _statusColor.withValues(alpha: 0.15),
                    borderRadius: .circular(20),
                  ),
                  child: Text(
                    '${state.loggedCount}/${state.totalCount}',
                    style: context.textTheme.labelMedium?.copyWith(
                      color: _statusColor,
                      fontWeight: .w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimens.xxl),

            ProgressRing(
              progress: state.completionPercent,
              size: 130,
              strokeWidth: 10,
              child: Column(
                mainAxisAlignment: .center,
                children: [
                  Text(
                    '${(state.completionPercent * 100).round()}%',
                    style: context.textTheme.displayMedium?.copyWith(
                      fontWeight: .w800,
                    ),
                  ),
                  Text('complete'.tr(), style: context.textTheme.labelSmall),
                ],
              ),
            ),
            const SizedBox(height: AppDimens.xl),

            Text(
              _statusMessage,
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
              textAlign: .center,
            ),
            const SizedBox(height: AppDimens.lg),

            if (!state.isComplete)
              SizedBox(
                width: .infinity,
                child: GradientButton(
                  onPressed: onLogNow,
                  text: 'home.log_now'.tr(),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Color get _statusColor {
    if (state.isComplete) return AppColors.success;
    if (state.hasStarted) return AppColors.warning;
    return AppColors.textTertiary;
  }

  String get _statusMessage {
    if (state.isComplete) return 'home.all_logged'.tr();
    if (state.hasStarted) return 'home.almost_there'.tr();
    return 'home.not_started'.tr();
  }
}
