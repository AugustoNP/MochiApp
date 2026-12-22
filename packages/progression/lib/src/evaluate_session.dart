import 'progression_state.dart';
import 'settings.dart';
import 'working_set.dart';

ProgressionState evaluateSession(
  Settings settings,
  ProgressionState state,
  List<WorkingSet> session,
) {
  final missed = session.any((set) => set.reps < state.targetReps);

  if (missed) {
    return ProgressionState(
      weight: state.weight,
      targetReps: state.targetReps,
      cleanSessionsAtCeiling: state.cleanSessionsAtCeiling,
      missStreak: state.missStreak + 1,
    );
  }

  if (state.targetReps >= settings.repCeiling) {
    return ProgressionState(
      weight: state.weight,
      targetReps: state.targetReps,
      cleanSessionsAtCeiling: state.cleanSessionsAtCeiling + 1,
      missStreak: state.missStreak,
    );
  }

  return ProgressionState(
    weight: state.weight,
    targetReps: state.targetReps + 1,
    cleanSessionsAtCeiling: state.cleanSessionsAtCeiling,
    missStreak: state.missStreak,
  );
}
