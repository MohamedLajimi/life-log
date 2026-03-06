import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:life_log/core/database/app_database.dart';
import 'package:life_log/domain/models/app_settings.dart';
import 'package:life_log/domain/repositories/settings_repository.dart';
import 'package:life_log/core/services/notification_service.dart';
import 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  final SettingsRepository _settingsRepo;
  final NotificationService _notificationService;
  final AppDatabase _database;
  StreamSubscription? _settingsSub;

  SettingsCubit({
    required SettingsRepository settingsRepository,
    required NotificationService notificationService,
    required AppDatabase database,
  }) : _settingsRepo = settingsRepository,
       _notificationService = notificationService,
       _database = database,
       super(const SettingsState());

  Future<void> load() async {
    emit(state.copyWith(status: SettingsStatus.loading));

    final settingsResult = await _settingsRepo.get();
    final settings = settingsResult.fold((_) => const AppSettings(), (s) => s);

    emit(state.copyWith(status: SettingsStatus.loaded, settings: settings));

    _settingsSub?.cancel();
    _settingsSub = _settingsRepo.watch().listen((s) {
      emit(state.copyWith(settings: s));
    });
  }

  Future<void> updateSetting(AppSettings Function(AppSettings) updater) async {
    final updated = updater(state.settings);
    emit(state.copyWith(status: SettingsStatus.saving));

    final result = await _settingsRepo.update(updated);
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: SettingsStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (saved) =>
          emit(state.copyWith(status: SettingsStatus.loaded, settings: saved)),
    );
  }

  Future<void> toggleBiometric() async {
    await updateSetting(
      (s) => s.copyWith(isBiometricEnabled: !s.isBiometricEnabled),
    );
  }

  Future<void> toggleDailyReminder() async {
    final newValue = !state.settings.dailyReminderEnabled;

    if (newValue) {
      final granted = await _notificationService.requestPermissions();
      if (granted) {
        await _notificationService.scheduleDailyReminder(
          state.settings.dailyReminderHour,
          state.settings.dailyReminderMinute,
        );
      } else {
        emit(
          state.copyWith(
            status: SettingsStatus.error,
            errorMessage: 'Need notification permissions to enable reminders.',
          ),
        );
        return;
      }
    } else {
      await _notificationService.cancelDailyReminder();
    }

    await updateSetting((s) => s.copyWith(dailyReminderEnabled: newValue));
  }

  Future<void> toggleStreakAlert() async {
    final newValue = !state.settings.streakAlertEnabled;

    if (newValue) {
      final granted = await _notificationService.requestPermissions();
      if (granted) {
        await _notificationService.scheduleStreakAlert(
          state.settings.streakAlertHour,
          state.settings.streakAlertMinute,
        );
      } else {
        emit(
          state.copyWith(
            status: SettingsStatus.error,
            errorMessage: 'Need notification permissions to enable alerts.',
          ),
        );
        return;
      }
    } else {
      await _notificationService.cancelStreakAlert();
    }

    await updateSetting((s) => s.copyWith(streakAlertEnabled: newValue));
  }

  Future<void> toggleWeeklySummary() async {
    await updateSetting(
      (s) => s.copyWith(weeklySummaryEnabled: !s.weeklySummaryEnabled),
    );
  }

  Future<void> setLocale(String locale) async {
    await updateSetting((s) => s.copyWith(locale: locale));
  }

  Future<void> setThemeMode(String mode) async {
    await updateSetting((s) => s.copyWith(themeMode: mode));
  }

  Future<void> setReminderTime(int hour, int minute) async {
    await updateSetting(
      (s) => s.copyWith(dailyReminderHour: hour, dailyReminderMinute: minute),
    );

    if (state.settings.dailyReminderEnabled) {
      await _notificationService.scheduleDailyReminder(hour, minute);
    }
  }

  Future<void> setStreakAlertTime(int hour, int minute) async {
    await updateSetting(
      (s) => s.copyWith(streakAlertHour: hour, streakAlertMinute: minute),
    );

    if (state.settings.streakAlertEnabled) {
      await _notificationService.scheduleStreakAlert(hour, minute);
    }
  }

  Future<void> resetAllData() async {
    emit(state.copyWith(status: SettingsStatus.saving));

    // Cancel all notifications
    await _notificationService.cancelDailyReminder();
    await _notificationService.cancelStreakAlert();

    // Wipe database
    await _database.resetAllData();

    // Re-initialize with defaults
    await _settingsRepo.initialize();

    emit(
      state.copyWith(
        status: SettingsStatus.loaded,
        settings: const AppSettings(),
      ),
    );
  }

  @override
  Future<void> close() {
    _settingsSub?.cancel();
    return super.close();
  }
}
