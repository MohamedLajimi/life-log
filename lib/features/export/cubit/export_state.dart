import 'package:equatable/equatable.dart';
import 'package:life_log/core/services/export_service.dart';

enum ExportStatus { initial, loading, exporting, loaded, error }

class ExportState extends Equatable {
  final ExportStatus status;
  final List<ExportedFile> files;
  final DateTime? lastExportDate;
  final String? errorMessage;

  const ExportState({
    this.status = ExportStatus.initial,
    this.files = const [],
    this.lastExportDate,
    this.errorMessage,
  });

  bool get canExport {
    if (lastExportDate == null) return true;
    return DateTime.now().difference(lastExportDate!).inDays >= 7;
  }

  int get daysUntilNextExport {
    if (canExport) return 0;
    final daysSince = DateTime.now().difference(lastExportDate!).inDays;
    return (7 - daysSince).clamp(1, 7);
  }

  ExportState copyWith({
    ExportStatus? status,
    List<ExportedFile>? files,
    DateTime? lastExportDate,
    String? errorMessage,
    bool clearError = false,
    bool clearLastExportDate = false,
  }) {
    return ExportState(
      status: status ?? this.status,
      files: files ?? this.files,
      lastExportDate: clearLastExportDate
          ? null
          : (lastExportDate ?? this.lastExportDate),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [status, files, lastExportDate, errorMessage];
}
