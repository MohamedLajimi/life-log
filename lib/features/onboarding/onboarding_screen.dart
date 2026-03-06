import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:life_log/core/di/injection.dart';
import 'package:life_log/core/widgets/app_snackbar.dart';
import 'package:life_log/domain/repositories/settings_repository.dart';
import 'package:life_log/domain/repositories/variable_repository.dart';
import 'package:life_log/features/onboarding/cubit/onboarding_cubit.dart';
import 'package:life_log/features/onboarding/cubit/onboarding_state.dart';
import 'package:life_log/features/onboarding/pages/welcome_page.dart';
import 'package:life_log/features/onboarding/pages/variable_selection_page.dart';
import 'package:life_log/features/onboarding/pages/reminder_setup_page.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OnboardingCubit(
        variableRepository: getIt<VariableRepository>(),
        settingsRepository: getIt<SettingsRepository>(),
      )..loadVariables(),
      child: const _OnboardingView(),
    );
  }
}

class _OnboardingView extends StatelessWidget {
  const _OnboardingView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<OnboardingCubit, OnboardingState>(
        listenWhen: (prev, curr) => prev.errorMessage != curr.errorMessage,
        listener: (context, state) {
          if (state.errorMessage != null) {
            AppSnackbar.show(
              context,
              message: state.errorMessage!.tr(),
              type: SnackBarType.error,
            );
          }
        },
        builder: (context, state) {
          return AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeInCubic,
            transitionBuilder: (child, animation) {
              return FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0.05, 0),
                    end: Offset.zero,
                  ).animate(animation),
                  child: child,
                ),
              );
            },
            child: switch (state.step) {
              OnboardingStep.welcome => const WelcomePage(
                key: ValueKey('welcome'),
              ),
              OnboardingStep.variables => const VariableSelectionPage(
                key: ValueKey('variables'),
              ),
              OnboardingStep.reminder => const ReminderSetupPage(
                key: ValueKey('reminder'),
              ),
            },
          );
        },
      ),
    );
  }
}
