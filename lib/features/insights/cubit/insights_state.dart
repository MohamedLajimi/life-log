import 'package:equatable/equatable.dart';
import 'package:life_log/domain/models/variable.dart';
import 'package:life_log/domain/models/variable_summary.dart';

enum InsightsStatus { initial, loading, loaded, error }

enum InsightsPeriod {
  week(7),
  month(30),
  quarter(90),
  custom(0);

  final int days;
  const InsightsPeriod(this.days);
}

class InsightsState extends Equatable {
  final InsightsStatus status;
  final InsightsPeriod period;
  final List<VariableSummary> summaries;
  final List<DataPoint> completionHistory;
  final double averageCompletion;
  final int totalLogs;
  final String? error;

  final String? selectedVariableId;

  final List<Variable> allVariables;
  final DateTime? customStart;
  final DateTime? customEnd;

  const InsightsState({
    this.status = InsightsStatus.initial,
    this.period = InsightsPeriod.month,
    this.summaries = const [],
    this.completionHistory = const [],
    this.averageCompletion = 0,
    this.totalLogs = 0,
    this.error,
    this.selectedVariableId,
    this.allVariables = const [],
    this.customStart,
    this.customEnd,
  });

  bool get hasData => summaries.isNotEmpty;
  bool get isLoading => status == InsightsStatus.loading;
  bool get isFiltered => selectedVariableId != null;

  int get effectiveDays {
    if (period == InsightsPeriod.custom &&
        customStart != null &&
        customEnd != null) {
      return customEnd!.difference(customStart!).inDays + 1;
    }
    return period.days;
  }

  VariableSummary? get selectedSummary {
    if (selectedVariableId == null) return null;
    final idx = summaries.indexWhere(
      (s) => s.variable.id == selectedVariableId,
    );
    return idx >= 0 ? summaries[idx] : null;
  }

  InsightsState copyWith({
    InsightsStatus? status,
    InsightsPeriod? period,
    List<VariableSummary>? summaries,
    List<DataPoint>? completionHistory,
    double? averageCompletion,
    int? totalLogs,
    String? error,
    bool clearError = false,
    String? selectedVariableId,
    bool clearSelectedVariable = false,
    List<Variable>? allVariables,
    DateTime? customStart,
    DateTime? customEnd,
    bool clearCustomRange = false,
  }) {
    return InsightsState(
      status: status ?? this.status,
      period: period ?? this.period,
      summaries: summaries ?? this.summaries,
      completionHistory: completionHistory ?? this.completionHistory,
      averageCompletion: averageCompletion ?? this.averageCompletion,
      totalLogs: totalLogs ?? this.totalLogs,
      error: clearError ? null : (error ?? this.error),
      selectedVariableId: clearSelectedVariable
          ? null
          : (selectedVariableId ?? this.selectedVariableId),
      allVariables: allVariables ?? this.allVariables,
      customStart: clearCustomRange ? null : (customStart ?? this.customStart),
      customEnd: clearCustomRange ? null : (customEnd ?? this.customEnd),
    );
  }

  @override
  List<Object?> get props => [
    status,
    period,
    summaries,
    completionHistory,
    averageCompletion,
    totalLogs,
    error,
    selectedVariableId,
    allVariables,
    customStart,
    customEnd,
  ];
}
