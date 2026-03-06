import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:life_log/domain/models/variable.dart';
import 'package:uuid/uuid.dart';
import 'package:life_log/domain/models/daily_entry.dart';
import 'package:life_log/domain/repositories/daily_entry_repository.dart';
import 'package:life_log/domain/repositories/variable_repository.dart';
import 'log_state.dart';

class LogCubit extends Cubit<LogState> {
  final DailyEntryRepository _entryRepo;
  final VariableRepository _variableRepo;
  static const _uuid = Uuid();

  LogCubit({
    required DailyEntryRepository entryRepository,
    required VariableRepository variableRepository,
    required DateTime date,
  }) : _entryRepo = entryRepository,
       _variableRepo = variableRepository,
       super(LogState(date: date));

  Future<void> load() async {
    emit(state.copyWith(status: LogStatus.loading));

    List<Variable>? variables;

    final varsResult = await _variableRepo.getActive();
    varsResult.fold(
      (f) => emit(
        state.copyWith(status: LogStatus.error, errorMessage: f.message),
      ),
      (v) => variables = v,
    );

    final entryResult = await _entryRepo.getByDate(state.date);
    final existing = entryResult.fold((_) => null, (e) => e);

    emit(
      state.copyWith(
        status: LogStatus.loaded,
        activeVariables: variables,
        values: existing?.values ?? {},
        notes: existing?.notes,
        isDirty: false,
      ),
    );
  }

  void updateValue(String variableId, dynamic value) {
    final updated = Map<String, dynamic>.from(state.values);
    updated[variableId] = value;
    emit(state.copyWith(values: updated, isDirty: true));
  }

  void updateNotes(String notes) {
    emit(state.copyWith(notes: notes.isEmpty ? null : notes, isDirty: true));
  }

  Future<bool> save() async {
    emit(state.copyWith(status: LogStatus.saving));

    final entry = DailyEntry(
      id: _uuid.v4(),
      date: state.date,
      values: state.values,
      notes: state.notes,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    final result = await _entryRepo.save(entry);

    return result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: LogStatus.error,
            errorMessage: failure.message,
          ),
        );
        return false;
      },
      (_) {
        emit(state.copyWith(status: LogStatus.saved, isDirty: false));
        return true;
      },
    );
  }
}
