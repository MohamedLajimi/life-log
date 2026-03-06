import 'package:easy_localization/easy_localization.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

enum VariableType {
  scale5,
  scale10,
  number,
  boolean_,
  duration,
  note;

  String get displayName => switch (this) {
    VariableType.scale5 => 'variables.scale_5'.tr(),
    VariableType.scale10 => 'variables.scale_10'.tr(),
    VariableType.number => 'variables.number'.tr(),
    VariableType.boolean_ => 'variables.boolean'.tr(),
    VariableType.duration => 'variables.duration'.tr(),
    VariableType.note => 'variables.note'.tr(),
  };

  IconData get icon => switch (this) {
    VariableType.scale5 => Icons.linear_scale_rounded,
    VariableType.scale10 => Icons.linear_scale_rounded,
    VariableType.number => Icons.numbers_rounded,
    VariableType.boolean_ => Icons.check_circle_outline_rounded,
    VariableType.duration => Icons.timer_outlined,
    VariableType.note => Icons.notes_rounded,
  };

  static VariableType fromString(String value) => switch (value) {
    'scale5' => VariableType.scale5,
    'scale10' => VariableType.scale10,
    'number' => VariableType.number,
    'boolean' => VariableType.boolean_,
    'duration' => VariableType.duration,
    'note' => VariableType.note,
    _ => VariableType.scale5,
  };

  String toDbString() => switch (this) {
    VariableType.scale5 => 'scale5',
    VariableType.scale10 => 'scale10',
    VariableType.number => 'number',
    VariableType.boolean_ => 'boolean',
    VariableType.duration => 'duration',
    VariableType.note => 'note',
  };
}

class Variable extends Equatable {
  final String id;
  final String name;
  final VariableType type;
  final String icon;
  final int color;
  final int sortOrder;
  final bool isDefault;
  final bool isActive;
  final double? minValue;
  final double? maxValue;
  final double? goalValue;
  final DateTime createdAt;
  final DateTime updatedAt;

  String get displayName => isDefault ? name.tr() : name;

  const Variable({
    required this.id,
    required this.name,
    required this.type,
    required this.icon,
    required this.color,
    required this.sortOrder,
    required this.isDefault,
    required this.isActive,
    this.minValue,
    this.maxValue,
    this.goalValue,
    required this.createdAt,
    required this.updatedAt,
  });

  Variable copyWith({
    String? id,
    String? name,
    VariableType? type,
    String? icon,
    int? color,
    int? sortOrder,
    bool? isDefault,
    bool? isActive,
    double? minValue,
    double? maxValue,
    double? goalValue,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Variable(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      sortOrder: sortOrder ?? this.sortOrder,
      isDefault: isDefault ?? this.isDefault,
      isActive: isActive ?? this.isActive,
      minValue: minValue ?? this.minValue,
      maxValue: maxValue ?? this.maxValue,
      goalValue: goalValue ?? this.goalValue,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    type,
    icon,
    color,
    sortOrder,
    isDefault,
    isActive,
    minValue,
    maxValue,
    goalValue,
    createdAt,
    updatedAt,
  ];
}
