import 'package:drift/drift.dart';
import 'type_converters.dart';

@DataClassName('TrackedVariable')
class TrackedVariables extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().withLength(min: 1, max: 100)();
  TextColumn get type => text()();
  TextColumn get icon => text()();
  IntColumn get color => integer()();
  IntColumn get sortOrder => integer()();
  BoolColumn get isDefault => boolean().withDefault(const Constant(false))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  RealColumn get minValue => real().nullable()();
  RealColumn get maxValue => real().nullable()();
  RealColumn get goalValue => real().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  String get tableName => 'variables';
}

class DailyEntries extends Table {
  TextColumn get id => text()();
  TextColumn get date => text().unique()();
  TextColumn get valuesJson => text().map(const MapTypeConverter())();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class AppSettingsTable extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  BoolColumn get isOnboardingComplete =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get isBiometricEnabled =>
      boolean().withDefault(const Constant(false))();
  IntColumn get biometricGraceSeconds =>
      integer().withDefault(const Constant(30))();
  BoolColumn get dailyReminderEnabled =>
      boolean().withDefault(const Constant(false))();
  IntColumn get dailyReminderHour =>
      integer().withDefault(const Constant(21))();
  IntColumn get dailyReminderMinute =>
      integer().withDefault(const Constant(0))();
  BoolColumn get streakAlertEnabled =>
      boolean().withDefault(const Constant(false))();
  IntColumn get streakAlertHour => integer().withDefault(const Constant(22))();
  IntColumn get streakAlertMinute => integer().withDefault(const Constant(0))();
  BoolColumn get weeklySummaryEnabled =>
      boolean().withDefault(const Constant(false))();
  TextColumn get themeMode => text().withDefault(const Constant('dark'))();
  TextColumn get locale => text().withDefault(const Constant('en'))();
  TextColumn get pinHash => text().nullable()();
  DateTimeColumn get lastExportDate => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  String get tableName => 'app_settings';
}
