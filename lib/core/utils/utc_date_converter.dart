import 'package:json_annotation/json_annotation.dart';

/// Writes timestamps as UTC ISO-8601 (`…Z`) so native readers never have to
/// guess a time zone. Reads both UTC and older offset-less local values,
/// returning local time so the app always works in one zone.
class UtcDateTimeConverter implements JsonConverter<DateTime, String> {
  const UtcDateTimeConverter();

  @override
  DateTime fromJson(String json) => DateTime.parse(json).toLocal();

  @override
  String toJson(DateTime date) => date.toUtc().toIso8601String();
}
