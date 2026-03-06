import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/widgets/custom_info_display.dart';
import 'package:life_log/core/widgets/gradient_button.dart';
import 'package:life_log/features/onboarding/cubit/onboarding_cubit.dart';
import 'package:life_log/features/onboarding/cubit/onboarding_state.dart';
import 'package:life_log/features/onboarding/widgets/onboarding_step_header.dart';
import 'package:life_log/features/onboarding/widgets/variable_chip.dart';

class VariableSelectionPage extends StatelessWidget {
  const VariableSelectionPage({super.key});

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
                    titleKey: 'onboarding.choose_variables_title',
                    subtitleKey: 'onboarding.choose_variables_subtitle',
                    onBack: cubit.previousStep,
                  ).animate().fadeIn(duration: 300.ms),

                  const SizedBox(height: AppDimens.xxl),

                  Expanded(
                    child: state.isLoading
                        ? const Center(
                            child: CircularProgressIndicator.adaptive(),
                          )
                        : state.availableVariables.isEmpty
                        ? Center(
                            child: CustomInfoDisplay(
                              icon: CupertinoIcons.exclamationmark_triangle,
                              title: 'errors.title'.tr(),
                              message: 'error_db_read'.tr(),
                              buttonText: 'retry'.tr(),
                              onButtonPressed: () {
                                cubit.loadVariables();
                              },
                            ),
                          )
                        : GridView.builder(
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 12,
                                  mainAxisSpacing: 12,
                                  childAspectRatio: 2.2,
                                ),
                            itemCount: state.availableVariables.length,
                            itemBuilder: (context, index) {
                              final variable = state.availableVariables[index];
                              final isSelected = state.selectedVariableIds
                                  .contains(variable.id);

                              return VariableChip(
                                    variable: variable,
                                    isSelected: isSelected,
                                    onTap: () =>
                                        cubit.toggleVariable(variable.id),
                                  )
                                  .animate(delay: (100 + index * 50).ms)
                                  .fadeIn(duration: 300.ms)
                                  .scale(
                                    begin: const Offset(0.9, 0.9),
                                    end: const Offset(1, 1),
                                    duration: 300.ms,
                                    curve: Curves.easeOutCubic,
                                  );
                            },
                          ),
                  ),

                  Padding(
                    padding: const .symmetric(vertical: AppDimens.md),
                    child: Center(
                      child: Text(
                        'selected_count'.tr(
                          namedArgs: {
                            'count': '${state.selectedVariableIds.length}',
                          },
                        ),
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: state.canProceedFromVariables
                              ? context.colorScheme.primary
                              : context.colorScheme.onSurfaceVariant,
                          fontWeight: .w500,
                        ),
                      ),
                    ),
                  ),

                  GradientButton(
                    text: 'continue_btn'.tr(),
                    onPressed: state.canProceedFromVariables
                        ? cubit.nextStep
                        : null,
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
}
