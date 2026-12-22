import 'package:progression/progression.dart';
import 'package:test/test.dart';

void main() {
  group('evaluateSession, clean session below the ceiling', () {
    test('raises target reps by one and changes nothing else', () {
      const settings = Settings(repCeiling: 12);
      const before = ProgressionState(
        weight: 60,
        targetReps: 8,
        cleanSessionsAtCeiling: 0,
        missStreak: 0,
      );
      const session = [
        WorkingSet(reps: 8, weight: 60),
        WorkingSet(reps: 8, weight: 60),
      ];

      final after = evaluateSession(settings, before, session);

      expect(
        after,
        const ProgressionState(
          weight: 60,
          targetReps: 9,
          cleanSessionsAtCeiling: 0,
          missStreak: 0,
        ),
      );
    });
  });

  group('evaluateSession, clean session at the ceiling', () {
    test('counts one clean session and keeps target and weight', () {
      const settings = Settings(repCeiling: 12);
      const before = ProgressionState(
        weight: 60,
        targetReps: 12,
        cleanSessionsAtCeiling: 0,
        missStreak: 0,
      );
      const session = [
        WorkingSet(reps: 12, weight: 60),
        WorkingSet(reps: 12, weight: 60),
      ];

      final after = evaluateSession(settings, before, session);

      expect(
        after,
        const ProgressionState(
          weight: 60,
          targetReps: 12,
          cleanSessionsAtCeiling: 1,
          missStreak: 0,
        ),
      );
    });
  });

  group('evaluateSession, session that misses the target', () {
    test('holds the target and extends the miss streak', () {
      const settings = Settings(repCeiling: 12);
      const before = ProgressionState(
        weight: 60,
        targetReps: 8,
        cleanSessionsAtCeiling: 0,
        missStreak: 0,
      );
      const session = [
        WorkingSet(reps: 8, weight: 60),
        WorkingSet(reps: 7, weight: 60),
      ];

      final after = evaluateSession(settings, before, session);

      expect(
        after,
        const ProgressionState(
          weight: 60,
          targetReps: 8,
          cleanSessionsAtCeiling: 0,
          missStreak: 1,
        ),
      );
    });
  });
}
