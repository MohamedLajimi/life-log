import 'package:drift/drift.dart';
import 'package:fpdart/fpdart.dart';
import 'package:life_log/core/database/app_database.dart';
import 'package:life_log/core/database/daos/app_settings_dao.dart';
import 'package:life_log/core/error/failures.dart';
import 'package:life_log/core/error/result.dart';
import 'package:life_log/data/mappers/settings_mapper.dart';
import 'package:life_log/domain/models/app_settings.dart' as domain;
import 'package:life_log/domain/repositories/settings_repository.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final AppSettingsDao _dao;

  SettingsRepositoryImpl(this._dao);

  @override
  Future<Result<domain.AppSettings>> get() async {
    try {
      final row = await _dao.getSettings();
      if (row == null) {
        return right(domain.AppSettings.defaults);
      }
      return right(SettingsMapper.toDomain(row));
    } catch (_) {
      return left(const DatabaseFailure('errors.load_settings_failed'));
    }
  }

  @override
  Future<Result<domain.AppSettings>> update(domain.AppSettings settings) async {
    try {
      final companion = AppSettingsTableCompanion(
        isOnboardingComplete: Value(settings.isOnboardingComplete),
        isBiometricEnabled: Value(settings.isBiometricEnabled),
        biometricGraceSeconds: Value(settings.biometricGraceSeconds),
        dailyReminderEnabled: Value(settings.dailyReminderEnabled),
        dailyReminderHour: Value(settings.dailyReminderHour),
        dailyReminderMinute: Value(settings.dailyReminderMinute),
        streakAlertEnabled: Value(settings.streakAlertEnabled),
        streakAlertHour: Value(settings.streakAlertHour),
        streakAlertMinute: Value(settings.streakAlertMinute),
        weeklySummaryEnabled: Value(settings.weeklySummaryEnabled),
        themeMode: Value(settings.themeMode),
        locale: Value(settings.locale),
        pinHash: Value(settings.pinHash),
        lastExportDate: Value(settings.lastExportDate),
        updatedAt: Value(DateTime.now()),
      );
      await _dao.updateSettings(companion);
      return right(settings);
    } catch (_) {
      return left(const DatabaseFailure('errors.update_settings_failed'));
    }
  }

  @override
  Stream<domain.AppSettings> watch() {
    return _dao.watchSettings().map(
      (row) => row != null
          ? SettingsMapper.toDomain(row)
          : domain.AppSettings.defaults,
    );
  }

  @override
  Future<void> initialize() async {
    await _dao.initialize();
  }
}
