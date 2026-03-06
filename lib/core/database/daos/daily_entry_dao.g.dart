// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_entry_dao.dart';

// ignore_for_file: type=lint
mixin _$DailyEntryDaoMixin on DatabaseAccessor<AppDatabase> {
  $DailyEntriesTable get dailyEntries => attachedDatabase.dailyEntries;
  DailyEntryDaoManager get managers => DailyEntryDaoManager(this);
}

class DailyEntryDaoManager {
  final _$DailyEntryDaoMixin _db;
  DailyEntryDaoManager(this._db);
  $$DailyEntriesTableTableManager get dailyEntries =>
      $$DailyEntriesTableTableManager(_db.attachedDatabase, _db.dailyEntries);
}
