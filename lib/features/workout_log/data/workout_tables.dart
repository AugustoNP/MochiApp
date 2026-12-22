import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../exercises/data/exercise_tables.dart';

// log rows are tombstoned with deleted_at, never deleted, so sync can replicate deletions later.

@DataClassName('WorkoutRow')
class Workouts extends Table {
  TextColumn get id => text().clientDefault(() => const Uuid().v4())();
  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn get finishedAt => dateTime().nullable()();
  TextColumn get note => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// one exercise within a workout.
@DataClassName('WorkoutSectionRow')
class WorkoutSections extends Table {
  TextColumn get id => text().clientDefault(() => const Uuid().v4())();
  TextColumn get workoutId => text().references(Workouts, #id)();
  TextColumn get exerciseId => text().references(Exercises, #id)();
  IntColumn get position => integer()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

// row class renamed because Set clashes with dart:core.
@DataClassName('SetRow')
class Sets extends Table {
  TextColumn get id => text().clientDefault(() => const Uuid().v4())();
  TextColumn get workoutSectionId => text().references(WorkoutSections, #id)();
  IntColumn get setOrder => integer()();
  IntColumn get reps => integer()();
  RealColumn get weightKg => real()();
  DateTimeColumn get completedAt => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
