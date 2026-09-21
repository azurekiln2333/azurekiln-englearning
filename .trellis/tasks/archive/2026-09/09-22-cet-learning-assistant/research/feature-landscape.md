# Local CET Learning Assistant Feature Landscape

## Purpose

This is a product-scope research note for a local-first prototype, not a claim that every commercial app exposes identical behavior.

## Common Feature Patterns Worth Covering

Most mature English exam-learning products organize around four loops:

1. Daily plan: a short queue makes the next action obvious and supports streaks, goals, reminders, and study-time tracking.
2. Content practice: vocabulary, listening, reading, cloze, translation, and writing each need different content presentation and feedback.
3. Error correction: mistakes need a dedicated queue, reason/status filters, and a retry path rather than being buried in history.
4. Exam readiness: mock exams, timing, section scores, weak-area analysis, and a target date turn isolated exercises into CET preparation.

## Differentiation Opportunities for This Prototype

- One home surface connects the daily queue to the exact next action, instead of displaying only static metrics.
- Mastery labels distinguish mastered, uncertain, and unfamiliar vocabulary; this is more useful than a binary favorite flag for a local prototype.
- The practice result keeps the explanation beside correctness feedback, which shortens the learn-from-error loop.
- The app can expose the same progress model across words, questions, and daily tasks so users can understand why a metric changed.
- Offline-first data makes the primary flow available in classrooms, commutes, and poor-network situations.
- CET-4/CET-6 can be switched from the profile surface and reflected across the dashboard rather than forcing a separate app or onboarding flow.

## First-Release Boundary

The first release should demonstrate the product loop with a curated local dataset and real interaction state. It should not pretend to be a full official question bank, real speech scorer, or AI writing grader. Those require content licensing, audio assets, model/service choices, and a persistence strategy that are separate product decisions.

## Later Expansion Candidates

- SQLite or shared-preferences persistence with migration/versioning.
- Bundled audio and playback speed/segment controls.
- Spaced-repetition scheduling based on review history.
- Importable question packs and offline content updates.
- Timed full mock exams and section-level reports.
- Writing template library, self-evaluation rubric, and optional AI scoring service.
