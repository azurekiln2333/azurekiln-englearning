# Policy and configuration review

Date: December 5, 2026. Reviewed under the migration task's cloud-only execution boundary. Local work used source/text review and Git metadata; no tests, analyzers, builds, dependency installation, or artifact download ran locally.

## Fixed and committed

The coordinator committed the completed policy changes as `af08180` (`chore(policy): Enforce portable cloud-only migration rules`).

- `AGENTS.md` now preserves the QFLI cloud-only rules in the fresh clone and explicitly overrides historical local-validation examples. It records scoped changes, per-change Conventional Commits and pushes without AI signatures, PR checks before main, branch cleanup, generic temporary-directory/recycler rules, and Herdr model/recovery requirements.
- `.trellis/.gitignore` explicitly includes `.developer`; version, durable task/spec/journal data, and portable agent configuration remain publishable. Runtime/session state stays excluded.
- `.gitignore` excludes private signing/profile files, agent-local overrides/session data, and compiled application packages alongside existing platform output/cache rules.
- `android/.gitignore` permits the three existing portable Gradle wrapper bootstrap files. These are build-tool inputs, not compiled application output. The coordinator committed them with the policy change.
- `ohos/build-profile.json5` has an empty `signingConfigs` list and no product signing-config reference. The review removed the unrequested `targetSdkVersion` added during earlier sanitization. Original `compatibleSdkVersion: 5.1.0(18)` and `runtimeOS: HarmonyOS` remain.
- `docs/development.md` and `.trellis/spec/guides/cloud-migration.md` record source/Trellis preservation, three-way migration acceptance, the signing contract, and the existing OHOS persistence gap.

## Metadata verification

`git check-ignore -v --no-index` confirmed explicit inclusion of `.trellis/.developer`, exclusion of platform build output, OHOS dependency trees, Trellis runtime state, private agent overrides, and signing material. `.trellis/.version`, Claude/Codex/Pi configuration, and Gradle wrapper files have no excluding rule. `git ls-files --others --exclude-standard` showed all three wrapper bootstrap files eligible for staging before the coordinator committed them.

The sanitized OHOS file was read back directly. It contains no credential material or newly added target SDK. Trellis `.version` remains `0.6.17`.

## Unresolved work outside policy changes

- Production-certificate equality is not configured. The reference release registry lacks this project, and the coordinator's December 5 repository-secret listing was empty. Private release registration, matching artifact/profile contracts, credentials, and signed-output verification remain required.
- Current OHOS dependencies do not register a `shared_preferences` implementation. A package build alone does not establish persisted learning behavior. A scoped product integration remains necessary.
- Workflow analysis, type checks, application tests, and platform builds must be established by GitHub Actions. This source review does not report those checks as passing.

The workflow implementation is owned by the CI agent. This reviewer will send actionable textual findings without editing the owner's workflow/script files.
