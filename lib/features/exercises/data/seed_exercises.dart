/// a catalog exercise shipped with the app.
class SeedExercise {
  const SeedExercise(this.id, this.name, this.incrementKg, this.targetReps);

  final String id;
  final String name;
  final double incrementKg;
  final int targetReps;
}

// ids are fixed so every install shares them; never change or reuse one.
const seedExercises = [
  SeedExercise('cc811961-383a-46cf-8d7a-3cd4260c136f', 'Bench Press', 2.5, 8),
  SeedExercise('c16b8a12-919b-48fd-a1a1-42696b9d4b43', 'Back Squat', 2.5, 8),
  SeedExercise('dc42f61a-2922-414a-b182-67daa53a7cf5', 'Deadlift', 2.5, 8),
  SeedExercise(
    '271bd9a7-458f-499d-b96b-ff5f85bfd696',
    'Overhead Press',
    2.5,
    8,
  ),
  SeedExercise('0681a643-d928-413c-b4b7-ae6be50e217d', 'Barbell Row', 2.5, 8),
  SeedExercise(
    '0730ffff-ec03-466f-9fb6-70f6483ccf1c',
    'Romanian Deadlift',
    2.5,
    8,
  ),
  SeedExercise('8d65d069-2245-43b8-b952-6a2c7250ef6c', 'Barbell Curl', 2.5, 10),
  SeedExercise(
    '7eb1cd4e-000a-4258-8c4d-a6849b105a40',
    'Incline Dumbbell Press',
    2,
    10,
  ),
  SeedExercise('89ed3608-5c70-4014-ba8a-e24dd43f881c', 'Lateral Raise', 2, 12),
  SeedExercise('8e2b6ddf-1427-4775-b2bc-17bd3e4b1f3e', 'Lat Pulldown', 5, 10),
  SeedExercise(
    'f5671c9a-14f8-48b6-a9ef-3002d0904e2f',
    'Seated Cable Row',
    5,
    10,
  ),
  SeedExercise('2f3f6dc5-df20-4a38-a929-3ae4e0f3bd87', 'Leg Press', 5, 10),
  SeedExercise('4aa1cf4c-a03f-4385-b46a-c1d27ce09853', 'Leg Curl', 5, 12),
  SeedExercise('2d6eddca-056d-4696-a227-9da1cd1ab49c', 'Leg Extension', 5, 12),
  SeedExercise(
    '3244e6f4-9bd3-4210-b940-03cf8034ae3d',
    'Triceps Pushdown',
    5,
    12,
  ),
  SeedExercise('63239fef-3edb-41cc-b87f-5fa0b676ea9d', 'Calf Raise', 5, 12),
];
