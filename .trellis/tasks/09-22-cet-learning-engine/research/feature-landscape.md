# Second-Phase CET Feature Research

## Market-Pattern Coverage

Common exam-learning products compete on content breadth, daily plans, vocabulary review, mock exams, error books, audio practice, writing templates, progress charts, and reminders. Englishly already has the shell and a small local sample; the highest-value gap is that its state is not durable and its metrics are not connected to a history.

## Differentiation Direction

The product can be better through coherence rather than sheer screen count:

- Every completed word/question/listening session emits one local study event.
- The same event stream powers Home progress, Profile charts, calendar heatmap, weekly report, and the next-day plan.
- The review queue explains why an item is due and lets the learner change the rating instead of treating memory as a binary favorite.
- Content remains useful without network access, while importable versioned content/backup packs make the small built-in dataset expandable.
- Writing and translation are honest self-review tools with reusable expressions, not fake AI grades.

## Feature Priority for This Task

### Must ship

- Persistence and recovery
- Search/favorite/filter
- Deterministic spaced review
- Event-backed analytics/calendar
- Listening detail flow
- Translation and writing local workspaces
- Timed mini mock exam and result history
- Versioned export/import

### Later candidates

- Bundled audio licensing and playback speed
- SQLite migration for large content packs
- User-created/imported content editor
- Optional on-device speech recognition
- Optional remote AI assistant behind explicit opt-in

## Product Safety Boundary

The app should call itself offline/local-first and label any feature that is a simulation, self-rating, or bundled sample. It must not imply official CET scoring, live audio availability, or AI evaluation until the corresponding assets/service and validation exist.
