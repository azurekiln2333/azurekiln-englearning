# Expand Local CET Learning Engine

## Goal

Evolve the first Englishly prototype from a session-only showcase into a useful offline study tool. A learner should be able to keep progress after restarting, find and save content, receive a review queue based on memory state, complete richer skill practice, run a timed mini mock exam, and understand progress from actual local activity records.

## Background and Confirmed Facts

- The current app has a working five-tab Material 3 shell, local bundled words/questions/mistakes, a `LearningController`, and passing Flutter tests.
- Current progress is session-scoped; the app explicitly tells users that real audio and a complete content library are deferred.
- Current feature gaps are persistence, search, review scheduling, complete listening/writing/translation flows, timed exams, historical analytics, and data backup.
- The repository has no backend or remote content contract. The next release must remain offline-first.

## Requirements

### R1. Durable local study state

- Persist exam level, settings, word mastery, favorites, practice results, mistakes, study events, daily target, and target date locally.
- Restore the state before the first screen is usable; if stored data is missing or malformed, fall back to bundled defaults without crashing.
- Keep persistence behind a repository boundary so the UI does not depend on a storage package's API.

### R2. Vocabulary discovery and spaced review

- Add a vocabulary search surface with case-insensitive English/Chinese filtering, mastery filters, and favorite-only filtering.
- Let the learner favorite/unfavorite a word and open a focused review session from search results or the review queue.
- Schedule the next review from a small deterministic local spaced-review rule using mastery and review count; show due, upcoming, and mastered counts.
- Expose a daily review queue on Home and a clear empty state when all due words are complete.

### R3. Real listening practice

- Add a listening detail flow with a local sentence, transcript visibility toggle, Chinese hint toggle, blank/focus phrase, and replay affordance.
- Track whether the learner completed the sentence and whether the phrase was understood; update the local study event stream.
- Be explicit when bundled audio is unavailable; the text-first flow must still be useful offline.

### R4. Translation and writing practice

- Add a translation workspace with prompt, editable answer field, keyword hints, reference answer reveal, self-rating, and saved-expression action.
- Add a writing workspace with topic, planning checklist, useful expressions, timed writing state, self-review rubric, and local draft retention for the current session.
- Provide honest local rubric feedback (coverage, structure, grammar checks selected by the learner) rather than claiming AI scoring.

### R5. Timed mini mock exam

- Add a mock exam flow with a section list, countdown, question navigation, answer sheet, submit confirmation, and result breakdown.
- Store the result locally with total score, per-section score, duration, and weak sections.
- Support resume within the current session and a clear reset/start-over action.

### R6. Historical analytics and calendar

- Record learning events with date, category, duration, count, and outcome.
- Show a seven-day activity chart, study minutes, accuracy trend, completed review count, and a simple calendar heatmap or day grid.
- Ensure displayed metrics are derived from the same local event data used by Home and Profile.

### R7. Backup and content portability

- Provide a local export action that produces a versioned JSON backup of user state and makes it copyable from the UI.
- Provide a local import surface for pasted JSON, validate the version/shape, preview the impact, and require confirmation before replacing current state.
- Never send backup contents to a network service.

### R8. UX quality and accessibility

- Preserve the five primary tabs and existing visual language while adding focused flows as routes or bottom sheets.
- Keep primary actions reachable on narrow phone widths and make loading, empty, error, completed, and reset states explicit.
- Use semantic labels, visible focus/selection state, and text that accurately describes offline limitations.

## Out of Scope for This Release

- Server accounts, cloud sync, online leaderboards, advertisements, payments, or remote AI calls.
- Licensed official paper/audio downloads or speech recognition.
- Claiming that local rubric checks equal a human or AI examiner score.
- Multi-device merge conflict resolution; import replaces the current local user state after confirmation.

## Acceptance Criteria

- [ ] Closing and reopening the app restores level, a changed word mastery, a favorite, and at least one study metric.
- [ ] Vocabulary search filters by English/Chinese text and mastery/favorite state, and can open review.
- [ ] The Home review queue changes when a word is rated and provides an empty state after due items are completed.
- [ ] Listening, translation, and writing flows each have an actionable local completion path and honest offline copy.
- [ ] A mini mock exam supports countdown, answer sheet, submit confirmation, and a locally displayed result breakdown.
- [ ] Analytics and calendar values change from recorded local study events instead of static placeholder values.
- [ ] Export produces versioned JSON; import rejects malformed/unsupported data and requires confirmation for valid data.
- [ ] Existing navigation, CET level switching, vocabulary rating, mistake review, `flutter analyze`, and all tests continue to pass.
- [ ] New behavior is covered by controller/repository tests and focused widget tests for persistence/search/mock-exam entry.
- [ ] Each coherent implementation change is committed with a conventional commit, and unrelated initialization files remain unstaged.

## Key Decisions

- Use `shared_preferences` as the first persistence adapter for a versioned JSON state envelope; keep it behind `LearningRepository` so SQLite can replace it later.
- Use deterministic interval review (for example 1/3/7/14 days with mastery adjustments) rather than pretending to ship a trained adaptive model.
- Use local modal/page flows and native Flutter controls before introducing a routing or state-management package.
- Keep the content source bundled and small in this release, but make user state and content contracts separate.

## Risks and Deferred Items

- Shared preferences are appropriate for a prototype-sized state envelope, not an unlimited question bank. Add size checks and document SQLite as the next migration.
- JSON import is powerful and can overwrite progress; preview plus explicit confirmation is mandatory.
- A timer requires lifecycle handling. Pause/resume semantics must be explicit when the app is backgrounded or the route is left.

## Open Questions

None blocking for the recommended implementation scope.
