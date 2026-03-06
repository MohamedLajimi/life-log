import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables.dart';

part 'app_settings_dao.g.dart';

@DriftAccessor(tables: [AppSettingsTable])
class AppSettingsDao extends DatabaseAccessor<AppDatabase>
    with _$AppSettingsDaoMixin {
  AppSettingsDao(super.db);

  Future<AppSettingsTableData?> getSettings() {
    return (select(
      appSettingsTable,
    )..where((t) => t.id.equals(1))).getSingleOrNull();
  }

  Stream<AppSettingsTableData?> watchSettings() {
    return (select(
      appSettingsTable,
    )..where((t) => t.id.equals(1))).watchSingleOrNull();
  }

  Future<void> initialize() async {
    final existing = await getSettings();
    if (existing == null) {
      await into(appSettingsTable).insert(
        AppSettingsTableCompanion.insert(
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
      );
    }
  }

  Future<bool> updateSettings(AppSettingsTableCompanion settings) {
    return (update(
      appSettingsTable,
    )..where((t) => t.id.equals(1))).write(settings).then((rows) => rows > 0);
  }
}
