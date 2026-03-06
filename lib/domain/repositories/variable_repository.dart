import 'package:life_log/core/error/result.dart';
import 'package:life_log/domain/models/variable.dart';

abstract class VariableRepository {
  Future<Result<List<Variable>>> getAll();

  Future<Result<List<Variable>>> getActive();

  Future<Result<Variable>> getById(String id);

  Future<Result<Variable>> create(Variable variable);

  Future<Result<Variable>> update(Variable variable);

  Future<Result<void>> delete(String id);

  Future<Result<void>> reorder(List<String> orderedIds);

  Future<Result<Variable>> toggleActive(String id);

  Stream<List<Variable>> watchActive();

  Future<void> seedDefaults();
}
