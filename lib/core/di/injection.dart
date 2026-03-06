import 'package:get_it/get_it.dart';
import 'package:life_log/core/router/app_router.dart';
import 'package:life_log/core/database/app_database.dart';
import 'package:life_log/core/database/daos/variable_dao.dart';
import 'package:life_log/core/database/daos/daily_entry_dao.dart';
import 'package:life_log/core/database/daos/app_settings_dao.dart';
import 'package:life_log/data/repositories/variable_repository_impl.dart';
import 'package:life_log/data/repositories/daily_entry_repository_impl.dart';
import 'package:life_log/data/repositories/settings_repository_impl.dart';
import 'package:life_log/domain/repositories/variable_repository.dart';
import 'package:life_log/domain/repositories/daily_entry_repository.dart';
import 'package:life_log/domain/repositories/settings_repository.dart';
import 'package:life_log/features/settings/cubit/settings_cubit.dart';
import 'package:life_log/features/variables/cubit/variables_cubit.dart';
import 'package:life_log/core/services/auth_service.dart';
import 'package:life_log/core/services/notification_service.dart';
import 'package:life_log/core/services/export_service.dart';
import 'package:life_log/features/auth/cubit/app_lock_cubit.dart';
import 'package:life_log/features/export/cubit/export_cubit.dart';
import 'package:life_log/domain/engine/insights_engine.dart';

final getIt = GetIt.instance;

Future<void> initDependencies() async {
  // ─── Database ──────────────────────────────────────
  final db = AppDatabase();
  getIt.registerSingleton<AppDatabase>(db);

  // ─── DAOs ──────────────────────────────────────────
  getIt.registerSingleton<VariableDao>(VariableDao(db));
  getIt.registerSingleton<DailyEntryDao>(DailyEntryDao(db));
  getIt.registerSingleton<AppSettingsDao>(AppSettingsDao(db));

  // ─── Repositories ──────────────────────────────────
  getIt.registerLazySingleton<VariableRepository>(
    () => VariableRepositoryImpl(getIt<VariableDao>()),
  );
  getIt.registerLazySingleton<DailyEntryRepository>(
    () => DailyEntryRepositoryImpl(getIt<DailyEntryDao>()),
  );
  getIt.registerLazySingleton<SettingsRepository>(
    () => SettingsRepositoryImpl(getIt<AppSettingsDao>()),
  );

  // ─── Services ──────────────────────────────────────
  getIt.registerLazySingleton<AuthService>(() => AuthService());
  getIt.registerLazySingleton<NotificationService>(() => NotificationService());
  getIt.registerLazySingleton<ExportService>(
    () => ExportService(
      entryRepository: getIt<DailyEntryRepository>(),
      variableRepository: getIt<VariableRepository>(),
    ),
  );
  getIt.registerLazySingleton<InsightsEngine>(() => const InsightsEngine());

  // ─── Cubits / Blocs ────────────────────────────────
  getIt.registerLazySingleton<SettingsCubit>(
    () => SettingsCubit(
      settingsRepository: getIt<SettingsRepository>(),
      notificationService: getIt<NotificationService>(),
      database: getIt<AppDatabase>(),
    )..load(),
  );
  getIt.registerLazySingleton<VariablesCubit>(
    () => VariablesCubit(repository: getIt<VariableRepository>()),
  );
  getIt.registerLazySingleton<AppLockCubit>(
    () => AppLockCubit(
      authService: getIt<AuthService>(),
      settingsRepo: getIt<SettingsRepository>(),
    ),
  );
  getIt.registerFactory<ExportCubit>(
    () => ExportCubit(
      exportService: getIt<ExportService>(),
      settingsRepo: getIt<SettingsRepository>(),
    ),
  );

  // ─── Initialize Services ────────────────────────────
  await getIt<NotificationService>().initialize(
    onTap: (payload) {
      if (payload == NotificationService.payloadLog ||
          payload == NotificationService.payloadStreak) {
        appRouter.push('/log');
      }
    },
  );

  // ─── Initialize DB data ────────────────────────────
  await getIt<SettingsRepository>().initialize();
  await getIt<VariableRepository>().seedDefaults();
}
