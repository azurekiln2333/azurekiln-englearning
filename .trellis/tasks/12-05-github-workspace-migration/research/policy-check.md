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

## First workflow source review

Read `.github/workflows/ci.yml`, `.github/workflows/ohos.yml`, both local setup actions, and `tool/ci/archive.py` after their first implementation. No blocking workflow structure or artifact-path error was found by this text inspection; the coordinator was advised to launch the first hosted runs immediately.

- The official workflow verifies analysis and existing tests before six independent platform package jobs: Android, web, Linux, Windows, macOS, and iOS. The OHOS workflow separately builds an unsigned arm64 HAP. Both workflows handle PRs to main, main pushes, and manual dispatch.
- GitHub-hosted execution guards precede tool setup/builds. Permissions are read-only; local setup actions are checked out before use. Flutter revision checks and action SHA pins follow the inspected reference.
- Artifact paths match the current project names: macOS `PRODUCT_NAME = englearning` maps to `englearning.app`, and the iOS Runner target maps to `Runner.app`. The archive script retains Unix bundle layout through tar archives and includes source/run/tool/signing provenance plus checksums.
- Android release signing selects the debug signing configuration in its committed Gradle script. macOS project configuration uses `CODE_SIGN_IDENTITY = "-"`, consistent with the ad-hoc declaration. iOS and OHOS commands request no codesigning. Production-certificate equality remains unconfigured.
- OHOS SDK installation precedes dependency resolution; Node and Flutter forks are pinned, the original compatibility SDK is retained, and the package checks bundle identity and arm64 native library headers. Its provenance explicitly limits coverage to compilation/packaging because OHOS persistence is not configured.

Hosted results still determine Flutter/platform tool compatibility and whether all tests and builds pass. This review executed no validation commands locally.
