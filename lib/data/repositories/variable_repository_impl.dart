import 'package:drift/drift.dart';
import 'package:fpdart/fpdart.dart';
import 'package:life_log/core/database/app_database.dart';
import 'package:life_log/core/database/daos/variable_dao.dart';
import 'package:life_log/core/error/failures.dart';
import 'package:life_log/core/error/result.dart';
import 'package:life_log/core/utils/default_variables.dart';
import 'package:life_log/data/mappers/variable_mapper.dart';
import 'package:life_log/domain/models/variable.dart' as domain;
import 'package:life_log/domain/repositories/variable_repository.dart';

class VariableRepositoryImpl implements VariableRepository {
  final VariableDao _dao;

  VariableRepositoryImpl(this._dao);

  @override
  Future<Result<List<domain.Variable>>> getAll() async {
    try {
      final rows = await _dao.getAll();
      return right(VariableMapper.toDomainList(rows));
    } catch (_) {
      return left(const DatabaseFailure('errors.load_variables_failed'));
    }
  }

  @override
  Future<Result<List<domain.Variable>>> getActive() async {
    try {
      final rows = await _dao.getActive();
      return right(VariableMapper.toDomainList(rows));
    } catch (_) {
      return left(const DatabaseFailure('errors.load_active_variables_failed'));
    }
  }

  @override
  Future<Result<domain.Variable>> getById(String id) async {
    try {
      final row = await _dao.getById(id);
      if (row == null) {
        return left(const DatabaseFailure('errors.variable_not_found'));
      }
      return right(VariableMapper.toDomain(row));
    } catch (_) {
      return left(const DatabaseFailure('errors.load_variable_failed'));
    }
  }

  @override
  Future<Result<domain.Variable>> create(domain.Variable variable) async {
    try {
      await _dao.insertVariable(VariableMapper.toCompanion(variable));
      return right(variable);
    } catch (_) {
      return left(const DatabaseFailure('errors.create_variable_failed'));
    }
  }

  @override
  Future<Result<domain.Variable>> update(domain.Variable variable) async {
    try {
      await _dao.updateVariable(VariableMapper.toCompanion(variable));
      return right(variable);
    } catch (_) {
      return left(const DatabaseFailure('errors.update_variable_failed'));
    }
  }

  @override
  Future<Result<void>> delete(String id) async {
    try {
      await _dao.deleteById(id);
      return right(null);
    } catch (_) {
      return left(const DatabaseFailure('errors.delete_variable_failed'));
    }
  }

  @override
  Future<Result<void>> reorder(List<String> orderedIds) async {
    try {
      final idToOrder = <String, int>{};
      for (var i = 0; i < orderedIds.length; i++) {
        idToOrder[orderedIds[i]] = (i + 1) * 100;
      }
      await _dao.updateSortOrders(idToOrder);
      return right(null);
    } catch (_) {
      return left(const DatabaseFailure('errors.reorder_variables_failed'));
    }
  }

  @override
  Future<Result<domain.Variable>> toggleActive(String id) async {
    try {
      final row = await _dao.getById(id);
      if (row == null) {
        return left(const DatabaseFailure('errors.variable_not_found'));
      }
      final companion = TrackedVariablesCompanion(
        id: Value(id),
        isActive: Value(!row.isActive),
        updatedAt: Value(DateTime.now()),
      );
      await _dao.updateVariable(companion);
      final updated = await _dao.getById(id);
      return right(VariableMapper.toDomain(updated!));
    } catch (_) {
      return left(const DatabaseFailure('errors.toggle_variable_failed'));
    }
  }

  @override
  Stream<List<domain.Variable>> watchActive() {
    return _dao.watchActive().map(VariableMapper.toDomainList);
  }

  @override
  Future<void> seedDefaults() async {
    final existing = await _dao.getAll();
    if (existing.isNotEmpty) return;

    final companions = defaultVariables
        .map(VariableMapper.toCompanion)
        .toList();
    await _dao.insertAll(companions);
  }
}
