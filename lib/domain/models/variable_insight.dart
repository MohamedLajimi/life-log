import 'package:equatable/equatable.dart';

enum InsightType { bestDay, worstDay, streak, yesRate, consistency }

class VariableInsight extends Equatable {
  final InsightType type;
  final String label;
  final String value;
  final String? emoji;

  const VariableInsight({
    required this.type,
    required this.label,
    required this.value,
    this.emoji,
  });

  @override
  List<Object?> get props => [type, label, value, emoji];
}
