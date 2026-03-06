import 'package:equatable/equatable.dart';
import 'package:life_log/domain/models/variable.dart';

enum VariableFormStatus { idle, saving, success, error }

class VariableFormState extends Equatable {
  final Variable? original;
  final VariableFormStatus status;
  final VariableType type;
  final String icon;
  final int color;
  final double? numericGoal;
  final bool? boolGoal;
  final int? durationGoalMinutes;
  final String? errorMessage;
  final String currentName;

  const VariableFormState({
    this.original,
    this.status = VariableFormStatus.idle,
    this.type = VariableType.scale5,
    this.icon = 'm_mood',
    this.color = 0xFF6C63FF,
    this.numericGoal,
    this.boolGoal,
    this.durationGoalMinutes,
    this.errorMessage,
    this.currentName = '',
  });

  bool get supportsGoal => type != VariableType.note;

  bool get isEditing => original != null;

  bool get hasChanges {
    if (original == null) return true;
    final o = original!;
    return o.icon != icon ||
        o.color != color ||
        o.name != currentName ||
        o.goalValue != _computedGoalValue;
  }

  double? get _computedGoalValue {
    return switch (type) {
      VariableType.boolean_ =>
        boolGoal != null ? (boolGoal! ? 1.0 : 0.0) : null,
      VariableType.duration =>
        durationGoalMinutes != null && durationGoalMinutes! > 0
            ? durationGoalMinutes!.toDouble()
            : null,
      VariableType.note => null,
      _ => numericGoal,
    };
  }

  VariableFormState copyWith({
    Variable? original,
    VariableFormStatus? status,
    VariableType? type,
    String? icon,
    int? color,
    double? numericGoal,
    bool clearNumericGoal = false,
    bool? boolGoal,
    bool clearBoolGoal = false,
    int? durationGoalMinutes,
    bool clearDurationGoal = false,
    String? errorMessage,
    bool clearError = false,
    String? currentName,
  }) {
    return VariableFormState(
      original: original ?? this.original,
      status: status ?? this.status,
      type: type ?? this.type,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      numericGoal: clearNumericGoal ? null : (numericGoal ?? this.numericGoal),
      boolGoal: clearBoolGoal ? null : (boolGoal ?? this.boolGoal),
      durationGoalMinutes: clearDurationGoal
          ? null
          : (durationGoalMinutes ?? this.durationGoalMinutes),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      currentName: currentName ?? this.currentName,
    );
  }

  @override
  List<Object?> get props => [
    original,
    status,
    type,
    icon,
    color,
    numericGoal,
    boolGoal,
    durationGoalMinutes,
    errorMessage,
    currentName,
  ];
}
