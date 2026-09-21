# Englishly

Englishly is a local-first Flutter CET-4/CET-6 learning assistant. It is designed as a focused daily study cockpit: the learner can continue a plan, review vocabulary, practice exam-style questions, revisit mistakes, and inspect progress without an account or network connection.

## Included in the first local release

- Home dashboard with daily progress, streak, goals, skill bars, and learning timeline
- CET-4 / CET-6 switching with level-specific bundled vocabulary and practice questions
- Vocabulary cards with phonetics, examples, pronunciation affordance, and three mastery actions
- Listening, reading, cloze, translation, and writing practice entry points
- Interactive local practice question with answer feedback and explanation
- Mistake review with all / pending / reviewed filters and review actions
- Study profile with exam target, daily target, reminders, sound preference, statistics, and reset confirmation
- Responsive Material 3 UI with no backend, login, or network requirement

## Run and verify

```bash
flutter pub get
dart format lib test
flutter analyze
flutter test
flutter run
```

The current content is intentionally a small curated local dataset for validating the product loop. Real audio packs, a complete official question bank, persistence, spaced repetition, and optional AI writing feedback are planned follow-up capabilities.
