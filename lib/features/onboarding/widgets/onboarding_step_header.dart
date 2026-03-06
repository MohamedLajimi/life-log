import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/widgets/step_indicator.dart';

class OnboardingStepHeader extends StatelessWidget {
  final int currentStepIndex;
  final int totalSteps;
  final String titleKey;
  final String subtitleKey;
  final VoidCallback onBack;

  const OnboardingStepHeader({
    super.key,
    required this.currentStepIndex,
    required this.totalSteps,
    required this.titleKey,
    required this.subtitleKey,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppDimens.lg),

        Row(
          children: [
            IconButton(
              onPressed: onBack,
              icon: const Icon(Icons.arrow_back_rounded),
              color: context.colorScheme.onSurface,
              padding: .zero,
              constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
            ),
            const Spacer(),
            StepIndicator(
              currentStep: currentStepIndex,
              totalSteps: totalSteps,
            ),
            const Spacer(),
            const SizedBox(width: 40),
          ],
        ),
        const SizedBox(height: AppDimens.xxxl),

        Text(
          'onboarding.step_of'.tr(
            namedArgs: {
              'current': '${currentStepIndex + 1}',
              'total': '$totalSteps',
            },
          ),
          style: context.textTheme.labelMedium?.copyWith(
            color: context.colorScheme.primary,
            fontWeight: .w700,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: AppDimens.sm),

        Text(titleKey.tr(), style: context.textTheme.displaySmall),

        const SizedBox(height: AppDimens.sm),

        Text(
          subtitleKey.tr(),
          style: context.textTheme.bodyMedium?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
