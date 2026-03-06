import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:life_log/core/theme/app_colors.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/widgets/gradient_button.dart';
import 'package:life_log/features/onboarding/cubit/onboarding_cubit.dart';
import 'package:life_log/features/onboarding/widgets/app_logo.dart';
import 'package:life_log/features/onboarding/widgets/feature_card.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: AppDimens.pagePadding,
        child: Column(
          children: [
            const Spacer(flex: 2),

            const AppLogo()
                .animate()
                .fadeIn(duration: 600.ms, curve: Curves.easeOut)
                .slideY(
                  begin: 0.3,
                  end: 0,
                  duration: 600.ms,
                  curve: Curves.easeOutCubic,
                ),

            const SizedBox(height: AppDimens.xxxl),

            Text(
                  'app_name'.tr(),
                  style: context.textTheme.displayLarge,
                  textAlign: .center,
                )
                .animate(delay: 200.ms)
                .fadeIn(duration: 500.ms)
                .slideY(
                  begin: 0.2,
                  end: 0,
                  duration: 500.ms,
                  curve: Curves.easeOutCubic,
                ),

            const SizedBox(height: AppDimens.md),

            Text(
                  'app_tagline'.tr(),
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                  textAlign: .center,
                )
                .animate(delay: 350.ms)
                .fadeIn(duration: 500.ms)
                .slideY(
                  begin: 0.15,
                  end: 0,
                  duration: 500.ms,
                  curve: Curves.easeOutCubic,
                ),

            const Spacer(flex: 2),

            FeatureCard(
                  icon: Icons.trending_up_rounded,
                  title: 'onboarding.feature_track'.tr(),
                  iconColor: AppColors.primaryLight,
                )
                .animate(delay: 500.ms)
                .fadeIn(duration: 400.ms)
                .slideX(
                  begin: -0.05,
                  end: 0,
                  duration: 400.ms,
                  curve: Curves.easeOut,
                ),

            const SizedBox(height: AppDimens.md),

            FeatureCard(
                  icon: Icons.insights_rounded,
                  title: 'onboarding.feature_insights'.tr(),
                  iconColor: AppColors.success,
                )
                .animate(delay: 600.ms)
                .fadeIn(duration: 400.ms)
                .slideX(
                  begin: -0.05,
                  end: 0,
                  duration: 400.ms,
                  curve: Curves.easeOut,
                ),

            const SizedBox(height: AppDimens.md),

            FeatureCard(
                  icon: Icons.lock_rounded,
                  title: 'onboarding.feature_privacy'.tr(),
                  iconColor: AppColors.info,
                )
                .animate(delay: 700.ms)
                .fadeIn(duration: 400.ms)
                .slideX(
                  begin: -0.05,
                  end: 0,
                  duration: 400.ms,
                  curve: Curves.easeOut,
                ),

            const Spacer(flex: 3),

            GradientButton(
                  text: 'get_started'.tr(),
                  onPressed: () => context.read<OnboardingCubit>().nextStep(),
                )
                .animate(delay: 900.ms)
                .fadeIn(duration: 400.ms)
                .slideY(
                  begin: 0.3,
                  end: 0,
                  duration: 400.ms,
                  curve: Curves.easeOut,
                ),

            const SizedBox(height: AppDimens.lg),

            const SizedBox(height: AppDimens.lg),
          ],
        ),
      ),
    );
  }
}
