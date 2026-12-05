# Cloud delivery and workspace migration

## Execution boundary

Run all analysis, dependency setup, tests, compilation, and packaging on GitHub-hosted Actions runners. Local source editing, Git operations, text/metadata/hash inspection, and Herdr coordination are allowed. AGENTS.md overrides older task and skill examples suggesting local validation.

## Versioned inputs

Preserve application source and every platform launcher/resource tree. Track Gradle wrapper bootstrap inputs, Trellis version and developer identity, durable tasks/research/specs/journals, and portable agent integration files. Exclude build outputs, SDK/dependency caches, machine paths, signing credentials, raw transcripts, and session pointers.

## Migration acceptance

1. Audit history and all tracked, untracked, and ignored paths before publication. Preserve existing user work and record an application source hash baseline.
2. Push the old checkout to the approved GitHub repository before populating the new canonical directory. Integrate code/workflows through a PR with successful cloud checks.
3. Compare the old checkout, fresh clone, and GitHub `main` using commit/tree IDs, tracked file inventories, and normalized content hashes. Equal HEAD values alone do not prove source completeness.
4. Report ignored local material separately. Audit worktrees and branches; keep only `main` and no open PRs at completion. Record final source SHA and successful Actions run IDs.
5. Hand off unresolved tasks and actual platform limitations accurately. Migration does not complete unfinished product or guideline tasks.

## Signing contract

Public CI uses debug or unsigned artifacts under the same policy as qflistudio-next. Production-certificate equality requires private release-service registration, correct per-app profile mapping, configured credentials, and matching signed-output fingerprints. Never infer certificate equality from a successful unsigned build. Keep application identifiers and SDK compatibility unchanged during a repository migration.

## Temporary material

Use `E:/MyNewProjects/Temp/<repository>-<purpose>-<YYYYMMDD>`. After validated integration, move temporary material to `E:/MyNewProjects/Temp/ARecyclerBin/`; use `git worktree move` for worktrees. Do not delete preservation material.
