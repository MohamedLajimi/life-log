import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:life_log/core/theme/app_theme.dart';
import 'package:life_log/core/router/app_router.dart';
import 'package:life_log/core/di/injection.dart';
import 'package:life_log/core/widgets/app_lock_wrapper.dart';
import 'package:life_log/features/auth/cubit/app_lock_cubit.dart';
import 'package:life_log/features/settings/cubit/settings_cubit.dart';
import 'package:life_log/features/settings/cubit/settings_state.dart';

class LifeLogApp extends StatelessWidget {
  const LifeLogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: getIt<AppLockCubit>()),
        BlocProvider.value(value: getIt<SettingsCubit>()),
      ],
      child: BlocBuilder<SettingsCubit, SettingsState>(
        buildWhen: (p, c) => p.settings.themeMode != c.settings.themeMode,
        builder: (context, state) {
          final mode = switch (state.settings.themeMode) {
            'light' => ThemeMode.light,
            'dark' => ThemeMode.dark,
            _ => ThemeMode.system,
          };

          return GestureDetector(
            onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
            child: MaterialApp.router(
              title: 'LifeLog',
              debugShowCheckedModeBanner: false,
              theme: AppTheme.light,
              darkTheme: AppTheme.dark,
              themeMode: mode,
              localizationsDelegates: context.localizationDelegates,
              supportedLocales: context.supportedLocales,
              locale: context.locale,
              routerConfig: appRouter,
              builder: (context, child) {
                return AppLockWrapper(child: child!);
              },
            ),
          );
        },
      ),
    );
  }
}
