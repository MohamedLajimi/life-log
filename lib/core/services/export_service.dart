import 'dart:io';

import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import 'package:life_log/domain/models/daily_entry.dart';
import 'package:life_log/domain/models/variable.dart';
import 'package:life_log/domain/repositories/daily_entry_repository.dart';
import 'package:life_log/domain/repositories/variable_repository.dart';

class ExportService {
  final DailyEntryRepository _entryRepo;
  final VariableRepository _variableRepo;

  ExportService({
    required DailyEntryRepository entryRepository,
    required VariableRepository variableRepository,
  }) : _entryRepo = entryRepository,
       _variableRepo = variableRepository;

  Future<Directory> get _exportDir async {
    final appDir = await getApplicationDocumentsDirectory();
    final dir = Directory('${appDir.path}/life_log_exports');
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    return dir;
  }

  Future<String> exportToCsv() async {
    final variablesResult = await _variableRepo.getAll();
    final variables = variablesResult.fold((_) => <Variable>[], (v) => v);

    final entriesResult = await _entryRepo.getRange(
      DateTime(2020, 1, 1),
      DateTime.now().add(const Duration(days: 1)),
    );
    final entries = entriesResult.fold((_) => <DailyEntry>[], (e) => e);

    if (entries.isEmpty) return '';

    entries.sort((a, b) => a.date.compareTo(b.date));

    final buffer = StringBuffer();

    final headers = ['Date', ...variables.map((v) => v.name), 'Notes'];
    buffer.writeln(headers.map(_escapeCsv).join(','));

    for (final entry in entries) {
      final row = <String>[
        DateFormat('yyyy-MM-dd').format(entry.date),
        ...variables.map((v) {
          final val = entry.values[v.id];
          return val?.toString() ?? '';
        }),
        entry.notes ?? '',
      ];
      buffer.writeln(row.map(_escapeCsv).join(','));
    }

    // Write to file
    final dir = await _exportDir;
    final timestamp = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final file = File('${dir.path}/lifelog_$timestamp.csv');
    await file.writeAsString(buffer.toString());

    return file.path;
  }

  Future<void> enforceMaxRetention(int maxFiles) async {
    final files = await getExportedFiles();
    if (files.length > maxFiles) {
      for (final old in files.sublist(maxFiles)) {
        await deleteExport(old.path);
      }
    }
  }

  Future<void> shareFile(String filePath) async {
    await SharePlus.instance.share(ShareParams(files: [XFile(filePath)]));
  }

  Future<List<ExportedFile>> getExportedFiles() async {
    final dir = await _exportDir;
    if (!await dir.exists()) return [];

    final files = await dir
        .list()
        .where((entity) => entity is File && entity.path.endsWith('.csv'))
        .map((entity) => entity as File)
        .toList();

    final exportedFiles = <ExportedFile>[];
    for (final file in files) {
      final stat = await file.stat();
      exportedFiles.add(
        ExportedFile(
          path: file.path,
          name: file.uri.pathSegments.last,
          size: stat.size,
          createdAt: stat.modified,
        ),
      );
    }

    exportedFiles.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return exportedFiles;
  }

  Future<void> deleteExport(String filePath) async {
    final file = File(filePath);
    if (await file.exists()) {
      await file.delete();
    }
  }

  String _escapeCsv(String field) {
    if (field.contains(',') || field.contains('\n') || field.contains('"')) {
      return '"${field.replaceAll('"', '""')}"';
    }
    return field;
  }
}

class ExportedFile {
  final String path;
  final String name;
  final int size;
  final DateTime createdAt;

  const ExportedFile({
    required this.path,
    required this.name,
    required this.size,
    required this.createdAt,
  });

  String get formattedSize {
    if (size < 1024) return '$size B';
    if (size < 1024 * 1024) return '${(size / 1024).toStringAsFixed(1)} KB';
    return '${(size / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
}
