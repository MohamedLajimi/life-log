import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables.dart';

part 'variable_dao.g.dart';

@DriftAccessor(tables: [TrackedVariables])
class VariableDao extends DatabaseAccessor<AppDatabase>
    with _$VariableDaoMixin {
  VariableDao(super.db);

  Future<List<TrackedVariable>> getAll() {
    return (select(
      trackedVariables,
    )..orderBy([(t) => OrderingTerm.asc(t.sortOrder)])).get();
  }

  Future<List<TrackedVariable>> getActive() {
    return (select(trackedVariables)
          ..where((t) => t.isActive.equals(true))
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();
  }

  Stream<List<TrackedVariable>> watchActive() {
    return (select(trackedVariables)
          ..where((t) => t.isActive.equals(true))
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .watch();
  }

  Future<TrackedVariable?> getById(String id) {
    return (select(
      trackedVariables,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<void> insertVariable(TrackedVariablesCompanion variable) {
    return into(trackedVariables).insert(variable);
  }

  Future<void> insertAll(List<TrackedVariablesCompanion> vars) {
    return batch((b) => b.insertAll(trackedVariables, vars));
  }

  Future<bool> updateVariable(TrackedVariablesCompanion variable) {
    return (update(trackedVariables)
          ..where((t) => t.id.equals(variable.id.value)))
        .write(variable)
        .then((rows) => rows > 0);
  }

  Future<int> deleteById(String id) {
    return (delete(trackedVariables)..where((t) => t.id.equals(id))).go();
  }

  Future<void> updateSortOrders(Map<String, int> idToOrder) async {
    await batch((b) {
      for (final entry in idToOrder.entries) {
        b.update(
          trackedVariables,
          TrackedVariablesCompanion(
            sortOrder: Value(entry.value),
            updatedAt: Value(DateTime.now()),
          ),
          where: (t) => t.id.equals(entry.key),
        );
      }
    });
  }

  Future<int> countVariables() async {
    final query = selectOnly(trackedVariables)
      ..addColumns([trackedVariables.id.count()]);
    final result = await query.getSingle();
    return result.read(trackedVariables.id.count()) ?? 0;
  }
}
