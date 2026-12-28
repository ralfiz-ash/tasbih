import 'package:drift/drift.dart';

import '../time/local_date.dart';

/// Stores a [LocalDate] as `YYYY-MM-DD`, which sorts chronologically.
class LocalDateConverter extends TypeConverter<LocalDate, String> {
  const LocalDateConverter();

  @override
  LocalDate fromSql(String fromDb) => LocalDate.parse(fromDb);

  @override
  String toSql(LocalDate value) => value.toString();
}
