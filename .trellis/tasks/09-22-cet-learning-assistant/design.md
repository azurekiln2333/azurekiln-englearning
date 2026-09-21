# Technical Design

## Architecture

Use a small feature-oriented Flutter structure without third-party state management for the first release:

```text
lib/
  main.dart                 # app bootstrap and theme
  models/                   # local learning records
  data/                     # bundled sample repository and session state
  screens/                  # tab-level pages and focused flows
  widgets/                  # reusable cards, progress, chips, navigation
```

The current starter is a single file, so the first implementation may begin with a small number of focused files and extract repeated UI pieces immediately. Avoid creating an abstraction layer that has no second consumer.

## State and Data Flow

- `LearningRepository` owns bundled words, practice questions, mistakes, daily tasks, and profile settings.
- A lightweight `ChangeNotifier`-style app controller owns the current CET level, selected tab, word session state, practice answer state, and derived progress.
- Screens read from the controller and dispatch intent-like methods such as `rateWord`, `selectAnswer`, `submitAnswer`, `setExamLevel`, and `setDailyGoal`.
- The repository API should keep content shape independent from widgets so a later persistence implementation can replace it.

## Navigation

Use a root `Scaffold` with `IndexedStack` and `NavigationBar` for the five primary destinations. Keep tab state alive while switching destinations. Focused word/practice interactions can use a local nested state or modal route, but they should not require external navigation packages.

## Visual System

- Material 3 with a custom `ColorScheme` based on navy, cobalt, amber, mint, and coral status colors.
- Use 8px or 12px radii, consistent 16px page padding, and explicit minimum heights for buttons/cards.
- Prefer native icons and semantic labels. Use text labels with icons for primary commands and familiar icons for compact tools.
- Build responsive content with `LayoutBuilder`, `Wrap`, flexible rows, and bounded cards so phone widths do not overflow.

## Content and Interaction Contracts

- A word has: spelling, phonetic, part of speech, meaning, example, level, familiarity.
- A question has: type, prompt, options, correct index, explanation, level.
- A mistake has: question reference, type, prompt, reason, review status.
- A daily task has: category, title, target, completed count, icon.

## Compatibility and Rollback

- Keep dependencies at the Flutter SDK plus existing `cupertino_icons` unless a required capability cannot be implemented with SDK widgets.
- Do not modify platform folders for this UI-only release.
- If the split structure causes build issues, the rollback point is the last passing commit; preserve model/repository files and reduce only presentation composition.
