import 'package:drift/drift.dart';
import 'package:intl/intl.dart';
import 'package:life_log/core/database/app_database.dart';
import 'package:life_log/domain/models/daily_entry.dart' as domain;

class EntryMapper {
  static final _dateFormat = DateFormat('yyyy-MM-dd');

  static domain.DailyEntry toDomain(DailyEntry row) {
    return domain.DailyEntry(
      id: row.id,
      date: _dateFormat.parse(row.date),
      values: row.valuesJson,
      notes: row.notes,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
  }

  static DailyEntriesCompanion toCompanion(domain.DailyEntry entry) {
    return DailyEntriesCompanion(
      id: Value(entry.id),
      date: Value(_dateFormat.format(entry.date)),
      valuesJson: Value(entry.values),
      notes: Value(entry.notes),
      createdAt: Value(entry.createdAt),
      updatedAt: Value(entry.updatedAt),
    );
  }

  static List<domain.DailyEntry> toDomainList(List<DailyEntry> rows) {
    return rows.map(toDomain).toList();
  }

  static String formatDate(DateTime date) => _dateFormat.format(date);

  static String formatYearMonth(int year, int month) {
    return '${year.toString()}-${month.toString().padLeft(2, '0')}';
  }
}
