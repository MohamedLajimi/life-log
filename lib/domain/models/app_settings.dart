import 'package:equatable/equatable.dart';

class AppSettings extends Equatable {
  final bool isOnboardingComplete;
  final bool isBiometricEnabled;
  final int biometricGraceSeconds;
  final bool dailyReminderEnabled;
  final int dailyReminderHour;
  final int dailyReminderMinute;
  final bool streakAlertEnabled;
  final int streakAlertHour;
  final int streakAlertMinute;
  final bool weeklySummaryEnabled;
  final String themeMode;
  final String locale;
  final String? pinHash;
  final DateTime? lastExportDate;

  const AppSettings({
    this.isOnboardingComplete = false,
    this.isBiometricEnabled = false,
    this.biometricGraceSeconds = 30,
    this.dailyReminderEnabled = false,
    this.dailyReminderHour = 21,
    this.dailyReminderMinute = 0,
    this.streakAlertEnabled = false,
    this.streakAlertHour = 22,
    this.streakAlertMinute = 0,
    this.weeklySummaryEnabled = false,
    this.themeMode = 'dark',
    this.locale = 'en',
    this.pinHash,
    this.lastExportDate,
  });

  static const AppSettings defaults = AppSettings();

  AppSettings copyWith({
    bool? isOnboardingComplete,
    bool? isBiometricEnabled,
    int? biometricGraceSeconds,
    bool? dailyReminderEnabled,
    int? dailyReminderHour,
    int? dailyReminderMinute,
    bool? streakAlertEnabled,
    int? streakAlertHour,
    int? streakAlertMinute,
    bool? weeklySummaryEnabled,
    String? themeMode,
    String? locale,
    String? pinHash,
    DateTime? lastExportDate,
    bool clearLastExportDate = false,
  }) {
    return AppSettings(
      isOnboardingComplete: isOnboardingComplete ?? this.isOnboardingComplete,
      isBiometricEnabled: isBiometricEnabled ?? this.isBiometricEnabled,
      biometricGraceSeconds:
          biometricGraceSeconds ?? this.biometricGraceSeconds,
      dailyReminderEnabled: dailyReminderEnabled ?? this.dailyReminderEnabled,
      dailyReminderHour: dailyReminderHour ?? this.dailyReminderHour,
      dailyReminderMinute: dailyReminderMinute ?? this.dailyReminderMinute,
      streakAlertEnabled: streakAlertEnabled ?? this.streakAlertEnabled,
      streakAlertHour: streakAlertHour ?? this.streakAlertHour,
      streakAlertMinute: streakAlertMinute ?? this.streakAlertMinute,
      weeklySummaryEnabled: weeklySummaryEnabled ?? this.weeklySummaryEnabled,
      themeMode: themeMode ?? this.themeMode,
      locale: locale ?? this.locale,
      pinHash: pinHash ?? this.pinHash,
      lastExportDate: clearLastExportDate
          ? null
          : (lastExportDate ?? this.lastExportDate),
    );
  }

  @override
  List<Object?> get props => [
    isOnboardingComplete,
    isBiometricEnabled,
    biometricGraceSeconds,
    dailyReminderEnabled,
    dailyReminderHour,
    dailyReminderMinute,
    streakAlertEnabled,
    streakAlertHour,
    streakAlertMinute,
    weeklySummaryEnabled,
    themeMode,
    locale,
    pinHash,
    lastExportDate,
  ];
}
