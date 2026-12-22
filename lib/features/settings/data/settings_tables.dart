import 'package:drift/drift.dart';

import '../domain/app_settings.dart';

/// single-row table; the row with [id] 1 is written when the database is created.
@DataClassName('AppSettingsRow')
class AppSettingsTable extends Table {
  @override
  String get tableName => 'app_settings';

  IntColumn get id => integer()();
  TextColumn get unit => textEnum<WeightUnit>()();
  IntColumn get restSeconds => integer()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
