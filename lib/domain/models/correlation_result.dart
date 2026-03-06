import 'package:equatable/equatable.dart';

enum CorrelationStrength {
  weak,
  moderate,
  strong;

  String get label => switch (this) {
    CorrelationStrength.weak => 'WEAK',
    CorrelationStrength.moderate => 'STEADY',
    CorrelationStrength.strong => 'STRONG',
  };

  static CorrelationStrength fromCoefficient(double absR) {
    if (absR >= 0.6) return CorrelationStrength.strong;
    if (absR >= 0.3) return CorrelationStrength.moderate;
    return CorrelationStrength.weak;
  }
}

class CorrelationResult extends Equatable {
  final String variableIdA;
  final String variableIdB;
  final String variableNameA;
  final String variableNameB;
  final String iconA;
  final String iconB;
  final double coefficient;
  final CorrelationStrength strength;
  final bool isPositive;
  final int sampleSize;
  final String insightText;

  const CorrelationResult({
    required this.variableIdA,
    required this.variableIdB,
    required this.variableNameA,
    required this.variableNameB,
    required this.iconA,
    required this.iconB,
    required this.coefficient,
    required this.strength,
    required this.isPositive,
    required this.sampleSize,
    required this.insightText,
  });

  double get absCoefficient => coefficient.abs();

  int get percentImpact => (coefficient.abs() * 100).round();

  @override
  List<Object?> get props => [
    variableIdA,
    variableIdB,
    coefficient,
    sampleSize,
  ];
}
