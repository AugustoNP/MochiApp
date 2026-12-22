import 'exercise.dart';

abstract interface class ExerciseRepository {
  /// exercises that are not deprecated, sorted by name.
  Stream<List<Exercise>> watchActive();

  Future<Exercise> addCustom({
    required String name,
    required double incrementKg,
    required int targetReps,
  });

  /// saves name, increment and target reps; throws [StateError] if the id is unknown.
  Future<void> update(Exercise exercise);
}
