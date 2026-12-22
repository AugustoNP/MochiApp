import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';
// used by the generated part for client-side uuid defaults.
import 'package:uuid/uuid.dart';

import '../../features/exercises/data/exercise_tables.dart';
import '../../features/exercises/data/seed_exercises.dart';
import '../../features/settings/data/settings_tables.dart';
import '../../features/settings/domain/app_settings.dart';
import '../../features/workout_log/data/workout_tables.dart';
import '../clock.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [Exercises, Workouts, WorkoutSections, Sets, AppSettingsTable],
)
class AppDatabase extends _$AppDatabase {
  /// pass [executor] in tests, e.g. an in-memory database; defaults to the on-device file.
  AppDatabase(this._now, [QueryExecutor? executor])
    : super(executor ?? _openConnection());

  final Clock _now;

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await _seed();
    },
    // sqlite ignores references() unless this is enabled on every connection.
    beforeOpen: (details) => customStatement('PRAGMA foreign_keys = ON'),
  );

  Future<void> _seed() {
    final now = _now();
    return batch((b) {
      b.insertAll(exercises, [
        for (final seed in seedExercises)
          ExercisesCompanion.insert(
            id: Value(seed.id),
            name: seed.name,
            isCustom: false,
            incrementKg: seed.incrementKg,
            targetReps: seed.targetReps,
            createdAt: now,
            updatedAt: now,
          ),
      ]);
      b.insert(
        appSettingsTable,
        AppSettingsTableCompanion.insert(
          id: const Value(1),
          unit: WeightUnit.kg,
          restSeconds: 90,
          updatedAt: now,
        ),
      );
    });
  }

  static QueryExecutor _openConnection() => driftDatabase(
    name: 'mochiapp',
    native: const DriftNativeOptions(
      databaseDirectory: getApplicationSupportDirectory,
    ),
  );
}
