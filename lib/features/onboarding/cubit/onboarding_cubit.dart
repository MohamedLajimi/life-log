import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:life_log/domain/repositories/variable_repository.dart';
import 'package:life_log/domain/repositories/settings_repository.dart';
import 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  final VariableRepository _variableRepo;
  final SettingsRepository _settingsRepo;

  OnboardingCubit({
    required VariableRepository variableRepository,
    required SettingsRepository settingsRepository,
  }) : _variableRepo = variableRepository,
       _settingsRepo = settingsRepository,
       super(const OnboardingState());

  Future<void> loadVariables() async {
    emit(state.copyWith(isLoading: true));

    final result = await _variableRepo.getAll();
    result.fold(
      (failure) =>
          emit(state.copyWith(isLoading: false, errorMessage: failure.message)),
      (variables) {
        final defaultIds = variables
            .where((v) => v.isDefault)
            .map((v) => v.id)
            .toSet();

        emit(
          state.copyWith(
            isLoading: false,
            availableVariables: variables,
            selectedVariableIds: defaultIds,
          ),
        );
      },
    );
  }

  void nextStep() {
    final currentIndex = state.step.index;
    if (currentIndex < OnboardingStep.values.length - 1) {
      emit(state.copyWith(step: OnboardingStep.values[currentIndex + 1]));
    }
  }

  void previousStep() {
    final currentIndex = state.step.index;
    if (currentIndex > 0) {
      emit(state.copyWith(step: OnboardingStep.values[currentIndex - 1]));
    }
  }

  void toggleVariable(String variableId) {
    final updated = Set<String>.from(state.selectedVariableIds);
    if (updated.contains(variableId)) {
      updated.remove(variableId);
    } else {
      updated.add(variableId);
    }
    emit(state.copyWith(selectedVariableIds: updated));
  }

  void toggleReminder(bool enabled) {
    emit(state.copyWith(dailyReminderEnabled: enabled));
  }

  void setReminderTime(int hour, int minute) {
    emit(state.copyWith(reminderHour: hour, reminderMinute: minute));
  }

  Future<bool> skipAndComplete() async {
    emit(state.copyWith(dailyReminderEnabled: false));
    return completeOnboarding();
  }

  Future<bool> completeOnboarding() async {
    emit(state.copyWith(isLoading: true));

    try {
      final idsToDeactivate = state.availableVariables
          .where((v) => !state.selectedVariableIds.contains(v.id) && v.isActive)
          .map((v) => v.id)
          .toList();

      for (final id in idsToDeactivate) {
        await _variableRepo.toggleActive(id);
      }

      final settingsResult = await _settingsRepo.get();
      final settings = settingsResult.fold((_) => null, (s) => s);

      if (settings == null) {
        emit(
          state.copyWith(isLoading: false, errorMessage: 'error_onboarding'),
        );
        return false;
      }

      final updateResult = await _settingsRepo.update(
        settings.copyWith(
          isOnboardingComplete: true,
          dailyReminderEnabled: state.dailyReminderEnabled,
          dailyReminderHour: state.reminderHour,
          dailyReminderMinute: state.reminderMinute,
        ),
      );

      final success = updateResult.fold((_) => false, (_) => true);

      if (!success) {
        emit(
          state.copyWith(isLoading: false, errorMessage: 'error_onboarding'),
        );
        return false;
      }

      emit(state.copyWith(isLoading: false));
      return true;
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: 'error_onboarding'));
      return false;
    }
  }
}
