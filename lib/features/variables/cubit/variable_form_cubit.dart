import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:life_log/core/utils/app_icons.dart';
import 'package:life_log/domain/models/variable.dart';
import 'package:life_log/domain/repositories/variable_repository.dart';
import 'package:uuid/uuid.dart';
import 'variable_form_state.dart';

class VariableFormCubit extends Cubit<VariableFormState> {
  final VariableRepository _repository;

  final Variable? variableToEdit;

  late final TextEditingController nameController;
  late final TextEditingController goalController;

  VariableFormCubit({
    required VariableRepository repository,
    this.variableToEdit,
  }) : _repository = repository,
       super(const VariableFormState()) {
    _init();
  }

  bool get isEditing => variableToEdit != null;
  bool get isLocked => isEditing && variableToEdit!.isDefault;

  void _init() {
    final v = variableToEdit;

    nameController = TextEditingController(text: v?.name ?? '');
    goalController = TextEditingController();

    nameController.addListener(_onNameChanged);
    goalController.addListener(_onGoalChanged);

    if (v != null) {
      final formState = VariableFormState(
        original: v,
        type: v.type,
        icon: v.icon,
        color: v.color,
        currentName: v.name,
      );

      if (v.goalValue != null) {
        switch (v.type) {
          case VariableType.boolean_:
            emit(formState.copyWith(boolGoal: v.goalValue == 1.0));
            return;
          case VariableType.duration:
            emit(formState.copyWith(durationGoalMinutes: v.goalValue!.toInt()));
            return;
          default:
            goalController.text = v.goalValue!.toStringAsFixed(
              v.goalValue! == v.goalValue!.roundToDouble() ? 0 : 2,
            );
            emit(formState.copyWith(numericGoal: v.goalValue));
            return;
        }
      }

      emit(formState);
    } else {
      emit(
        VariableFormState(
          icon: AppIcons.availableIcons.first,
          color: const Color(0xFF6C63FF).toARGB32(),
        ),
      );
    }
  }

  void _onNameChanged() {
    emit(state.copyWith(currentName: nameController.text.trim()));
  }

  void _onGoalChanged() {
    final text = goalController.text.trim();
    final value = text.isEmpty ? null : double.tryParse(text);
    emit(state.copyWith(numericGoal: value, clearNumericGoal: value == null));
  }

  void setType(VariableType type) {
    goalController.clear();
    emit(
      state.copyWith(
        type: type,
        clearNumericGoal: true,
        clearBoolGoal: true,
        clearDurationGoal: true,
      ),
    );
  }

  void setIcon(String icon) => emit(state.copyWith(icon: icon));

  void setColor(int color) => emit(state.copyWith(color: color));

  void setBoolGoal(bool value) => emit(state.copyWith(boolGoal: value));

  void setDurationGoal(int minutes) =>
      emit(state.copyWith(durationGoalMinutes: minutes));

  void setNumericGoal(String text) {
    final value = double.tryParse(text.trim());
    emit(state.copyWith(numericGoal: value, clearNumericGoal: value == null));
  }

  double? _parseGoal() {
    return switch (state.type) {
      VariableType.boolean_ =>
        state.boolGoal != null ? (state.boolGoal! ? 1.0 : 0.0) : null,
      VariableType.duration =>
        state.durationGoalMinutes != null && state.durationGoalMinutes! > 0
            ? state.durationGoalMinutes!.toDouble()
            : null,
      VariableType.note => null,
      _ => () {
        final text = goalController.text.trim();
        if (text.isEmpty) return null;
        return double.tryParse(text);
      }(),
    };
  }

  Future<void> submit({required int nextSortOrder}) async {
    emit(state.copyWith(status: VariableFormStatus.saving, clearError: true));

    final v = variableToEdit;

    if (v == null) {
      final newVariable = Variable(
        id: const Uuid().v4(),
        name: nameController.text.trim(),
        type: state.type,
        icon: state.icon,
        color: state.color,
        sortOrder: nextSortOrder,
        isDefault: false,
        isActive: true,
        goalValue: _parseGoal(),
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      final result = await _repository.create(newVariable);
      result.fold(
        (f) => emit(
          state.copyWith(
            status: VariableFormStatus.error,
            errorMessage: f.message,
          ),
        ),
        (_) => emit(state.copyWith(status: VariableFormStatus.success)),
      );
    } else {
      final updated = v.copyWith(
        name: nameController.text.trim(),
        icon: state.icon,
        color: state.color,
        goalValue: _parseGoal(),
        updatedAt: DateTime.now(),
      );

      final result = await _repository.update(updated);
      result.fold(
        (f) => emit(
          state.copyWith(
            status: VariableFormStatus.error,
            errorMessage: f.message,
          ),
        ),
        (_) => emit(state.copyWith(status: VariableFormStatus.success)),
      );
    }
  }

  @override
  Future<void> close() {
    nameController.removeListener(_onNameChanged);
    goalController.removeListener(_onGoalChanged);
    nameController.dispose();
    goalController.dispose();
    return super.close();
  }
}
