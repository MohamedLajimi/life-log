import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:life_log/domain/models/daily_entry.dart';
import 'package:life_log/domain/models/streak.dart';
import 'package:life_log/domain/repositories/daily_entry_repository.dart';
import 'package:life_log/domain/repositories/variable_repository.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final DailyEntryRepository _entryRepo;
  final VariableRepository _variableRepo;
  StreamSubscription<DailyEntry?>? _todaySub;
  StreamSubscription<dynamic>? _variablesSub;

  HomeCubit({
    required DailyEntryRepository entryRepository,
    required VariableRepository variableRepository,
  }) : _entryRepo = entryRepository,
       _variableRepo = variableRepository,
       super(const HomeState());

  Future<void> load() async {
    emit(state.copyWith(status: HomeStatus.loading));

    final varsResult = await _variableRepo.getActive();
    final variables = varsResult.fold((_) => state.activeVariables, (v) => v);

    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);
    final entryResult = await _entryRepo.getByDate(todayDate);
    final todayEntry = entryResult.fold((_) => state.todayEntry, (e) => e);

    final weekStart = todayDate.subtract(const Duration(days: 6));
    final weekResult = await _entryRepo.getRange(weekStart, todayDate);
    final weekEntries = weekResult.fold((_) => state.weekEntries, (e) => e);

    final streak = await _calculateStreak();

    emit(
      state.copyWith(
        status: HomeStatus.loaded,
        activeVariables: variables,
        todayEntry: todayEntry,
        weekEntries: weekEntries,
        streak: streak,
      ),
    );

    _todaySub?.cancel();
    _todaySub = _entryRepo.watchByDate(todayDate).listen((entry) {
      emit(state.copyWith(todayEntry: entry));
    });

    _variablesSub?.cancel();
    _variablesSub = _variableRepo.watchActive().listen((vars) {
      emit(state.copyWith(activeVariables: vars));
    });
  }

  Future<Streak> _calculateStreak() async {
    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);

    final start = todayDate.subtract(const Duration(days: 400));
    final result = await _entryRepo.getRange(start, todayDate);

    return result.fold((_) => Streak.empty, (entries) {
      if (entries.isEmpty) return Streak.empty;

      final loggedDates = <DateTime>{};
      for (final e in entries) {
        final d = DateTime(e.date.year, e.date.month, e.date.day);
        loggedDates.add(d);
      }

      int currentStreak = 0;
      var checkDate = todayDate;

      if (!loggedDates.contains(todayDate)) {
        checkDate = todayDate.subtract(const Duration(days: 1));
      }

      while (loggedDates.contains(checkDate)) {
        currentStreak++;
        checkDate = checkDate.subtract(const Duration(days: 1));
      }

      int longestStreak = 0;
      int tempStreak = 0;
      final sortedDates = loggedDates.toList()..sort();

      for (int i = 0; i < sortedDates.length; i++) {
        if (i == 0) {
          tempStreak = 1;
        } else {
          final diff = sortedDates[i].difference(sortedDates[i - 1]).inDays;
          if (diff == 1) {
            tempStreak++;
          } else {
            tempStreak = 1;
          }
        }
        if (tempStreak > longestStreak) {
          longestStreak = tempStreak;
        }
      }

      final isAtRisk = currentStreak > 0 && !loggedDates.contains(todayDate);

      return Streak(
        currentStreak: currentStreak,
        longestStreak: longestStreak,
        lastLogDate: sortedDates.isNotEmpty ? sortedDates.last : null,
        isAtRisk: isAtRisk,
      );
    });
  }

  Future<void> refresh() => load();

  @override
  Future<void> close() {
    _todaySub?.cancel();
    _variablesSub?.cancel();
    return super.close();
  }
}
