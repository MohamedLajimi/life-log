import 'package:life_log/core/error/result.dart';
import 'package:life_log/domain/models/app_settings.dart';

abstract class SettingsRepository {
  Future<Result<AppSettings>> get();

  Future<Result<AppSettings>> update(AppSettings settings);

  Stream<AppSettings> watch();

  Future<void> initialize();
}
