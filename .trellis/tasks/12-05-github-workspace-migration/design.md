# Design

GitHub is the only remote. Preserve the existing 11-commit history; rename master to main and publish it as the initial baseline, then integrate previously uncommitted source/configuration and cloud workflows through a migration PR. Review and sanitize every publishable file before pushing. Keep a local preservation snapshot outside both checkouts.

The change boundary is repository tracking, signing configuration, CI, durable project rules and migration evidence. Application UI and behavior are preserved. Existing uncommitted application work is captured as supplied. No unrelated refactors.

Official platform builds use GitHub-hosted runners and a pinned Flutter version compatible with the existing Dart SDK constraint. Signing follows QFLI: public CI uses unsigned/debug packages; production certificates remain in the private release service. Never copy secrets into this repository.

Four Pi responsibilities: CI workflows; signing sanitization and certificate policy; ignore rules and project policy; source/Trellis completeness audit. Main owns commits, repository creation, PRs, CI follow-up, cloning and final comparisons.
