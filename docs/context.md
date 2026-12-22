# context

survives /clear and compaction. keep it short and current.

## current task
building a simple flutter logger prototype, stage by stage (architecture.md §0; plan in decisions.md 2026-12-22). learner-led: the user designs, claude explains and drafts only after approval. the user reviews and commits after each stage.

## state
- docs updated for the prototype pivot (decisions.md 2026-12-22, architecture.md §0).
- packages/progression (double progression) is parked, not wired in: evaluate_session with 3 passing tests. note: a miss does not yet reset cleanSessionsAtCeiling as §4.2 says.
- no flutter app yet. everything is uncommitted.

## stages
0. docs (done)
1. scaffold: `flutter create` at repo root, android only; check it won't overwrite README.md or .gitignore; add drift after checking current versions and setup docs.
2. database: tables, exercise seed, repositories, app_settings row.
3. exercises: list, add custom, edit increment and target reps.
4. settings: kg/lb, rest seconds.
5. active workout: start, add exercise, prefill from suggestWeight, rest countdown, finish.
6. history: list, detail, edit and delete a set (tombstone).
7. tests after: suggestWeight, in-memory drift repositories, one smoke widget test.

## next step
stage 1: scaffold the flutter app.

## open questions
- store lb increments as exact kg (5 lb = 2.26796 kg) or round on input?
- domain coverage threshold (proposed 90%), coverage tool.
- licence (before first public release; check seed dataset licence).
- overshoot rule, deload severity, catalog delivery (bundled vs downloaded).
- whether `progression` stays its own feature.
- post-v1 stall responses and learned rep-range preference (in architecture.md section 9).
- how the shared types (weight, settings) are shared once a second package exists.
