import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:life_log/domain/models/variable.dart';
import 'package:life_log/domain/repositories/variable_repository.dart';
import 'variables_state.dart';

class VariablesCubit extends Cubit<VariablesState> {
  final VariableRepository _repository;

  VariablesCubit({required VariableRepository repository})
    : _repository = repository,
      super(const VariablesState());

  Future<void> load() async {
    emit(
      const VariablesState().copyWith(listStatus: VariablesListStatus.loading),
    );
    await refresh();
  }

  Future<void> refresh() async {
    final result = await _repository.getAll();
    result.fold(
      (failure) => emit(
        state.copyWith(
          listStatus: VariablesListStatus.error,
          listError: failure.message,
        ),
      ),
      (variables) => emit(
        state.copyWith(
          listStatus: VariablesListStatus.loaded,
          allVariables: variables,
          clearListError: true,
        ),
      ),
    );
  }

  void setSearchQuery(String query) => emit(state.copyWith(searchQuery: query));

  void setTypeFilter(VariableType? type) =>
      emit(state.copyWith(typeFilter: () => type));

  void setFilterMode(VariableFilterMode mode) =>
      emit(state.copyWith(filterMode: mode));

  Future<void> toggleVariableActive(String id) async {
    final result = await _repository.toggleActive(id);
    result.fold(
      (f) => emit(
        state.copyWith(
          actionStatus: VariablesActionStatus.error,
          actionError: f.message,
        ),
      ),
      (_) => refresh(),
    );
  }

  Future<void> deleteVariable(String id) async {
    final result = await _repository.delete(id);
    result.fold(
      (f) => emit(
        state.copyWith(
          actionStatus: VariablesActionStatus.error,
          actionError: f.message,
        ),
      ),
      (_) async {
        await refresh();
        emit(state.copyWith(actionStatus: VariablesActionStatus.idle));
      },
    );
  }

  Future<void> reorderVariables(List<String> orderedIds) async {
    final result = await _repository.reorder(orderedIds);
    result.fold(
      (f) => emit(
        state.copyWith(
          actionStatus: VariablesActionStatus.error,
          actionError: f.message,
        ),
      ),
      (_) => refresh(),
    );
  }
}
