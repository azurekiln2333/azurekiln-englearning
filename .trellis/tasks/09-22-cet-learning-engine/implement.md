# Implementation Plan

1. Read the archived first-release requirements and current frontend specs; confirm the current app/test baseline before edits.
2. Add persistence dependency and implement serializable user-state models, JSON codec, repository load/save, and deterministic review scheduler.
3. Extend `LearningController` with restore/save lifecycle, favorites, search/filter state, due-review queue, study events, and backup import/export commands.
4. Upgrade Home/Profile with real due-review counts, event-derived analytics, seven-day chart/calendar, and backup entry points.
5. Add vocabulary search and focused review flow while preserving the existing word-card interaction.
6. Add listening detail, translation workspace, and writing workspace with local completion/rubric state.
7. Add timed mini mock exam, answer sheet, submit confirmation, local result breakdown, and stored result history.
8. Add repository/controller tests for round-trip persistence, malformed backup fallback, review dates, search, event metrics, and mock scoring.
9. Add focused widget tests for search, listening/translation entry, and mock-exam result navigation.
10. Run direct SDK validation commands, review responsive layouts and semantics, then create conventional commits per coherent change.

## Validation

- `D:\ProgramFiles\flutter_ohos\bin\cache\dart-sdk\bin\dart.exe format lib test`
- `D:\ProgramFiles\flutter_ohos\bin\flutter.bat analyze`
- `D:\ProgramFiles\flutter_ohos\bin\flutter.bat test`
- Check backup JSON round trip and invalid input cases in tests.
- Check no product files outside the task scope are staged.

## Risk Points

- Persistence serialization must not make UI widgets aware of JSON field names.
- Date calculations must use a testable clock and compare local calendar dates consistently.
- Timed flows must dispose timers and avoid updating a disposed controller.
- Do not turn local rubric feedback into a misleading numerical exam score.
