/// an exercise the user can log; weights are in kg.
class Exercise {
  const Exercise({
    required this.id,
    required this.name,
    required this.isCustom,
    required this.incrementKg,
    required this.targetReps,
  });

  final String id;
  final String name;
  final bool isCustom;
  final double incrementKg;
  final int targetReps;
}
