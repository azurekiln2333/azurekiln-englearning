# Technical Design

## Architecture

Extend the existing feature-oriented Flutter structure:

```text
lib/
  models/                  # content, user state, review/event/result records
  data/                    # bundled content and persistence adapter
  state/                   # LearningController and review/mock-exam transitions
  screens/                 # tabs plus focused study flows
  widgets/                 # cards, filters, charts, answer sheets
```

Keep the current `LearningController` as the presentation-facing state owner. Add a serializable `LearningSnapshot` and a repository adapter rather than letting screens call `SharedPreferences` directly.

## Persistence Contract

Persist one versioned JSON envelope under a single preference key:

```json
{
  "version": 1,
  "level": "cet4",
  "settings": {"reminders": true, "sound": true, "dailyTarget": 30},
  "words": {"sustainable": {"mastery": "uncertain", "favorite": true, "reviewCount": 1, "nextReview": "2026-09-25"}},
  "mistakes": {},
  "events": [{"date": "2026-09-22", "kind": "word", "count": 1, "minutes": 3, "score": 1}],
  "mockResults": []
}
```

Load behavior: missing key uses defaults; invalid JSON or unsupported version returns defaults and exposes a non-blocking recovery message. Save behavior: update the in-memory controller first, then serialize and persist; UI commands must not silently discard persistence errors.

## Review Flow

`VocabularyProgress` owns mastery, favorite, review count, last reviewed date, and next review date. `ReviewScheduler` is a pure function:

```text
rate(word, mastery, now) -> VocabularyProgress
```

The controller derives due words from `nextReview <= today`, exposes counts, and records one study event per completed rating session. Tests should freeze `now` by injecting a clock/function rather than depending on the wall clock.

## Practice Flows

- Listening uses a local `ListeningExercise` with sentence, translation, focus phrase, and transcript state.
- Translation uses a draft string and a self-rating enum; the reference answer stays in the model and is revealed by intent.
- Writing uses a session draft and rubric booleans; no network call or hidden score is implied.
- Mock exam uses a `MockExamSession` with section/question index, selected answers, remaining seconds, and a submitted result. The timer owns only countdown state; score calculation is pure.

## Analytics

All charts and summaries consume `StudyEvent` projections. Do not maintain separate counters in Home/Profile. A missing event list produces a zero/empty state, not invented history.

## Import and Export

- `BackupCodec.encode(snapshot)` emits a versioned, human-readable JSON string.
- `BackupCodec.decode(raw)` returns a typed snapshot or a validation error with a user-safe message.
- Import is a two-step command: decode/preview, then confirm/replace. Never mutate state during preview.

## Compatibility and Rollback

- Add the smallest dependency needed for persistence and keep the adapter isolated.
- Do not modify platform folders unless the selected persistence plugin requires a generated platform change.
- If persistence integration blocks the build, retain the in-memory adapter behind the same repository interface and disable only durable restore, not the study flows.
