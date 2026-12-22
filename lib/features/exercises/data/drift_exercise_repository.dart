import 'package:drift/drift.dart';

import '../../../core/clock.dart';
import '../../../core/database/app_database.dart';
import '../domain/exercise.dart';
import '../domain/exercise_repository.dart';

class DriftExerciseRepository implements ExerciseRepository {
  DriftExerciseRepository(this._db, this._now);

  final AppDatabase _db;
  final Clock _now;

  @override
  Stream<List<Exercise>> watchActive() {
    final query = _db.select(_db.exercises)
      ..where((e) => e.deprecatedAt.isNull())
      ..orderBy([(e) => OrderingTerm.asc(e.name.lower())]);
    return query.watch().map((rows) => rows.map(_toDomain).toList());
  }

  @override
  Future<Exercise> addCustom({
    required String name,
    required double incrementKg,
    required int targetReps,
  }) async {
    final now = _now();
    final row = await _db
        .into(_db.exercises)
        .insertReturning(
          ExercisesCompanion.insert(
            name: name,
            isCustom: true,
            incrementKg: incrementKg,
            targetReps: targetReps,
            createdAt: now,
            updatedAt: now,
          ),
        );
    return _toDomain(row);
  }

  @override
  Future<void> update(Exercise exercise) async {
    final changed =
        await (_db.update(
          _db.exercises,
        )..where((e) => e.id.equals(exercise.id))).write(
          ExercisesCompanion(
            name: Value(exercise.name),
            incrementKg: Value(exercise.incrementKg),
            targetReps: Value(exercise.targetReps),
            updatedAt: Value(_now()),
          ),
        );
    if (changed == 0) {
      throw StateError('no exercise with id ${exercise.id}');
    }
  }

  Exercise _toDomain(ExerciseRow row) => Exercise(
    id: row.id,
    name: row.name,
    isCustom: row.isCustom,
    incrementKg: row.incrementKg,
    targetReps: row.targetReps,
  );
}
