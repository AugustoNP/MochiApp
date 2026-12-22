enum WeightUnit { kg, lb }

/// app-wide preferences; weights are always stored in kg, [unit] only affects display.
class AppSettings {
  const AppSettings({required this.unit, required this.restSeconds});

  final WeightUnit unit;
  final int restSeconds;
}
