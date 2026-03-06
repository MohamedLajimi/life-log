import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:life_log/core/services/export_service.dart';
import 'package:life_log/domain/repositories/settings_repository.dart';
import 'export_state.dart';

class ExportCubit extends Cubit<ExportState> {
  final ExportService _exportService;
  final SettingsRepository _settingsRepo;

  static const int maxRetainedFiles = 10;

  ExportCubit({
    required ExportService exportService,
    required SettingsRepository settingsRepo,
  }) : _exportService = exportService,
       _settingsRepo = settingsRepo,
       super(const ExportState());

  Future<void> loadFiles() async {
    emit(state.copyWith(status: ExportStatus.loading, clearError: true));
    try {
      final files = await _exportService.getExportedFiles();
      final settingsResult = await _settingsRepo.get();
      final lastExport = settingsResult.fold(
        (_) => state.lastExportDate,
        (s) => s.lastExportDate,
      );
      emit(
        state.copyWith(
          status: ExportStatus.loaded,
          files: files,
          lastExportDate: lastExport,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: ExportStatus.error,
          errorMessage: 'export.load_error',
        ),
      );
    }
  }

  Future<bool> export() async {
    if (!state.canExport) return false;

    emit(state.copyWith(status: ExportStatus.exporting, clearError: true));
    try {
      final path = await _exportService.exportToCsv();

      if (path.isEmpty) {
        emit(
          state.copyWith(
            status: ExportStatus.loaded,
            errorMessage: 'settings.export_empty',
          ),
        );
        return false;
      }

      await _exportService.enforceMaxRetention(maxRetainedFiles);

      final now = DateTime.now();
      await _updateLastExportDate(now);

      final files = await _exportService.getExportedFiles();
      emit(
        state.copyWith(
          status: ExportStatus.loaded,
          files: files,
          lastExportDate: now,
        ),
      );
      return true;
    } catch (_) {
      emit(
        state.copyWith(
          status: ExportStatus.loaded,
          errorMessage: 'export.export_failed',
        ),
      );
      return false;
    }
  }

  Future<void> shareFile(String path) async {
    try {
      await _exportService.shareFile(path);
    } catch (_) {
      emit(state.copyWith(errorMessage: 'export.share_error'));
    }
  }

  Future<void> deleteFile(String path) async {
    try {
      await _exportService.deleteExport(path);
      final files = await _exportService.getExportedFiles();

      DateTime? lastExport = state.lastExportDate;
      if (files.isEmpty) {
        lastExport = null;
        await _clearLastExportDate();
      }

      emit(
        state.copyWith(
          files: files,
          lastExportDate: lastExport,
          clearLastExportDate: files.isEmpty,
        ),
      );
    } catch (_) {
      emit(state.copyWith(errorMessage: 'export.delete_error'));
    }
  }

  Future<void> _updateLastExportDate(DateTime date) async {
    final settingsResult = await _settingsRepo.get();
    await settingsResult.fold(
      (_) async {},
      (settings) =>
          _settingsRepo.update(settings.copyWith(lastExportDate: date)),
    );
  }

  Future<void> _clearLastExportDate() async {
    final settingsResult = await _settingsRepo.get();
    await settingsResult.fold(
      (_) async {},
      (settings) =>
          _settingsRepo.update(settings.copyWith(clearLastExportDate: true)),
    );
  }
}
