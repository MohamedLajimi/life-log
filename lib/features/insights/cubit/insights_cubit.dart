import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:life_log/domain/engine/insights_engine.dart';
import 'package:life_log/domain/repositories/daily_entry_repository.dart';
import 'package:life_log/domain/repositories/variable_repository.dart';
import 'insights_state.dart';

class InsightsCubit extends Cubit<InsightsState> {
  final DailyEntryRepository _entryRepo;
  final VariableRepository _variableRepo;
  final InsightsEngine _engine;

  InsightsCubit({
    required DailyEntryRepository entryRepository,
    required VariableRepository variableRepository,
    required InsightsEngine engine,
  }) : _entryRepo = entryRepository,
       _variableRepo = variableRepository,
       _engine = engine,
       super(const InsightsState());

  Future<void> load() async {
    emit(state.copyWith(status: InsightsStatus.loading, clearError: true));
    await _compute();
  }

  Future<void> setPeriod(InsightsPeriod period) async {
    if (period == state.period) return;
    emit(
      state.copyWith(
        period: period,
        status: InsightsStatus.loading,
        clearCustomRange: period != InsightsPeriod.custom,
      ),
    );
    if (period != InsightsPeriod.custom) {
      await _compute();
    }
  }

  Future<void> setCustomRange(DateTime start, DateTime end) async {
    emit(
      state.copyWith(
        period: InsightsPeriod.custom,
        customStart: start,
        customEnd: end,
        status: InsightsStatus.loading,
      ),
    );
    await _compute();
  }

  void setVariable(String? variableId) {
    if (variableId == state.selectedVariableId) {
      emit(state.copyWith(clearSelectedVariable: true));
    } else {
      emit(state.copyWith(selectedVariableId: variableId));
    }
  }

  Future<void> refresh() => load();

  Future<void> _compute() async {
    try {
      final today = DateTime.now();
      final todayDate = DateTime(today.year, today.month, today.day);

      final DateTime startDate;
      final int periodDays;

      if (state.period == InsightsPeriod.custom &&
          state.customStart != null &&
          state.customEnd != null) {
        startDate = state.customStart!;
        periodDays = state.customEnd!.difference(state.customStart!).inDays + 1;
      } else {
        periodDays = state.period.days;
        startDate = todayDate.subtract(Duration(days: periodDays - 1));
      }

      final endDate = state.period == InsightsPeriod.custom
          ? state.customEnd!
          : todayDate;

      final varsResult = await _variableRepo.getActive();
      final entriesResult = await _entryRepo.getRange(startDate, endDate);

      final variables = varsResult.fold((_) => <dynamic>[], (v) => v);
      final entries = entriesResult.fold((_) => <dynamic>[], (e) => e);

      if (variables.isEmpty) {
        emit(
          state.copyWith(
            status: InsightsStatus.loaded,
            summaries: [],
            completionHistory: [],
            averageCompletion: 0,
            totalLogs: 0,
            allVariables: [],
          ),
        );
        return;
      }

      final summaries = _engine.computeVariableSummaries(
        entries: List.from(entries),
        variables: List.from(variables),
        periodDays: periodDays,
      );

      final completionHistory = _engine.computeCompletionHistory(
        entries: List.from(entries),
        totalActiveVars: variables.length,
        startDate: startDate,
        periodDays: periodDays,
      );

      final avgCompletion = completionHistory.isEmpty
          ? 0.0
          : completionHistory.map((p) => p.value).reduce((a, b) => a + b) /
                completionHistory.length;

      final totalLogs = completionHistory.where((p) => p.value > 0).length;

      emit(
        state.copyWith(
          status: InsightsStatus.loaded,
          summaries: summaries,
          completionHistory: completionHistory,
          averageCompletion: avgCompletion,
          totalLogs: totalLogs,
          allVariables: List.from(variables),
        ),
      );
    } catch (e) {
      emit(state.copyWith(status: InsightsStatus.error, error: e.toString()));
    }
  }
}
