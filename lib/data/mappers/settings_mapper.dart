import 'package:life_log/core/database/app_database.dart' as db;
import 'package:life_log/domain/models/app_settings.dart' as domain;

class SettingsMapper {
  static domain.AppSettings toDomain(db.AppSettingsTableData row) {
    return domain.AppSettings(
      isOnboardingComplete: row.isOnboardingComplete,
      isBiometricEnabled: row.isBiometricEnabled,
      biometricGraceSeconds: row.biometricGraceSeconds,
      dailyReminderEnabled: row.dailyReminderEnabled,
      dailyReminderHour: row.dailyReminderHour,
      dailyReminderMinute: row.dailyReminderMinute,
      streakAlertEnabled: row.streakAlertEnabled,
      streakAlertHour: row.streakAlertHour,
      streakAlertMinute: row.streakAlertMinute,
      weeklySummaryEnabled: row.weeklySummaryEnabled,
      themeMode: row.themeMode,
      locale: row.locale,
      pinHash: row.pinHash,
      lastExportDate: row.lastExportDate,
    );
  }
}
