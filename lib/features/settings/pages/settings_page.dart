import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:life_log/core/di/injection.dart';
import 'package:life_log/core/services/auth_service.dart';
import 'package:life_log/core/theme/app_colors.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/widgets/app_dialog.dart';
import 'package:life_log/core/widgets/app_snackbar.dart';
import 'package:life_log/core/widgets/custom_info_display.dart';
import 'package:life_log/features/settings/cubit/settings_cubit.dart';
import 'package:life_log/features/settings/cubit/settings_state.dart';
import 'package:life_log/features/variables/cubit/variables_cubit.dart';
import 'package:life_log/features/settings/widgets/lanugage_bottom_sheet.dart';
import 'package:life_log/features/settings/widgets/theme_bottom_sheet.dart';
import 'package:life_log/features/auth/widgets/pin_dialog.dart';
import 'package:life_log/features/settings/widgets/settings_section.dart';
import 'package:life_log/features/settings/widgets/settings_tile.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: getIt<SettingsCubit>()),
        BlocProvider.value(value: getIt<VariablesCubit>()),
      ],
      child: const _SettingsView(),
    );
  }
}

class _SettingsView extends StatelessWidget {
  const _SettingsView();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SettingsCubit, SettingsState>(
      listenWhen: (p, c) =>
          p.status == SettingsStatus.saving && c.status == SettingsStatus.error,
      listener: (context, state) {
        if (state.errorMessage != null) {
          AppSnackbar.show(
            context,
            message: state.errorMessage!.tr(),
            type: SnackBarType.error,
          );
        }
      },
      buildWhen: (p, c) =>
          c.status == SettingsStatus.loading ||
          c.status == SettingsStatus.loaded ||
          (p.status == SettingsStatus.loading &&
              c.status == SettingsStatus.error),
      builder: (context, state) {
        final cubit = context.read<SettingsCubit>();

        return Scaffold(
          appBar: AppBar(title: Text('settings.title'.tr())),
          body: state.status == SettingsStatus.loading
              ? const Center(child: CircularProgressIndicator.adaptive())
              : state.status == SettingsStatus.error &&
                    state.errorMessage != null
              ? Center(
                  child: CustomInfoDisplay(
                    icon: CupertinoIcons.exclamationmark_triangle,
                    title: 'errors.title'.tr(),
                    message: state.errorMessage!.tr(),
                    buttonText: 'errors.retry'.tr(),
                    onButtonPressed: () => cubit.load(),
                  ),
                )
              : ListView(
                  padding: AppDimens.pagePadding.copyWith(
                    top: AppDimens.md,
                    bottom: AppDimens.huge,
                  ),
                  children: [
                    SettingsSection(
                      title: 'settings.manage_variables'.tr(),
                      children: [
                        SettingsTile(
                          icon: CupertinoIcons.slider_horizontal_3,
                          title: 'settings.manage_variables'.tr(),
                          onTap: () => context.push('/settings/variables'),
                        ),
                        SettingsTile(
                          icon: Icons.file_download_outlined,
                          title: 'settings.export_data'.tr(),
                          onTap: () => context.push('/settings/export'),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppDimens.xxl),

                    SettingsSection(
                      title: 'settings.notifications_title'.tr(),
                      children: [
                        SettingsSwitchTile(
                          icon: Icons.notifications_active_rounded,
                          title: 'settings.daily_reminder'.tr(),
                          subtitle: state.settings.dailyReminderEnabled
                              ? _formatTime(
                                  context,
                                  state.settings.dailyReminderHour,
                                  state.settings.dailyReminderMinute,
                                )
                              : null,
                          value: state.settings.dailyReminderEnabled,
                          onChanged: (_) => cubit.toggleDailyReminder(),
                          onTap: state.settings.dailyReminderEnabled
                              ? () => _pickTime(
                                  context,
                                  cubit,
                                  state.settings.dailyReminderHour,
                                  state.settings.dailyReminderMinute,
                                )
                              : null,
                        ),
                        SettingsSwitchTile(
                          icon: Icons.local_fire_department_rounded,
                          title: 'settings.streak_alert'.tr(),
                          subtitle: state.settings.streakAlertEnabled
                              ? _formatTime(
                                  context,
                                  state.settings.streakAlertHour,
                                  state.settings.streakAlertMinute,
                                )
                              : null,
                          value: state.settings.streakAlertEnabled,
                          onChanged: (_) => cubit.toggleStreakAlert(),
                          onTap: state.settings.streakAlertEnabled
                              ? () => _pickStreakTime(
                                  context,
                                  cubit,
                                  state.settings.streakAlertHour,
                                  state.settings.streakAlertMinute,
                                )
                              : null,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppDimens.xxl),

                    SettingsSection(
                      title: 'settings.appearance'.tr(),
                      children: [
                        SettingsTile(
                          icon: Icons.language_rounded,
                          title: 'settings.language'.tr(),
                          trailing: LanguageChip(
                            locale: state.settings.locale,
                            onTap: () =>
                                showLanguageSheet(context, cubit, state),
                          ),
                          onTap: () => showLanguageSheet(context, cubit, state),
                        ),
                        SettingsTile(
                          icon: Icons.palette_rounded,
                          title: 'settings.theme'.tr(),
                          trailing: ThemeChip(
                            themeMode: state.settings.themeMode,
                            onTap: () => showThemeSheet(context, cubit, state),
                          ),
                          onTap: () => showThemeSheet(context, cubit, state),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppDimens.xxl),

                    SettingsSection(
                      title: 'settings.security'.tr(),
                      children: [
                        SettingsSwitchTile(
                          icon: Icons.fingerprint_rounded,
                          iconColor: context.colorScheme.error,
                          title: 'settings.biometric_lock'.tr(),
                          value: state.settings.isBiometricEnabled,
                          onChanged: (_) async {
                            final authService = getIt<AuthService>();

                            if (!state.settings.isBiometricEnabled) {
                              final (didAuth, error) = await authService
                                  .authenticate();
                              if (!didAuth) {
                                if (context.mounted && error != null) {
                                  AppSnackbar.show(
                                    context,
                                    message: error.tr(),
                                    type: SnackBarType.error,
                                  );
                                }
                                return;
                              }

                              if (state.settings.pinHash == null &&
                                  context.mounted) {
                                final pin = await PinDialog.show(
                                  context,
                                  isSetup: true,
                                );
                                if (pin == null || !context.mounted) return;
                                final hash = authService.hashPin(pin);
                                await cubit.updateSetting(
                                  (s) => s.copyWith(pinHash: hash),
                                );
                                if (context.mounted) {
                                  AppSnackbar.show(
                                    context,
                                    message: 'settings.pin_set_success'.tr(),
                                    type: SnackBarType.success,
                                  );
                                }
                              }

                              if (context.mounted) {
                                cubit.toggleBiometric();
                              }
                            } else {
                              final (didAuth, error) = await authService
                                  .authenticate();
                              if (didAuth) {
                                cubit.toggleBiometric();
                              } else if (context.mounted && error != null) {
                                AppSnackbar.show(
                                  context,
                                  message: error.tr(),
                                  type: SnackBarType.error,
                                );
                              }
                            }
                          },
                        ),
                        SettingsTile(
                          icon: CupertinoIcons.lock,
                          title: 'settings.set_pin'.tr(),
                          trailing: state.settings.pinHash != null
                              ? Icon(
                                  Icons.check_circle,
                                  size: 18,
                                  color: AppColors.success,
                                )
                              : null,
                          onTap: () async {
                            final pin = await PinDialog.show(
                              context,
                              isSetup: true,
                            );
                            if (pin != null && context.mounted) {
                              final hash = getIt<AuthService>().hashPin(pin);
                              cubit.updateSetting(
                                (s) => s.copyWith(pinHash: hash),
                              );
                              AppSnackbar.show(
                                context,
                                message: 'settings.pin_set_success'.tr(),
                                type: SnackBarType.success,
                              );
                            }
                          },
                        ),
                      ],
                    ),

                    const SizedBox(height: AppDimens.xxl),

                    SettingsSection(
                      title: 'settings.about'.tr(),
                      children: [
                        SettingsTile(
                          icon: Icons.info_outline_rounded,
                          title: 'settings.version'.tr(),
                          trailing: Text(
                            '1.0.0',
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: context.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                        SettingsTile(
                          icon: Icons.help_outline_rounded,
                          title: 'settings.help_support'.tr(),
                          onTap: () => context.push('/settings/help'),
                        ),
                        SettingsTile(
                          icon: Icons.shield_outlined,
                          title: 'settings.privacy_policy'.tr(),
                          onTap: () => context.push('/settings/privacy'),
                        ),
                        SettingsTile(
                          icon: Icons.delete_forever_rounded,
                          title: 'settings.reset_data'.tr(),
                          onTap: () => _showResetDialog(context, cubit),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppDimens.huge),
                  ],
                ),
        );
      },
    );
  }

  String _formatTime(BuildContext context, int hour, int minute) {
    final time = TimeOfDay(hour: hour, minute: minute);
    return time.format(context);
  }

  Future<void> _pickTime(
    BuildContext context,
    SettingsCubit cubit,
    int currentHour,
    int currentMinute,
  ) async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: currentHour, minute: currentMinute),
    );

    if (time != null && context.mounted) {
      cubit.setReminderTime(time.hour, time.minute);
    }
  }

  Future<void> _pickStreakTime(
    BuildContext context,
    SettingsCubit cubit,
    int currentHour,
    int currentMinute,
  ) async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: currentHour, minute: currentMinute),
    );

    if (time != null && context.mounted) {
      cubit.setStreakAlertTime(time.hour, time.minute);
    }
  }

  Future<void> _showResetDialog(
    BuildContext context,
    SettingsCubit cubit,
  ) async {
    showAppDialog(
      context: context,
      isDestructive: true,
      title: 'settings.reset_title'.tr(),
      message: 'settings.reset_warning'.tr(),
      cancelLabel: 'cancel'.tr(),
      confirmLabel: 'confirm'.tr(),
      onConfirm: () async {
        await cubit.resetAllData();
        if (context.mounted) {
          context.go('/onboarding');
        }
      },
    );
  }
}
