import 'dart:math' as math;
import 'package:life_log/domain/models/daily_entry.dart';
import 'package:life_log/domain/models/variable.dart';
import 'package:life_log/domain/models/variable_insight.dart';
import 'package:life_log/domain/models/variable_summary.dart';

class InsightsEngine {
  const InsightsEngine();

  List<VariableSummary> computeVariableSummaries({
    required List<DailyEntry> entries,
    required List<Variable> variables,
    required int periodDays,
  }) {
    final numericVars = variables.where(_isNumeric).toList();
    final summaries = <VariableSummary>[];

    for (final variable in numericVars) {
      final dataPoints = _extractDataPoints(entries, variable);
      if (dataPoints.isEmpty) continue;

      final values = dataPoints.map((dp) => dp.value).toList();
      final avg = _mean(values);

      summaries.add(
        VariableSummary(
          variable: variable,
          average: avg,
          min: values.reduce(math.min),
          max: values.reduce(math.max),
          trend: _computeTrend(dataPoints),
          trendPercentage: _computeTrendPercentage(dataPoints),
          goalProgress: _computeGoalProgress(variable, avg),
          dataPoints: dataPoints,
          loggedDays: dataPoints.length,
          totalDays: periodDays,
          consistency: dataPoints.length / periodDays,
        ),
      );
    }

    summaries.sort((a, b) => b.consistency.compareTo(a.consistency));
    return summaries;
  }

  List<VariableInsight> computeVariableInsights({
    required List<DataPoint> dataPoints,
    required Variable variable,
  }) {
    final insights = <VariableInsight>[];
    if (dataPoints.isEmpty) return insights;

    insights.add(
      VariableInsight(
        type: InsightType.consistency,
        label: 'Logged',
        value: '${dataPoints.length} days',
        emoji: dataPoints.length >= 7 ? '📊' : '📝',
      ),
    );

    if (variable.type == VariableType.boolean_) {
      return _booleanInsights(dataPoints, insights);
    }

    if (dataPoints.length >= 7) {
      _dayOfWeekInsights(dataPoints, insights);
    }

    return insights;
  }

  double? computeCompareCorrelation({
    required List<DailyEntry> entries,
    required Variable varA,
    required Variable varB,
  }) {
    final pairs = _extractPairedValues(entries, varA, varB);
    if (pairs.length < 7) return null;

    final r = _pearsonCorrelation(
      pairs.map((p) => p.$1).toList(),
      pairs.map((p) => p.$2).toList(),
    );

    if (r.isNaN || r.isInfinite) return null;
    return r;
  }

  List<DataPoint> computeCompletionHistory({
    required List<DailyEntry> entries,
    required int totalActiveVars,
    required DateTime startDate,
    required int periodDays,
  }) {
    if (totalActiveVars == 0) return [];

    final entryMap = <String, DailyEntry>{};
    for (final entry in entries) {
      entryMap[_dateKey(entry.date)] = entry;
    }

    final points = <DataPoint>[];
    for (int i = 0; i < periodDays; i++) {
      final date = startDate.add(Duration(days: i));
      final entry = entryMap[_dateKey(date)];
      final completion = entry != null
          ? (entry.loggedCount / totalActiveVars).clamp(0.0, 1.0)
          : 0.0;
      points.add(DataPoint(date: date, value: completion));
    }

    return points;
  }

  List<VariableInsight> _booleanInsights(
    List<DataPoint> dataPoints,
    List<VariableInsight> insights,
  ) {
    final yesCount = dataPoints.where((p) => p.value >= 0.5).length;
    final yesRate = (yesCount / dataPoints.length * 100).round();
    insights.add(
      VariableInsight(
        type: InsightType.yesRate,
        label: 'Yes rate',
        value: '$yesRate%',
        emoji: yesRate >= 70 ? '🔥' : '📈',
      ),
    );

    final sorted = List.of(dataPoints)
      ..sort((a, b) => b.date.compareTo(a.date));
    int streak = 0;
    for (final dp in sorted) {
      if (dp.value >= 0.5) {
        streak++;
      } else {
        break;
      }
    }
    if (streak > 0) {
      insights.add(
        VariableInsight(
          type: InsightType.streak,
          label: 'Streak',
          value: '$streak days',
          emoji: streak >= 7 ? '🏆' : '⚡',
        ),
      );
    }
    return insights;
  }

  void _dayOfWeekInsights(
    List<DataPoint> dataPoints,
    List<VariableInsight> insights,
  ) {
    final dayAvg = <int, List<double>>{};
    for (final dp in dataPoints) {
      dayAvg.putIfAbsent(dp.date.weekday, () => []).add(dp.value);
    }

    const dayNames = ['', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    var bestDay = 0, worstDay = 0;
    var bestAvg = -double.infinity, worstAvg = double.infinity;

    for (final entry in dayAvg.entries) {
      if (entry.value.length < 2) continue;
      final avg = _mean(entry.value);
      if (avg > bestAvg) {
        bestAvg = avg;
        bestDay = entry.key;
      }
      if (avg < worstAvg) {
        worstAvg = avg;
        worstDay = entry.key;
      }
    }

    if (bestDay > 0 && bestDay != worstDay) {
      insights.add(
        VariableInsight(
          type: InsightType.bestDay,
          label: 'Best day',
          value: dayNames[bestDay],
          emoji: '📈',
        ),
      );
      insights.add(
        VariableInsight(
          type: InsightType.worstDay,
          label: 'Lowest',
          value: dayNames[worstDay],
          emoji: '📉',
        ),
      );
    }
  }

  bool _isNumeric(Variable v) => const [
    VariableType.scale5,
    VariableType.scale10,
    VariableType.number,
    VariableType.boolean_,
    VariableType.duration,
  ].contains(v.type);

  List<DataPoint> _extractDataPoints(List<DailyEntry> entries, Variable v) {
    final points = <DataPoint>[];
    for (final entry in entries) {
      final raw = entry.values[v.id];
      if (raw == null) continue;
      final value = _normalizeValue(raw, v.type);
      if (value == null) continue;
      points.add(DataPoint(date: entry.date, value: value));
    }
    points.sort((a, b) => a.date.compareTo(b.date));
    return points;
  }

  double? _normalizeValue(dynamic raw, VariableType type) {
    if (raw is num) return raw.toDouble();
    if (raw is bool) return raw ? 1.0 : 0.0;
    if (raw is String) return double.tryParse(raw);
    return null;
  }

  List<(double, double)> _extractPairedValues(
    List<DailyEntry> entries,
    Variable varA,
    Variable varB,
  ) {
    final pairs = <(double, double)>[];
    for (final entry in entries) {
      final rawA = entry.values[varA.id];
      final rawB = entry.values[varB.id];
      if (rawA == null || rawB == null) continue;
      final valA = _normalizeValue(rawA, varA.type);
      final valB = _normalizeValue(rawB, varB.type);
      if (valA == null || valB == null) continue;
      pairs.add((valA, valB));
    }
    return pairs;
  }

  double _mean(List<double> values) {
    if (values.isEmpty) return 0;
    return values.reduce((a, b) => a + b) / values.length;
  }

  TrendDirection _computeTrend(List<DataPoint> points) {
    if (points.length < 3) return TrendDirection.stable;
    final mid = points.length ~/ 2;
    final avgFirst = _mean(points.sublist(0, mid).map((p) => p.value).toList());
    final avgSecond = _mean(points.sublist(mid).map((p) => p.value).toList());
    if (avgFirst == 0) {
      return avgSecond > 0 ? TrendDirection.up : TrendDirection.stable;
    }
    final change = (avgSecond - avgFirst) / avgFirst;
    if (change > 0.05) return TrendDirection.up;
    if (change < -0.05) return TrendDirection.down;
    return TrendDirection.stable;
  }

  double _computeTrendPercentage(List<DataPoint> points) {
    if (points.length < 3) return 0;
    final mid = points.length ~/ 2;
    final avgFirst = _mean(points.sublist(0, mid).map((p) => p.value).toList());
    final avgSecond = _mean(points.sublist(mid).map((p) => p.value).toList());
    if (avgFirst == 0) return avgSecond > 0 ? 100 : 0;
    return ((avgSecond - avgFirst) / avgFirst * 100).abs();
  }

  double? _computeGoalProgress(Variable variable, double average) {
    if (variable.goalValue == null || variable.goalValue == 0) return null;
    switch (variable.type) {
      case VariableType.boolean_:
        return variable.goalValue == 1.0 ? average : 1.0 - average;
      case VariableType.duration:
      case VariableType.number:
      case VariableType.scale5:
      case VariableType.scale10:
        return (average / variable.goalValue!).clamp(0.0, 1.0);
      default:
        return null;
    }
  }

  double _pearsonCorrelation(List<double> x, List<double> y) {
    assert(x.length == y.length);
    final n = x.length;
    if (n < 3) return 0;
    final meanX = _mean(x);
    final meanY = _mean(y);
    double sumXY = 0, sumX2 = 0, sumY2 = 0;
    for (int i = 0; i < n; i++) {
      final dx = x[i] - meanX;
      final dy = y[i] - meanY;
      sumXY += dx * dy;
      sumX2 += dx * dx;
      sumY2 += dy * dy;
    }
    final denom = math.sqrt(sumX2 * sumY2);
    return denom == 0 ? 0 : sumXY / denom;
  }

  String _dateKey(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
}
