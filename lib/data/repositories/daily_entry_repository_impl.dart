import 'package:fpdart/fpdart.dart';
import 'package:uuid/uuid.dart';
import 'package:life_log/core/database/daos/daily_entry_dao.dart';
import 'package:life_log/core/error/failures.dart';
import 'package:life_log/core/error/result.dart';
import 'package:life_log/data/mappers/entry_mapper.dart';
import 'package:life_log/domain/models/daily_entry.dart' as domain;
import 'package:life_log/domain/repositories/daily_entry_repository.dart';

class DailyEntryRepositoryImpl implements DailyEntryRepository {
  final DailyEntryDao _dao;
  static const _uuid = Uuid();

  DailyEntryRepositoryImpl(this._dao);

  @override
  Future<Result<domain.DailyEntry?>> getByDate(DateTime date) async {
    try {
      final dateStr = EntryMapper.formatDate(date);
      final row = await _dao.getByDate(dateStr);
      return right(row != null ? EntryMapper.toDomain(row) : null);
    } catch (_) {
      return left(const DatabaseFailure('errors.load_entry_failed'));
    }
  }

  @override
  Future<Result<List<domain.DailyEntry>>> getRange(
    DateTime start,
    DateTime end,
  ) async {
    try {
      final startStr = EntryMapper.formatDate(start);
      final endStr = EntryMapper.formatDate(end);
      final rows = await _dao.getRange(startStr, endStr);
      return right(EntryMapper.toDomainList(rows));
    } catch (_) {
      return left(const DatabaseFailure('errors.load_entries_failed'));
    }
  }

  @override
  Future<Result<domain.DailyEntry>> save(domain.DailyEntry entry) async {
    try {
      final now = DateTime.now();
      final dateStr = EntryMapper.formatDate(entry.date);

      final existing = await _dao.getByDate(dateStr);
      final toSave = entry.copyWith(
        id: existing?.id ?? _uuid.v4(),
        createdAt: existing?.createdAt ?? now,
        updatedAt: now,
      );

      await _dao.upsertEntry(EntryMapper.toCompanion(toSave));
      return right(toSave);
    } catch (_) {
      return left(const DatabaseFailure('errors.save_entry_failed'));
    }
  }

  @override
  Future<Result<void>> delete(String id) async {
    try {
      await _dao.deleteById(id);
      return right(null);
    } catch (_) {
      return left(const DatabaseFailure('errors.delete_entry_failed'));
    }
  }

  @override
  Future<Result<int>> count() async {
    try {
      final count = await _dao.countEntries();
      return right(count);
    } catch (_) {
      return left(const DatabaseFailure('errors.count_entries_failed'));
    }
  }

  @override
  Stream<domain.DailyEntry?> watchByDate(DateTime date) {
    final dateStr = EntryMapper.formatDate(date);
    return _dao
        .watchByDate(dateStr)
        .map((row) => row != null ? EntryMapper.toDomain(row) : null);
  }

  @override
  Future<Result<List<DateTime>>> getLoggedDatesInMonth(
    int year,
    int month,
  ) async {
    try {
      final prefix = EntryMapper.formatYearMonth(year, month);
      final dateStrings = await _dao.getLoggedDatesInMonth(prefix);
      final dates = dateStrings.map((s) => DateTime.parse(s)).toList();
      return right(dates);
    } catch (_) {
      return left(const DatabaseFailure('errors.load_logged_dates_failed'));
    }
  }
}
