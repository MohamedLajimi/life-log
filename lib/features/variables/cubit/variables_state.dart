import 'package:equatable/equatable.dart';
import 'package:life_log/domain/models/variable.dart';

enum VariablesListStatus { initial, loading, loaded, error }

enum VariablesActionStatus { idle, error }

enum VariableFilterMode { all, defaultOnly, customOnly }

class VariablesState extends Equatable {
  final VariablesListStatus listStatus;
  final VariablesActionStatus actionStatus;
  final List<Variable> allVariables;
  final String searchQuery;
  final VariableType? typeFilter;
  final VariableFilterMode filterMode;
  final String? listError;
  final String? actionError;

  const VariablesState({
    this.listStatus = VariablesListStatus.initial,
    this.actionStatus = VariablesActionStatus.idle,
    this.allVariables = const [],
    this.searchQuery = '',
    this.typeFilter,
    this.filterMode = VariableFilterMode.all,
    this.listError,
    this.actionError,
  });

  int get activeCount => allVariables.where((v) => v.isActive).length;

  List<Variable> get filteredVariables {
    return allVariables.where((variable) {
      if (filterMode == VariableFilterMode.defaultOnly && !variable.isDefault) {
        return false;
      }
      if (filterMode == VariableFilterMode.customOnly && variable.isDefault) {
        return false;
      }
      if (typeFilter != null && variable.type != typeFilter) return false;
      if (searchQuery.isNotEmpty) {
        final query = searchQuery.trim().toLowerCase();
        if (!variable.displayName.toLowerCase().contains(query)) return false;
      }
      return true;
    }).toList();
  }

  bool get canReorder =>
      searchQuery.isEmpty &&
      typeFilter == null &&
      filterMode == VariableFilterMode.all;

  VariablesState copyWith({
    VariablesListStatus? listStatus,
    VariablesActionStatus? actionStatus,
    List<Variable>? allVariables,
    String? searchQuery,
    VariableType? Function()? typeFilter,
    VariableFilterMode? filterMode,
    String? listError,
    bool clearListError = false,
    String? actionError,
    bool clearActionError = false,
  }) {
    return VariablesState(
      listStatus: listStatus ?? this.listStatus,
      actionStatus: actionStatus ?? this.actionStatus,
      allVariables: allVariables ?? this.allVariables,
      searchQuery: searchQuery ?? this.searchQuery,
      typeFilter: typeFilter != null ? typeFilter() : this.typeFilter,
      filterMode: filterMode ?? this.filterMode,
      listError: clearListError ? null : (listError ?? this.listError),
      actionError: clearActionError ? null : (actionError ?? this.actionError),
    );
  }

  @override
  List<Object?> get props => [
    listStatus,
    actionStatus,
    allVariables,
    searchQuery,
    typeFilter,
    filterMode,
    listError,
    actionError,
  ];
}
