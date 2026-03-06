// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'variable_dao.dart';

// ignore_for_file: type=lint
mixin _$VariableDaoMixin on DatabaseAccessor<AppDatabase> {
  $TrackedVariablesTable get trackedVariables =>
      attachedDatabase.trackedVariables;
  VariableDaoManager get managers => VariableDaoManager(this);
}

class VariableDaoManager {
  final _$VariableDaoMixin _db;
  VariableDaoManager(this._db);
  $$TrackedVariablesTableTableManager get trackedVariables =>
      $$TrackedVariablesTableTableManager(
        _db.attachedDatabase,
        _db.trackedVariables,
      );
}
