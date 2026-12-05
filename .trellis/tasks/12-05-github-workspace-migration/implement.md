# Execution

1. Audit repository history, tracked/untracked/ignored files, Trellis version, platform integrations, target directory, reference rules and Herdr agents.
2. Record source preservation inventory and backup local signing configuration outside the repository.
3. Configure tracking and cloud-only policy; sanitize signing configuration; implement Actions verification and platform packaging.
4. Create public GitHub repository, push historical main baseline, commit each logical change to a migration branch and push, open PR, resolve GitHub Actions failures, merge only after all PR checks succeed.
5. Pull merged main into the old checkout; clone into the empty new directory; compare commits, Git trees and normalized file hashes; audit excluded files and worktrees.
6. Start the new Herdr coordinator, four workers and watchdog; send concrete handoff. Record evidence and finish task; push documentation; verify final main checks and three-way agreement.

Validation is exclusively GitHub Actions. Local operations are source/text review, metadata/hash comparison, Git and Herdr coordination.
