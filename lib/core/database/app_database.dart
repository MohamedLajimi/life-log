import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'dart:io';

import 'tables.dart';
import 'type_converters.dart';
import 'daos/variable_dao.dart';
import 'daos/daily_entry_dao.dart';
import 'daos/app_settings_dao.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [TrackedVariables, DailyEntries, AppSettingsTable],
  daos: [VariableDao, DailyEntryDao, AppSettingsDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
    },
    onUpgrade: (Migrator m, int from, int to) async {
      if (from < 2) {
        await m.addColumn(trackedVariables, trackedVariables.goalValue);
        await m.addColumn(appSettingsTable, appSettingsTable.pinHash);
      }
      if (from < 3) {
        await m.addColumn(appSettingsTable, appSettingsTable.lastExportDate);
      }
    },
  );

  Future<void> resetAllData() async {
    await transaction(() async {
      await delete(dailyEntries).go();
      await (delete(
        trackedVariables,
      )..where((t) => t.isDefault.equals(false))).go();
      await delete(appSettingsTable).go();
    });
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'life_log.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
