# context

survives /clear and compaction. keep it short and current.

## current task
building a simple flutter logger prototype, stage by stage (architecture.md §0; plan in decisions.md 2026-12-22). learner-led: the user designs, claude explains and drafts only after approval. the user reviews and commits after each stage.

## state
- docs updated for the prototype pivot (decisions.md 2026-12-22, architecture.md §0).
- packages/progression (double progression) is parked, not wired in: evaluate_session with 3 passing tests. note: a miss does not yet reset cleanSessionsAtCeiling as §4.2 says.
- flutter app scaffolded at repo root (android only, app id io.github.augustonp.mochiapp). lib/main.dart is still the counter demo. debug apk builds; no device or emulator set up yet.
- deps: drift 2.36, drift_flutter 0.3.1, uuid 4.7, path_provider 2.1.6; dev: drift_dev 2.36, build_runner 2.15.1. build_runner and path_provider sit one minor behind latest because flutter 3.44.6 pins meta; a `flutter upgrade` would lift them.

## stages
0. docs (done)
1. scaffold (done): root .gitignore got flutter's template block because flutter create skips an existing .gitignore.
2. database (done): drift tables per feature in `<feature>/data/`, `core/database/app_database.dart` lists them all (core importing feature tables is unavoidable with one drift database). onCreate seeds 16 exercises with fixed uuids (`exercises/data/seed_exercises.dart`) and the settings row (kg, 90 s); beforeOpen enables foreign keys. domain entities + repository interfaces for exercises and settings, drift implementations in data/. ids via drift clientDefault (uuid v4), not an injected generator as architecture §5.4 says; time is injected via `core/clock.dart`. `app_database.g.dart` is committed; rerun `dart run build_runner build` after any table change. the generated part only sees app_database.dart's imports, hence its uuid import. sets.reps and weight_kg are non-null; may change in stage 5 (schema unreleased, so no migration needed, just reinstall).
3. exercises: list, add custom, edit increment and target reps.
4. settings: kg/lb, rest seconds.
5. active workout: start, add exercise, prefill from suggestWeight, rest countdown, finish.
6. history: list, detail, edit and delete a set (tombstone).
7. tests after: suggestWeight, in-memory drift repositories, one smoke widget test.

## next step
stage 3: exercise list screen; open the database and wire repositories in main.dart (composition root).

## open questions
- store lb increments as exact kg (5 lb = 2.26796 kg) or round on input?
- domain coverage threshold (proposed 90%), coverage tool.
- licence (before first public release; check seed dataset licence).
- overshoot rule, deload severity, catalog delivery (bundled vs downloaded).
- whether `progression` stays its own feature.
- post-v1 stall responses and learned rep-range preference (in architecture.md section 9).
- how the shared types (weight, settings) are shared once a second package exists.
