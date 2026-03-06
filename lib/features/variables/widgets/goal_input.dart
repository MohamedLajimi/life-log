import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/widgets/boolean_toggle.dart';
import 'package:life_log/core/widgets/custom_text_field.dart';
import 'package:life_log/core/widgets/duration_picker.dart';
import 'package:life_log/domain/models/variable.dart';

/// Adaptive goal input that renders the appropriate control
/// based on the variable type. Delegates to shared widgets.
class GoalInput extends StatelessWidget {
  final VariableType type;
  final TextEditingController controller;
  final bool? boolGoalValue;
  final int? durationGoalMinutes;
  final ValueChanged<bool> onBoolGoalChanged;
  final ValueChanged<int> onDurationGoalChanged;

  const GoalInput({
    super.key,
    required this.type,
    required this.controller,
    this.boolGoalValue,
    this.durationGoalMinutes,
    required this.onBoolGoalChanged,
    required this.onDurationGoalChanged,
  });

  @override
  Widget build(BuildContext context) {
    return switch (type) {
      VariableType.scale5 => _ScaleGoalField(
        controller: controller,
        min: 1,
        max: 5,
      ),
      VariableType.scale10 => _ScaleGoalField(
        controller: controller,
        min: 1,
        max: 10,
      ),
      VariableType.number => _NumberGoalField(controller: controller),
      VariableType.boolean_ => BooleanToggle(
        value: boolGoalValue,
        onChanged: onBoolGoalChanged,
      ),
      VariableType.duration => DurationPicker(
        currentMinutes: durationGoalMinutes,
        onChanged: onDurationGoalChanged,
        fieldStyleBuilder: (ctx) =>
            ctx.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700),
      ),
      VariableType.note => const SizedBox.shrink(),
    };
  }
}

/// ── Scale Goal (1-5 or 1-10) with range validation ──────────────────────

class _ScaleGoalField extends StatelessWidget {
  final TextEditingController controller;
  final int min;
  final int max;

  const _ScaleGoalField({
    required this.controller,
    required this.min,
    required this.max,
  });

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: controller,
      hintText: 'variables.goal_hint_scale'.tr(
        namedArgs: {'min': '$min', 'max': '$max'},
      ),
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      validator: (value) {
        if (value == null || value.trim().isEmpty) return null;
        final parsed = int.tryParse(value.trim());
        if (parsed == null) {
          return 'variables.goal_must_be_number'.tr();
        }
        if (parsed < min || parsed > max) {
          return 'variables.goal_out_of_range'.tr(
            namedArgs: {'min': '$min', 'max': '$max'},
          );
        }
        return null;
      },
    );
  }
}

/// ── Number Goal — simple numeric field ──────────────────────────────────

class _NumberGoalField extends StatelessWidget {
  final TextEditingController controller;

  const _NumberGoalField({required this.controller});

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: controller,
      hintText: 'variables.goal_hint'.tr(),
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[\d.]'))],
      validator: (value) {
        if (value == null || value.trim().isEmpty) return null;
        final parsed = double.tryParse(value.trim());
        if (parsed == null) {
          return 'variables.goal_must_be_number'.tr();
        }
        if (parsed <= 0) {
          return 'variables.goal_must_be_positive'.tr();
        }
        return null;
      },
    );
  }
}
