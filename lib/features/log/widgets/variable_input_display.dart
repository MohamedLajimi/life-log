import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:life_log/domain/models/variable.dart';
import 'package:life_log/features/log/cubit/log_cubit.dart';
import 'package:life_log/features/log/widgets/boolean_input.dart';
import 'package:life_log/features/log/widgets/duration_input.dart';
import 'package:life_log/features/log/widgets/number_input.dart';
import 'package:life_log/features/log/widgets/scale_input.dart';

class VariableInputDisplay extends StatelessWidget {
  final Variable variable;
  final dynamic currentValue;

  const VariableInputDisplay({
    super.key,
    required this.variable,
    this.currentValue,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<LogCubit>();

    final color = Color(variable.color);

    return switch (variable.type) {
      VariableType.scale5 => ScaleInput(
        label: variable.displayName,
        icon: variable.icon,
        color: color,
        maxValue: 5,
        currentValue: currentValue as int?,
        onChanged: (v) => cubit.updateValue(variable.id, v),
      ),
      VariableType.scale10 => ScaleInput(
        label: variable.displayName,
        icon: variable.icon,
        color: color,
        maxValue: 10,
        currentValue: currentValue as int?,
        onChanged: (v) => cubit.updateValue(variable.id, v),
      ),
      VariableType.number => NumberInput(
        label: variable.displayName,
        icon: variable.icon,
        color: color,
        currentValue: currentValue as num?,
        minValue: variable.minValue ?? 0,
        maxValue: variable.maxValue ?? 999,
        onChanged: (v) => cubit.updateValue(variable.id, v),
      ),
      VariableType.boolean_ => BooleanInput(
        label: variable.displayName,
        icon: variable.icon,
        color: color,
        currentValue: currentValue as bool?,
        onChanged: (v) => cubit.updateValue(variable.id, v),
      ),
      VariableType.duration => DurationInput(
        label: variable.displayName,
        icon: variable.icon,
        color: color,
        currentMinutes: currentValue as int?,
        onChanged: (v) => cubit.updateValue(variable.id, v),
      ),
      VariableType.note => const SizedBox.shrink(),
    };
  }
}
