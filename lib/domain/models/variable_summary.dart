import 'package:equatable/equatable.dart';
import 'package:life_log/domain/models/variable.dart';

enum TrendDirection {
  up,
  down,
  stable;

  bool get isUp => this == TrendDirection.up;
  bool get isDown => this == TrendDirection.down;
  bool get isStable => this == TrendDirection.stable;
}

class DataPoint extends Equatable {
  final DateTime date;
  final double value;

  const DataPoint({required this.date, required this.value});

  @override
  List<Object?> get props => [date, value];
}

class VariableSummary extends Equatable {
  final Variable variable;
  final double average;
  final double min;
  final double max;
  final TrendDirection trend;
  final double trendPercentage;
  final double? goalProgress;
  final List<DataPoint> dataPoints;
  final int loggedDays;
  final int totalDays;
  final double consistency;

  const VariableSummary({
    required this.variable,
    required this.average,
    required this.min,
    required this.max,
    required this.trend,
    required this.trendPercentage,
    this.goalProgress,
    required this.dataPoints,
    required this.loggedDays,
    required this.totalDays,
    required this.consistency,
  });

  String get formattedAverage {
    switch (variable.type) {
      case VariableType.boolean_:
        final pct = (average * 100).round();
        return '$pct%';
      case VariableType.duration:
        final totalMin = average.round();
        final h = totalMin ~/ 60;
        final m = totalMin % 60;
        if (h > 0) return '${h}h ${m}m';
        return '${m}m';
      case VariableType.scale5:
      case VariableType.scale10:
        return average.toStringAsFixed(1);
      case VariableType.number:
        if (average == average.roundToDouble()) {
          return average.toInt().toString();
        }
        return average.toStringAsFixed(1);
      case VariableType.note:
        return '';
    }
  }

  String get scaleLabel {
    switch (variable.type) {
      case VariableType.scale5:
        return '/ 5';
      case VariableType.scale10:
        return '/ 10';
      case VariableType.boolean_:
        return 'Yes rate';
      default:
        return '';
    }
  }

  @override
  List<Object?> get props => [
    variable.id,
    average,
    min,
    max,
    trend,
    loggedDays,
  ];
}
