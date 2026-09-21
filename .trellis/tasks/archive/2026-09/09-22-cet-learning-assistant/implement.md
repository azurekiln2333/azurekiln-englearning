# Implementation Plan

1. Read Flutter frontend specs and shared thinking guides; record the change boundary before source edits.
2. Replace the counter template with the local CET domain models, sample repository, controller, theme, and root navigation.
3. Build the Home dashboard with daily tasks, progress indicators, weak-area summary, and recent activity.
4. Build Learn with interactive vocabulary cards, mastery rating actions, session progress, and saved-word/review affordances.
5. Build Practice with question-type cards, local question session, answer feedback, and mock-exam summary.
6. Build Mistakes with filters, mistake cards, retry actions, and a review status update.
7. Build Profile with level selection, target/date controls, preference toggles, and reset confirmation.
8. Replace the generated counter test with widget tests for launch, navigation, CET level switching, and a local learning action.
9. Run `dart format lib test`, `flutter analyze`, and `flutter test`; fix all findings.
10. Run the full Trellis quality check against all affected frontend files, then create a conventional commit for the task changes only.

## Validation

- `dart format lib test`
- `flutter analyze`
- `flutter test`
- `flutter run -d windows` or an available Flutter device for visual smoke checking

## Risk Points

- Dense dashboard layouts can overflow on narrow phones; validate with `MediaQuery`/`LayoutBuilder` and widget tests where practical.
- Updating derived progress in multiple widgets can drift; calculate it in the controller from the source collections.
- Keep generated platform files and unrelated untracked Trellis setup files out of implementation commits.
