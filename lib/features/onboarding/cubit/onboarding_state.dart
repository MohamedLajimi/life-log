import 'package:equatable/equatable.dart';
import 'package:life_log/domain/models/variable.dart';

enum OnboardingStep { welcome, variables, reminder }

class OnboardingState extends Equatable {
  final OnboardingStep step;
  final List<Variable> availableVariables;
  final Set<String> selectedVariableIds;
  final bool isLoading;
  final bool dailyReminderEnabled;
  final int reminderHour;
  final int reminderMinute;
  final String? errorMessage;

  const OnboardingState({
    this.step = OnboardingStep.welcome,
    this.availableVariables = const [],
    this.selectedVariableIds = const {},
    this.isLoading = false,
    this.dailyReminderEnabled = false,
    this.reminderHour = 21,
    this.reminderMinute = 0,
    this.errorMessage,
  });

  bool get canProceedFromVariables => selectedVariableIds.length >= 3;

  int get totalSteps => OnboardingStep.values.length;

  int get currentStepNumber => step.index + 1;

  OnboardingState copyWith({
    OnboardingStep? step,
    List<Variable>? availableVariables,
    Set<String>? selectedVariableIds,
    bool? isLoading,
    bool? dailyReminderEnabled,
    int? reminderHour,
    int? reminderMinute,
    String? errorMessage,
  }) {
    return OnboardingState(
      step: step ?? this.step,
      availableVariables: availableVariables ?? this.availableVariables,
      selectedVariableIds: selectedVariableIds ?? this.selectedVariableIds,
      isLoading: isLoading ?? this.isLoading,
      dailyReminderEnabled: dailyReminderEnabled ?? this.dailyReminderEnabled,
      reminderHour: reminderHour ?? this.reminderHour,
      reminderMinute: reminderMinute ?? this.reminderMinute,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    step,
    availableVariables,
    selectedVariableIds,
    isLoading,
    dailyReminderEnabled,
    reminderHour,
    reminderMinute,
    errorMessage,
  ];
}
