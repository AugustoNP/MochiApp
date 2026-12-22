/// derived progression state for one exercise; weight is in kg.
class ProgressionState {
  const ProgressionState({
    required this.weight,
    required this.targetReps,
    required this.cleanSessionsAtCeiling,
    required this.missStreak,
  });

  final double weight;
  final int targetReps;
  final int cleanSessionsAtCeiling;
  final int missStreak;

  @override
  bool operator ==(Object other) =>
      other is ProgressionState &&
      other.weight == weight &&
      other.targetReps == targetReps &&
      other.cleanSessionsAtCeiling == cleanSessionsAtCeiling &&
      other.missStreak == missStreak;

  @override
  int get hashCode =>
      Object.hash(weight, targetReps, cleanSessionsAtCeiling, missStreak);

  @override
  String toString() =>
      'ProgressionState(weight: $weight, targetReps: $targetReps, '
      'cleanSessionsAtCeiling: $cleanSessionsAtCeiling, missStreak: $missStreak)';
}
