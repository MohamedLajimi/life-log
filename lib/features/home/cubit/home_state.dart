import 'package:equatable/equatable.dart';
import 'package:life_log/domain/models/daily_entry.dart';
import 'package:life_log/domain/models/streak.dart';
import 'package:life_log/domain/models/variable.dart';

enum HomeStatus { initial, loading, loaded, error }

class HomeState extends Equatable {
  final HomeStatus status;
  final DailyEntry? todayEntry;
  final List<Variable> activeVariables;
  final Streak streak;
  final List<DailyEntry> weekEntries;
  final String? errorMessage;

  const HomeState({
    this.status = HomeStatus.initial,
    this.todayEntry,
    this.activeVariables = const [],
    this.streak = Streak.empty,
    this.weekEntries = const [],
    this.errorMessage,
  });

  int get loggedCount => todayEntry?.loggedCount ?? 0;

  int get totalCount => activeVariables.length;

  double get completionPercent {
    if (totalCount == 0) return 0;
    return loggedCount / totalCount;
  }

  bool get isComplete => totalCount > 0 && loggedCount >= totalCount;

  bool get hasStarted => loggedCount > 0;

  double get weeklyCompletion {
    if (weekEntries.isEmpty || totalCount == 0) return 0;
    final total = weekEntries.fold<double>(
      0,
      (sum, e) => sum + (e.loggedCount / totalCount).clamp(0.0, 1.0),
    );
    return total / 7;
  }

  Variable? get bestVariable {
    if (activeVariables.isEmpty || weekEntries.isEmpty) return null;

    final logCounts = <String, int>{};
    for (final entry in weekEntries) {
      for (final varId in entry.values.keys) {
        logCounts[varId] = (logCounts[varId] ?? 0) + 1;
      }
    }

    if (logCounts.isEmpty) return null;

    final bestId = logCounts.entries
        .reduce((a, b) => a.value >= b.value ? a : b)
        .key;

    final match = activeVariables.where((v) => v.id == bestId);
    return match.isNotEmpty ? match.first : null;
  }

  Variable? get needsAttentionVariable {
    if (activeVariables.isEmpty || weekEntries.isEmpty) return null;

    final logCounts = <String, int>{};
    for (final v in activeVariables) {
      logCounts[v.id] = 0;
    }
    for (final entry in weekEntries) {
      for (final varId in entry.values.keys) {
        if (logCounts.containsKey(varId)) {
          logCounts[varId] = logCounts[varId]! + 1;
        }
      }
    }

    final worstId = logCounts.entries
        .reduce((a, b) => a.value <= b.value ? a : b)
        .key;

    if (bestVariable?.id == worstId) return null;

    final match = activeVariables.where((v) => v.id == worstId);
    return match.isNotEmpty ? match.first : null;
  }

  List<double> get weeklyCompletionPoints {
    if (totalCount == 0) return List.filled(7, 0);

    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);

    final entryMap = <String, DailyEntry>{};
    for (final e in weekEntries) {
      final key = '${e.date.year}-${e.date.month}-${e.date.day}';
      entryMap[key] = e;
    }

    return List.generate(7, (i) {
      final date = todayDate.subtract(Duration(days: 6 - i));
      final key = '${date.year}-${date.month}-${date.day}';
      final entry = entryMap[key];
      if (entry == null) return 0.0;
      return (entry.loggedCount / totalCount).clamp(0.0, 1.0);
    });
  }

  List<DailyEntry> get recentEntries {
    final sorted = List.of(weekEntries)
      ..sort((a, b) => b.date.compareTo(a.date));
    return sorted.take(3).toList();
  }

  HomeState copyWith({
    HomeStatus? status,
    DailyEntry? todayEntry,
    List<Variable>? activeVariables,
    Streak? streak,
    List<DailyEntry>? weekEntries,
    String? errorMessage,
  }) {
    return HomeState(
      status: status ?? this.status,
      todayEntry: todayEntry ?? this.todayEntry,
      activeVariables: activeVariables ?? this.activeVariables,
      streak: streak ?? this.streak,
      weekEntries: weekEntries ?? this.weekEntries,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    todayEntry,
    activeVariables,
    streak,
    weekEntries,
    errorMessage,
  ];
}
