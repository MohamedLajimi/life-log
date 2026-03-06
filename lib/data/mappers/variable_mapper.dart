import 'package:drift/drift.dart';
import 'package:life_log/core/database/app_database.dart';
import 'package:life_log/domain/models/variable.dart' as domain;

class VariableMapper {
  static domain.Variable toDomain(TrackedVariable row) {
    return domain.Variable(
      id: row.id,
      name: row.name,
      type: domain.VariableType.fromString(row.type),
      icon: row.icon,
      color: row.color,
      sortOrder: row.sortOrder,
      isDefault: row.isDefault,
      isActive: row.isActive,
      minValue: row.minValue,
      maxValue: row.maxValue,
      goalValue: row.goalValue,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
  }

  static TrackedVariablesCompanion toCompanion(domain.Variable variable) {
    return TrackedVariablesCompanion(
      id: Value(variable.id),
      name: Value(variable.name),
      type: Value(variable.type.toDbString()),
      icon: Value(variable.icon),
      color: Value(variable.color),
      sortOrder: Value(variable.sortOrder),
      isDefault: Value(variable.isDefault),
      isActive: Value(variable.isActive),
      minValue: Value(variable.minValue),
      maxValue: Value(variable.maxValue),
      goalValue: Value(variable.goalValue),
      createdAt: Value(variable.createdAt),
      updatedAt: Value(variable.updatedAt),
    );
  }

  static List<domain.Variable> toDomainList(List<TrackedVariable> rows) {
    return rows.map(toDomain).toList();
  }
}
