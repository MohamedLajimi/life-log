import 'package:life_log/core/error/result.dart';
import 'package:life_log/domain/models/daily_entry.dart';

abstract class DailyEntryRepository {
  Future<Result<DailyEntry?>> getByDate(DateTime date);

  Future<Result<List<DailyEntry>>> getRange(DateTime start, DateTime end);

  Future<Result<DailyEntry>> save(DailyEntry entry);

  Future<Result<void>> delete(String id);

  Future<Result<int>> count();

  Stream<DailyEntry?> watchByDate(DateTime date);

  Future<Result<List<DateTime>>> getLoggedDatesInMonth(int year, int month);
}
