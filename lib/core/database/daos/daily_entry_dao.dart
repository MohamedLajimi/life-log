import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables.dart';

part 'daily_entry_dao.g.dart';

@DriftAccessor(tables: [DailyEntries])
class DailyEntryDao extends DatabaseAccessor<AppDatabase>
    with _$DailyEntryDaoMixin {
  DailyEntryDao(super.db);

  Future<DailyEntry?> getByDate(String dateStr) {
    return (select(
      dailyEntries,
    )..where((t) => t.date.equals(dateStr))).getSingleOrNull();
  }

  Stream<DailyEntry?> watchByDate(String dateStr) {
    return (select(
      dailyEntries,
    )..where((t) => t.date.equals(dateStr))).watchSingleOrNull();
  }

  Future<List<DailyEntry>> getRange(String startDate, String endDate) {
    return (select(dailyEntries)
          ..where(
            (t) =>
                t.date.isBiggerOrEqualValue(startDate) &
                t.date.isSmallerOrEqualValue(endDate),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.date)]))
        .get();
  }

  Future<void> upsertEntry(DailyEntriesCompanion entry) {
    return into(dailyEntries).insertOnConflictUpdate(entry);
  }

  Future<int> deleteById(String id) {
    return (delete(dailyEntries)..where((t) => t.id.equals(id))).go();
  }

  Future<int> countEntries() async {
    final query = selectOnly(dailyEntries)
      ..addColumns([dailyEntries.id.count()]);
    final result = await query.getSingle();
    return result.read(dailyEntries.id.count()) ?? 0;
  }

  Future<List<String>> getLoggedDatesInMonth(String yearMonthPrefix) {
    return (select(dailyEntries)
          ..where((t) => t.date.like('$yearMonthPrefix%'))
          ..orderBy([(t) => OrderingTerm.asc(t.date)]))
        .get()
        .then((rows) => rows.map((r) => r.date).toList());
  }

  Future<List<DailyEntry>> getLastN(int n) {
    return (select(dailyEntries)
          ..orderBy([(t) => OrderingTerm.desc(t.date)])
          ..limit(n))
        .get();
  }

  Future<List<DailyEntry>> getAll() {
    return (select(
      dailyEntries,
    )..orderBy([(t) => OrderingTerm.asc(t.date)])).get();
  }
}
