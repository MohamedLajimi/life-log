import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';

class StepIndicator extends StatelessWidget {
  final int currentStep;
  final int totalSteps;

  const StepIndicator({
    super.key,
    required this.currentStep,
    required this.totalSteps,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .center,
      children: List.generate(totalSteps * 2 - 1, (index) {
        if (index.isEven) {
          final stepIndex = index ~/ 2;
          final isCompleted = stepIndex < currentStep;
          final isCurrent = stepIndex == currentStep;

          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            width: isCurrent ? 32 : 10,
            height: 10,
            decoration: BoxDecoration(
              color: isCompleted || isCurrent
                  ? context.colorScheme.primary
                  : context.colorScheme.onSurfaceVariant,
              borderRadius: .circular(5),
              boxShadow: isCurrent
                  ? [
                      BoxShadow(
                        color: context.colorScheme.primary.withValues(
                          alpha: 0.4,
                        ),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ]
                  : null,
            ),
          );
        } else {
          return const SizedBox(width: AppDimens.sm);
        }
      }),
    );
  }
}
