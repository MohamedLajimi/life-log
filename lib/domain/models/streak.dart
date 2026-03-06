import 'package:equatable/equatable.dart';

class Streak extends Equatable {
  final int currentStreak;
  final int longestStreak;
  final DateTime? lastLogDate;
  final bool isAtRisk;

  const Streak({
    required this.currentStreak,
    required this.longestStreak,
    this.lastLogDate,
    required this.isAtRisk,
  });

  static const Streak empty = Streak(
    currentStreak: 0,
    longestStreak: 0,
    isAtRisk: false,
  );

  bool get isActive => currentStreak > 0;

  int? get milestoneReached {
    const milestones = [7, 14, 30, 60, 90, 180, 365];
    if (milestones.contains(currentStreak)) return currentStreak;
    return null;
  }

  @override
  List<Object?> get props => [
    currentStreak,
    longestStreak,
    lastLogDate,
    isAtRisk,
  ];
}
