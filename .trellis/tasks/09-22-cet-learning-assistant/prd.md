# Build Offline CET English Learning Assistant

## Goal

Turn the default Flutter template into a polished, local-first English learning assistant for CET-4 and CET-6 learners. The first release should make a learner's daily loop usable without an account or network: choose an exam level, complete a focused study session, practice exam-style questions, review mistakes, and see progress.

## Background and Confirmed Facts

- The repository is an untouched Flutter starter project with only `lib/main.dart` and the generated counter widget test.
- No backend, authentication, remote API, database, asset bundle, state-management package, or design system exists yet.
- The user asked for a rich interface, local-first delivery, broad coverage of common CET learning features, and a standardized Git commit after modifications.
- The app must remain usable with bundled/local content and should not require login or network access for the first release.

## Requirements

### R1. Learning home

- Show the current CET level, greeting, daily progress, streak, total mastered words, and a primary next-action card.
- Show daily goals for vocabulary, listening, reading, and exam practice with visible completion states.
- Show a compact weak-area summary and a recent learning timeline.

### R2. Vocabulary learning

- Provide a local word-card session with word, phonetic spelling, part of speech, Chinese meaning, example sentence, and a pronounce action affordance.
- Let the learner mark a word as mastered, uncertain, or unfamiliar; the session must advance and update progress.
- Provide a saved-word entry point and a visible review queue count.

### R3. Exam practice

- Support CET-4/CET-6 switching and question-type entry points for listening, reading, cloze, translation, and writing.
- Include a usable practice flow with question text, options, answer selection, submit/next behavior, immediate correctness feedback, and score/progress state.
- Show a mock-exam entry point with duration and section summaries, even if the first release uses a short local sample session.

### R4. Mistake review

- Show a local mistake list with question type, short prompt, error reason/status, and filtering or segmented views for all/unreviewed/mastered.
- Allow starting a focused retry session from a mistake item.

### R5. Progress and planning

- Show weekly activity, accuracy, study time, streak, and skill distribution using native Flutter visual elements.
- Let the learner view or adjust an exam target date and daily target from the local UI.
- Show a clear plan for today's learning, with completed and pending items.

### R6. Profile and local settings

- Provide a profile/settings area with CET level, theme mode, daily reminder preference, sound preference, and local data reset affordance.
- Use clear confirmation before destructive local reset behavior.

### R7. Navigation and responsive presentation

- Provide persistent bottom navigation for Home, Learn, Practice, Mistakes, and Profile.
- Preserve state while switching tabs during the session.
- Render without overflow on common phone widths and remain legible at larger widths.

### R8. Local-first constraints

- Use bundled sample content and in-memory/local app state only for this release.
- Do not introduce network calls, authentication, payment, cloud sync, or server assumptions.
- Keep domain data separated from presentation enough that a later local database or API can replace the source without redesigning the UI.

## Out of Scope for This Release

- Remote accounts, cloud synchronization, social ranking, subscriptions, payments, or advertisement SDKs.
- Downloading official copyrighted CET papers or audio from an external service.
- Full speech recognition, AI essay scoring, live pronunciation scoring, or adaptive algorithm training.
- A production-grade local database migration layer; persistence can be added after the interactive prototype proves the flows.

## Acceptance Criteria

- [ ] App opens to a branded CET learning dashboard instead of the Flutter counter template.
- [ ] All five bottom-navigation destinations are reachable and contain meaningful, visually differentiated content.
- [ ] Vocabulary cards can be advanced through at least three local mastery states and visibly update the session/progress UI.
- [ ] A practice question can be answered, submitted, marked correct/incorrect, and advanced locally.
- [ ] Mistake review exposes at least one local mistake and supports starting a retry action.
- [ ] Home, progress, practice, mistake, and profile/settings states are rendered from local model data rather than hard-coded widget-only counters.
- [ ] CET-4/CET-6 selection updates the visible level and relevant local learning labels.
- [ ] No network or login is required to exercise the primary flows.
- [ ] `flutter analyze` passes and widget tests cover app launch, navigation, and at least one learning interaction.
- [ ] Every implementation change is committed with a conventional commit message; unrelated generated/unrecognized files are not silently staged.

## Key Decisions

- Recommended first-release shape: a single Flutter application with a local repository/model layer and native Material 3 widgets, avoiding a dependency-heavy architecture until behavior is validated.
- Recommended visual direction: focused study cockpit with deep navy background, warm amber progress accents, crisp blue secondary actions, dense but calm cards, and high-contrast typography.
- Recommended content strategy: a small curated local dataset that demonstrates every flow honestly; label actions such as pronunciation or mock exam according to what is actually implemented.

## Risks and Deferred Items

- Without a local database, progress will be session-scoped until persistence is added. Keep repository boundaries ready for a later `shared_preferences` or SQLite implementation.
- Audio buttons can be represented as local interaction affordances in the first release; real bundled audio requires asset licensing and a playback decision.
- A truly complete CET content library is a content-production effort, not a UI task. The app should make the content source replaceable.

## Open Questions

None blocking for the first interactive local release.
