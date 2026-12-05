<!-- TRELLIS:START -->
# Trellis Instructions

These instructions are for AI assistants working in this project.

This project is managed by Trellis. The working knowledge you need lives under `.trellis/`:

- `.trellis/workflow.md` — development phases, when to create tasks, skill routing
- `.trellis/spec/` — package- and layer-scoped coding guidelines (read before writing code in a given layer)
- `.trellis/workspace/` — per-developer journals and session traces
- `.trellis/tasks/` — active and archived tasks (PRDs, research, jsonl context)

If a Trellis command is available on your platform (e.g. `/trellis:finish-work`, `/trellis:continue`), prefer it over manual steps. Not every platform exposes every command.

If you're using Codex or another agent-capable tool, additional project-scoped helpers may live in:
- `.agents/skills/` — reusable Trellis skills
- `.codex/agents/` — optional custom subagents

Managed by Trellis. Edits outside this block are preserved; edits inside may be overwritten by a future `trellis update`.

<!-- TRELLIS:END -->

# QFLI cloud workspace and Git rules

These repository rules preserve the QFLI workspace policy in fresh clones.
They override historical task notes and skill examples that request local validation.

## Cloud-only execution

- Run builds, tests, analyzers, dependency resolution, package installs, SDK setup, and artifact generation only on GitHub-hosted Actions runners.
- Do not run Flutter, Dart, Gradle, CMake, Ninja, Xcode, Hvigor, or package-manager commands that create outputs on this PC.
- Do not download or extract build artifacts, installers, SDKs, dependencies, or caches into the checkout.
- Limit local work to source/text edits, Git metadata, read-only inventory/hash inspection, and Herdr coordination.
- Store portable Trellis tasks, specs, research, journals, and project policies in Git. Ignore runtime sessions, caches, generated build outputs, machine-specific configuration, and secrets.
- Keep signing certificates, provisioning profiles, passwords, tokens, and private overrides out of this public repository. Public CI artifacts must be unsigned or debug-signed; production signing belongs in the private release service.
- Run validation and packaging through GitHub Actions and record immutable commit IDs, run IDs, job conclusions, and signing limitations in Trellis.

## GitHub integration and branch rules

- Use GitHub as the sole fetch and push remote for the migrated checkout. Verify both URLs when auditing a clone.
- Integrate code and workflow changes through a branch and pull request. Merge only after every required PR check succeeds.
- Documentation and durable Trellis-record-only changes may be pushed directly to `main` when the repository owner authorizes it.
- Keep `main` as the sole retained branch after integration. Confirm no open PRs and successful Actions for the final `main` revision before declaring migration complete.
- Treat GitHub `main` as the integration source. Inspect branch, worktree, and concurrent-agent changes before any merge or cleanup.
- Preserve other agents' edits and coordinate shared ownership through Herdr. Do not delete the old checkout, shared workspaces, or WSL distributions without the owning coordinator's decision.
- Complete each logical change with its own commit and push. Inspect `git status` first and stage only the assigned files.
- Use Conventional Commits (`type(scope): subject`), an English imperative subject, and a first line of at most 72 characters. Do not add AI signatures, `Co-Authored-By`, or `Generated with` to commits or PR descriptions.
- Track every pushed CI run with `gh run list` and `gh run view --log-failed`. Fix failed jobs before reporting completion; include the commit SHA, run ID, and result.
- After merging, remove the merged local and remote branch. Archive an obsolete unmerged branch with a pushed `archive/<branch>` tag before removing that branch.
- Keep temporary worktrees, repository copies, and temporary files under `E:/MyNewProjects/Temp/<repository>-<purpose>-<YYYYMMDD>`.
- After validation and integration into `main`, move temporary material to `E:/MyNewProjects/Temp/ARecyclerBin/`. Move worktrees with `git worktree move`. Do not delete files; the user empties the recycler.

## Scope and communication

- Change only the requested behavior and assigned files. Preserve existing screens, controls, exports, filters, and other features.
- If a fix requires a separate behavior change in shared code, report the affected pages and behavior and obtain authorization before making that change.
- Apply the same scope boundary to delegated agents. Revert their out-of-scope edits without discarding other agents' work.
- Lead reports with the conclusion, then cite file locations, command output, commit SHAs, or CI runs. State facts and data coverage directly.

## Trellis and Herdr

- Track Trellis `.version`, `.developer`, scripts, specs, tasks, research, journals, and portable Claude/Codex/Pi configuration. Keep `.runtime`, session pointers, transcripts, caches, and secrets ignored.
- The canonical checkout is `E:/MyNewProjects/AppProjects/azurekiln-englearning`; GitHub repository `azurekiln2333/azurekiln-englearning` is the integration source.
- Use Codex `gpt-6-astra` with `ultra` or `xhigh` reasoning for coordination. Use four Pi workers on `newapi/gpt-6.1-sol` with `max` thinking and a Pi watchdog on `newapi/deepseek-v4.1-flash`.
- Give each worker its repository, ownership, goal, acceptance criteria, cloud-only policy, and scope rules.
- On a Pi disconnect, rate limit, or the 100-turn limit, preserve its assignment, send `/new`, restore the requested model/thinking, and reassign the complete unfinished task.
- After three fresh-session retries for concurrency or 429 errors, switch the affected Pi to `newapi/deepseek-v4.1-flash`. Restore `newapi/gpt-6.1-sol` for its next task.
- The watchdog monitors session limits and actual error stops, and sends `continue` to a stopped coordinator. It preserves productive work.
- Use PowerShell for Herdr slash commands, or set `MSYS_NO_PATHCONV=1` in Git Bash.


