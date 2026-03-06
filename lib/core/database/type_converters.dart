import 'dart:convert';
import 'package:drift/drift.dart';

class MapTypeConverter extends TypeConverter<Map<String, dynamic>, String> {
  const MapTypeConverter();

  @override
  Map<String, dynamic> fromSql(String fromDb) {
    final decoded = jsonDecode(fromDb);
    return Map<String, dynamic>.from(decoded as Map);
  }

  @override
  String toSql(Map<String, dynamic> value) {
    return jsonEncode(value);
  }
}
