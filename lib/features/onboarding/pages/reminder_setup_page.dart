import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:life_log/core/theme/app_colors.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/widgets/gradient_button.dart';
import 'package:life_log/features/onboarding/cubit/onboarding_cubit.dart';
import 'package:life_log/features/onboarding/cubit/onboarding_state.dart';
import 'package:life_log/features/onboarding/widgets/onboarding_step_header.dart';
import 'package:life_log/features/onboarding/widgets/reminder_toggle_card.dart';
import 'package:life_log/features/onboarding/widgets/time_picker_card.dart';

class ReminderSetupPage extends StatelessWidget {
  const ReminderSetupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OnboardingCubit, OnboardingState>(
      builder: (context, state) {
        final cubit = context.read<OnboardingCubit>();

        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) cubit.previousStep();
          },
          child: SafeArea(
            child: Padding(
              padding: AppDimens.pagePadding,
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  OnboardingStepHeader(
                    currentStepIndex: state.step.index,
                    totalSteps: state.totalSteps,
                    titleKey: 'onboarding.set_reminder_title',
                    subtitleKey: 'onboarding.set_reminder_subtitle',
                    onBack: cubit.previousStep,
                  ).animate().fadeIn(duration: 300.ms),

                  const SizedBox(height: AppDimens.huge),

                  ReminderToggleCard(
                        enabled: state.dailyReminderEnabled,
                        onChanged: cubit.toggleReminder,
                      )
                      .animate(delay: 200.ms)
                      .fadeIn(duration: 400.ms)
                      .slideY(
                        begin: 0.1,
                        end: 0,
                        duration: 400.ms,
                        curve: Curves.easeOut,
                      ),

                  const SizedBox(height: AppDimens.lg),

                  TimePickerCard(
                        hour: state.reminderHour,
                        minute: state.reminderMinute,
                        enabled: state.dailyReminderEnabled,
                        onTap: () => _pickTime(context, cubit, state),
                      )
                      .animate(delay: 350.ms)
                      .fadeIn(duration: 400.ms)
                      .slideY(
                        begin: 0.1,
                        end: 0,
                        duration: 400.ms,
                        curve: Curves.easeOut,
                      ),

                  const Spacer(),

                  GradientButton(
                    text: 'done'.tr(),
                    isLoading: state.isLoading,
                    onPressed: () => _completeOnboarding(context, cubit),
                  ).animate(delay: 500.ms).fadeIn(duration: 400.ms),

                  const SizedBox(height: AppDimens.md),

                  Center(
                    child: TextButton(
                      onPressed: () => _skipOnboarding(context, cubit),
                      child: Text(
                        'onboarding.skip'.tr(),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textTertiary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppDimens.lg),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _pickTime(
    BuildContext context,
    OnboardingCubit cubit,
    OnboardingState state,
  ) async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(
        hour: state.reminderHour,
        minute: state.reminderMinute,
      ),
    );

    if (time != null && context.mounted) {
      cubit.setReminderTime(time.hour, time.minute);
    }
  }

  Future<void> _completeOnboarding(
    BuildContext context,
    OnboardingCubit cubit,
  ) async {
    final success = await cubit.completeOnboarding();
    if (success && context.mounted) {
      context.go('/home');
    }
  }

  Future<void> _skipOnboarding(
    BuildContext context,
    OnboardingCubit cubit,
  ) async {
    final success = await cubit.skipAndComplete();
    if (success && context.mounted) {
      context.go('/home');
    }
  }
}
