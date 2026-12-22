import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

// row class renamed so it does not clash with the domain Exercise.
@DataClassName('ExerciseRow')
class Exercises extends Table {
  TextColumn get id => text().clientDefault(() => const Uuid().v4())();
  TextColumn get name => text().withLength(min: 1)();
  BoolColumn get isCustom => boolean()();
  RealColumn get incrementKg => real()();
  IntColumn get targetReps => integer()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  // catalog rows are retired, never deleted, because logs reference them forever.
  DateTimeColumn get deprecatedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
