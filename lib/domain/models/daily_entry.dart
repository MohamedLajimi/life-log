import 'package:equatable/equatable.dart';

class DailyEntry extends Equatable {
  final String id;
  final DateTime date;
  final Map<String, dynamic> values;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  const DailyEntry({
    required this.id,
    required this.date,
    required this.values,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  int get loggedCount => values.length;

  double completionPercent(int totalActiveVars) {
    if (totalActiveVars == 0) return 0;
    return values.length / totalActiveVars;
  }

  T? getValue<T>(String variableId) {
    final val = values[variableId];
    if (val is T) return val;
    return null;
  }

  DailyEntry copyWith({
    String? id,
    DateTime? date,
    Map<String, dynamic>? values,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return DailyEntry(
      id: id ?? this.id,
      date: date ?? this.date,
      values: values ?? Map.from(this.values),
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [id, date, values, notes, createdAt, updatedAt];
}
