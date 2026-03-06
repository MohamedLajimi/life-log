import 'package:equatable/equatable.dart';
import 'package:life_log/domain/models/variable.dart';

enum LogStatus { initial, loading, loaded, saving, saved, error }

class LogState extends Equatable {
  final LogStatus status;
  final DateTime date;
  final List<Variable> activeVariables;
  final Map<String, dynamic> values;
  final String? notes;
  final bool isDirty;
  final String? errorMessage;

  const LogState({
    this.status = LogStatus.initial,
    required this.date,
    this.activeVariables = const [],
    this.values = const {},
    this.notes,
    this.isDirty = false,
    this.errorMessage,
  });

  dynamic getValue(String variableId) => values[variableId];

  int get loggedCount {
    int count = 0;
    for (final v in activeVariables) {
      if (values.containsKey(v.id) && values[v.id] != null) {
        count++;
      }
    }
    return count;
  }

  double get completionPercent {
    if (activeVariables.isEmpty) return 0;
    return loggedCount / activeVariables.length;
  }

  bool get isToday {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  LogState copyWith({
    LogStatus? status,
    DateTime? date,
    List<Variable>? activeVariables,
    Map<String, dynamic>? values,
    String? notes,
    bool? isDirty,
    String? errorMessage,
  }) {
    return LogState(
      status: status ?? this.status,
      date: date ?? this.date,
      activeVariables: activeVariables ?? this.activeVariables,
      values: values ?? this.values,
      notes: notes ?? this.notes,
      isDirty: isDirty ?? this.isDirty,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    date,
    activeVariables,
    values,
    notes,
    isDirty,
    errorMessage,
  ];
}
