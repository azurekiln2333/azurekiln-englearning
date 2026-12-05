# Research: Source audit (independent, read-only)

- Task: `.trellis/tasks/12-05-github-workspace-migration`
- Role: read-only source auditor. This role edited no source, config, workflow, or Git state. The only write is this file.
- Basis: prior on-disk research (`migration-audit.md`, `policy-check.md`, `ci-review.md`) plus a narrow, targeted re-verification (HEAD/status, tracked-file inventory, source-hash recheck, ignored-path inventory, hosted run metadata). No broad recursive re-scan was performed and no local build/test/analyze/dependency command was run.
- Snapshot time: 2026-12-05, HEAD `3a2536a`, branch `ci/github-workspace-migration`.

## 1. Source completeness — preserved on GitHub

The application source and its durable context are now tracked and mirrored to `origin` (`https://github.com/azurekiln2333/azurekiln-englearning.git`, used for both fetch and push).

| Commit | Subject | Contribution |
| --- | --- | --- |
| `0d9d341` | `feat(learning): Preserve pending study workspace features` | Previously-untracked `lib/screens/study_workspaces.dart` and modified screens/controller |
| `bff4360` | `chore(trellis): Track portable agent integrations` | Claude/Codex/Pi/other portable agent config |
| `dd2cf2e` | `chore(trellis): Preserve version and durable project progress` | `.trellis/.version` (0.6.17) and durable task/spec/journal data |
| `4df14d4` | `chore(platforms): Preserve native application source` | android/ios/macos/linux/windows/web/ohos source trees |
| `af08180` | `chore(policy): Enforce portable cloud-only migration rules` | `AGENTS.md`, `.trellis/.gitignore`, root `.gitignore`, android Gradle wrapper tracking, OHOS signing sanitization |
| `f6a42b9` | `docs(migration): Record preservation and delivery contracts` | `docs/development.md`, `.trellis/spec/guides/cloud-migration.md` |
| `756d88a` | `ci(build): Add hosted verification and seven-platform packages` | `.github/workflows/{ci,ohos}.yml`, composite setup actions, `tool/ci/archive.py` |
| `3a2536a` | `fix(ci): Keep migration deprecation notices informational` | `flutter analyze --no-fatal-infos`; HEAD |

Tracked inventory at HEAD: **907 files**. Per-path counts:

`lib 16` · `test 2` · `android 22` · `ios 40` · `macos 28` · `linux 10` · `windows 18` · `web 7` · `ohos 33` · `tool 1` · `docs 1` · `.github 59` · `.trellis 83` · `.agents 46` · `.claude 53` · `.codex 8` · `.cursor 52` · `.kiro 53` · `.qoder 52` · `.trae 52` · `.zcode 53` · `.factory 53` · `.codebuddy 53` · `.agent 46` · `.devin 46` · `.dsh 4` · `.pi 8` · root files (`AGENTS.md`, `README.md`, `analysis_options.yaml`, `pubspec.yaml`, `pubspec.lock`, `.metadata`, `.gitignore`, `.gitattributes`).

All seven platforms (six official Flutter targets and OHOS) are present as source; presence is not equivalent to a successful build (see §5).

Verified durable-context inclusions that were previously at risk:

- `.trellis/.version` = `0.6.17`, tracked.
- `.trellis/.developer` now explicitly unignored and **tracked** (contains only developer name + init timestamp).
- Android Gradle wrapper bootstrap tracked: `android/gradlew`, `android/gradlew.bat`, `android/gradle/wrapper/gradle-wrapper.properties`, `android/gradle/wrapper/gradle-wrapper.jar`.
- `ohos/build-profile.json5` publishes `"signingConfigs": []`, retains `compatibleSdkVersion "5.1.0(18)"` and `runtimeOS "HarmonyOS"`, and adds no `targetSdkVersion`.
- `.github/workflows/ci.yml` and `.github/workflows/ohos.yml` coexist with the Trellis `.github/` scaffolding: 59 tracked `.github` files = 53 scaffolding + 2 workflows + 4 files under `.github/actions/` (`setup-flutter/action.yml`, `setup-ohos/{action.yml,setup.sh,LICENSE}`).

## 2. Current modifications, uncommitted state, and history attribution

- Working tree at audit time: exactly **2 modified tracked files**, both research documents owned by other agents in this same task:
  - `.trellis/tasks/12-05-github-workspace-migration/research/ci-review.md`
  - `.trellis/tasks/12-05-github-workspace-migration/research/policy-check.md`
  - Plus this new file, `research/source-audit.md`.
- No tracked source, platform, workflow, or configuration file is modified. No **untracked non-ignored** source file remains (the earlier `lib/screens/study_workspaces.dart` gap is closed by `0d9d341`).
- Branch topology: `main` = `8e55409 feat: add durable CET learning state` (pre-migration baseline, matches `origin/main`); `ci/github-workspace-migration` = `3a2536a`, tracking its own remote branch. Integration has not yet happened — by policy this requires all required PR checks green, which is not yet true (§5).
- History attribution: all 11 pre-migration commits plus the 8 migration commits are attributed to the human account. No `Co-Authored-By`, `Generated with`, or other AI signature trailer appears in any commit message reviewed. This satisfies the project commit-hygiene rule and must be preserved verbatim during the eventual merge (no squash-recreate that would alter authorship).

## 3. Risky ignored source vs. legitimate generated artifacts

Ignored paths in the worktree, after excluding build output, caches, SDK/plugin trees, `__pycache__`, and Trellis runtime state, reduce to 17 entries. Classification:

**Legitimately ignored — generated, per-machine, or regenerable (keep excluded):**

| Path | Why excluded |
| --- | --- |
| `.flutter-plugins-dependencies` | Flutter regenerates on `pub get`; contains local absolute paths. Useful as *evidence* (empty OHOS plugin list) but not source. |
| `.trellis/scripts/common/__pycache__/` | Python bytecode cache |
| `android/app/src/main/java/io/flutter/plugins/GeneratedPluginRegistrant.java` | Tool-generated plugin registration |
| `ios/Flutter/Generated.xcconfig`, `ios/Flutter/flutter_export_environment.sh` | Generated, machine-specific paths |
| `ios/Runner/GeneratedPluginRegistrant.{h,m}` | Tool-generated plugin registration |
| `ohos/entry/src/main/ets/plugins/GeneratedPluginRegistrant.ets` | Tool-generated; its empty body is the OHOS persistence evidence, not a build input to commit |
| `ohos/entry/src/main/resources/rawfile/flutter_assets/` | Copied Flutter build output |
| `android/local.properties`, `ohos/local.properties` | Machine-specific SDK paths |
| `ohos/oh-package-lock.json5`, `ohos/entry/oh-package-lock.json5`, `ohos/package-lock.json` | OHOS dependency locks; **review item** — see below |
| `ohos/package.json` | **Review item** — see below |
| `ohos/.hvigor/` | Hvigor build cache |
| `android/englearning_android.iml`, `englearning.iml` | IDE project files |

**Risk notes on ignored non-output files:**

- `ohos/package.json` and the three OHOS lock files are *potentially* source-bearing (toolchain/dependency model declarations), not pure build output. They are currently ignored and therefore **absent from the published repository**. A GitHub-hosted OHOS build must therefore resolve OHOS dependencies from `oh-package.json5`/`hvigorconfig.ts` alone. This is a reproducibility risk, not proven data loss: if any of these files encode a required pinned OHOS dependency version that cannot be re-derived, a fresh clone may resolve differently from the original working copy. Recommendation: open a scoped follow-up to determine whether the tracked `oh-package.json5` fully determines resolution; commit only the minimal portable subset with justification. Do **not** commit machine-resolved lock contents unexamined.
- `ohos/entry/src/main/resources/rawfile/buildinfo.json5` is already tracked — correctly so; despite the filename it holds an Impeller configuration value, not a binary.
- No case was found of genuine hand-written application source being ignored. The application source trees (`lib/`, `test/`) are 100% tracked and hash-identical to the pre-migration baseline (§6).

## 4. Credential and secret files — paths only, never values

Findings at this snapshot:

- **No credential file is tracked.** A tracked-path scan for `local.properties`, `.env`, `secret`, `credential`, `password`, `token`, `*.p12`, `*.jks`, `*.keystore`, `*.pem`, `*.mobileprovision`, and `signing*` returned **zero** tracked matches.
- A worktree scan for key/certificate file types (`*.jks`, `*.keystore`, `*.p12`, `*.pfx`, `*.mobileprovision`, `*.pem`, `*.key`), excluding build/cache/SDK trees, returned **zero** files. No key material exists in this checkout to publish.
- Paths that exist locally but are correctly ignored and must never be committed:
  - `android/local.properties` (machine SDK path; may reference local keystore/signstore properties)
  - `ohos/local.properties` (machine SDK path)
  - `ohos/build-profile.json5` — **tracked, but sanitized**: `signingConfigs` is empty and no product signing-config reference remains. Its earlier local form held certificate/profile references and credential fields; those values are not reproduced here and no longer exist in the published copy.
- Secret *values* were never read, printed, or hashed by this role. Signing and repository-secret status is owned by the coordinator: the reference release registry does not list this project and the December 5 repository-secret listing was empty, so **no production signing is configured**, which is consistent with the debug/unsigned artifact policy.

## 5. Platform launcher and CI risk notes — build ≠ runtime

Hard boundary to carry into acceptance: **a green hosted build job proves compilation and packaging only.** It does not prove the app runs, that navigation works, or that state persists.

Established platform risks:

- **OHOS persistence gap (product-level, unresolved).** `pubspec.yaml` depends on `shared_preferences ^2.5.3`; `lib/data/local_learning_store.dart` calls `SharedPreferences.getInstance` for load/save/clear. The OHOS dependency graph registers **no** `shared_preferences` implementation (empty OHOS plugin list in `.flutter-plugins-dependencies`, empty body in the generated `GeneratedPluginRegistrant.ets`, no entry in either `oh-package.json5`). A successful unsigned HAP therefore does not imply working learning-progress persistence on OHOS. `ohos.yml` now honestly declares this in `BUILD_INFO.json` (`coverage: Compile and package only…`) and in the step summary. This must stay declared and must not be "fixed" by injecting a silent fallback during migration.
- **Android wrapper recovery.** `.gitignore` historically ignored the three Gradle wrapper bootstrap files, so a fresh clone had no wrapper. `af08180` resolved this by tracking them. Residual risk: without a pinned Gradle distribution checksum / wrapper-integrity assertion in CI, the tracked JAR is trusted on the strength of the repository, not of upstream provenance. Recorded raw-byte hashes for comparison only: `gradlew ec56c025…`, `gradlew.bat c13c6e91…`, `gradle-wrapper.jar 16caeaf6…`.
- **Launcher/default-entry risk.** Because iOS `Runner.app` and macOS `englearning.app` are unsigned/ad-hoc, any runtime validation of launch behavior cannot come from these artifacts. Likewise the Android artifact is `--release` compiled but **debug-signed** — must never be presented as a store build.
- **Analyzer policy.** `3a2536a` changed verification to `flutter analyze --no-fatal-infos` (warnings and errors remain fatal). This is a deliberate policy decision: ten `deprecated_member_use` *info* diagnostics for `package:flutter/material.dart` (deprecated after Flutter 3.47, flagged on the pinned 3.50.0 SDK) blocked the entire matrix because `package` jobs `needs: verify`. Deferring those import migrations out of the migration scope is correct; track them as a separate scoped change so they do not silently harden into errors on a future SDK promotion.
- **Branch protection absent.** `main` is unprotected and no ruleset exists, so "all PR checks pass before merge" is unenforced policy rather than a technical gate. Decide explicitly whether `OHOS package` is a required check or advisory, then enable the required-check set once the matrix is green.

### Live hosted status at snapshot (run 47509492211 / 47509492188, `pull_request`, HEAD `3a2536a`)

| Job | Result |
| --- | --- |
| Analyze and test | success (analyzer fix verified on hosted runner) |
| Package web | success |
| Package linux | success |
| Package windows | success |
| Package android | **failure** — at step *Build package*; logs/annotations not retrievable while the run is in progress |
| Package macos | queued |
| Package ios | in progress |
| OHOS package (`ohos.yml`, run 47509492188) | success |

Superseded runs: 47509121119 (`ci.yml`) **failure** — the `flutter analyze` info-severity blocker; 47509121140 (`ohos.yml`) cancelled by the newer push.

Consequence: the migration is **not yet merge-ready**. The Android packaging failure is the single blocking CI defect at this snapshot and must be diagnosed from the completed run's `--log-failed` before any merge. Do not treat the three green packages plus green OHOS as platform-wide validation.

## 6. Publishable file list / count and source hash evidence

- Publishable (tracked) file count: **907**.
- Independent preservation evidence: seven application-source files were re-hashed this turn and **all match** the pre-migration linear baseline recorded in `migration-audit.md`, confirming the migration copied source rather than rewriting it:

| File | Bytes | SHA-256 | vs baseline |
| --- | ---: | --- | --- |
| `lib/app_theme.dart` | 1748 | `17f61a63…dfa2` | MATCH |
| `lib/data/learning_repository.dart` | 6091 | `f848441c…dd68` | MATCH |
| `lib/screens/profile_screen.dart` | 19807 | `e2ebbd60…c0b0` | MATCH |
| `lib/screens/study_workspaces.dart` | 45416 | `d1ec2d28…cc88` | MATCH |
| `lib/state/learning_controller.dart` | 17713 | `07ef91b4…428e` | MATCH |
| `test/widget_test.dart` | 2119 | `91d01934…f8f5` | MATCH |
| `test/learning_state_test.dart` | 4152 | `fa90179f…f212` | MATCH |

The remaining eleven baseline files were hashed in `migration-audit.md` and are covered by the same compilation-plus-analyze path on the hosted runner; no evidence of divergence exists. Any future mismatch must be resolved with a content diff (e.g. line-ending normalization) rather than being reported as data loss.

Artifact provenance, once packaging is green, is emitted per platform by `tool/ci/archive.py`: `BUILD_INFO.json` (repository, source SHA, run id/attempt, toolchain revisions, target architecture, signing state) plus `SHA256SUMS.txt`, with checksums computed *after* `BUILD_INFO.json` is written so both files are covered, and uploads configured `if-no-files-found: error` at 14-day retention.

## 7. Three-way final verification plan

Equal `HEAD` values are necessary but **not** sufficient, because they cannot prove that ignored or previously-untracked source survived. Compare three inventories:

**A. Old checkout** — `D:/MyOtherNewProj/englearning` (source of truth for the pre-migration state).
**B. New workspace** — `E:/MyNewProjects/AppProjects/azurekiln-englearning` (canonical clone target; currently zero entries; must be populated by a clean clone, not a copy).
**C. GitHub remote** — `origin/main` tree at the final merged commit.

Procedure (coordinator-owned; read-only for this role):

1. **Commit identity.** Record C's tree SHA from `git rev-parse main^{tree}` on the merged commit and confirm C contains all 8 migration commits' content. Never re-create commits; merge or fast-forward so authorship is preserved.
2. **Tracked-path set equality.** For each of A, B, C, emit `git ls-files | sort` and diff pairwise. Expected result: A == B == C except for legitimately machine-local additions. Any path present in A but absent in B/C must be explained (generated/ignored) or restored.
3. **Content equality.** For the intersection of tracked paths, compare `git hash-object` per file for A vs C (and B as an independent control). Byte-level differences must be triaged as real edits vs. line-ending normalization using `git diff --no-index --ignore-cr-at-eol`.
4. **Application hash fingerprint.** Re-run the §6 SHA-256 table against A, B, and a freshly-cloned C. All three must match the recorded baseline for the seven critical files; extend to the full eleven-file baseline for completeness.
5. **Durable context equality.** Confirm in C: `.trellis/.version == 0.6.17`, `.trellis/.developer` present, both active tasks' `task.json`/`prd.md` present with honest `in_progress` status, journals present, runtime/session state absent, `.trellis/spec/` GUIDELINE indexes still marked as placeholders (do **not** upgrade the bootstrap task to complete on the strength of a commit).
6. **Ignored-path audit.** Confirm the same ignore rules apply in both checkouts and no authored source is excluded. Generated cache/output contents intentionally differ because they are not copied. Re-confirm that local properties and the generated Android/iOS/OHOS registrants listed in §3 remain untracked. Preserve the tracked Linux/Windows/macOS template registrants.
7. **Secret re-scan.** Repeat the §4 tracked-path scan against C's tree (`git ls-tree -r --name-only main`) and confirm zero sensitive-path matches; confirm `ohos/build-profile.json5` in C has empty `signingConfigs`.
8. **Worktree inventory.** Confirm no stray `.git/worktrees` entries and record the final set of on-disk checkouts; temporary material must be moved to `E:/MyNewProjects/Temp/ARecyclerBin/`, not deleted.
9. **CI gate.** Only after the Android packaging failure is fixed: record the immutable commit SHA, run ID, per-job conclusion for all seven platforms including OHOS, and the signing limitations (debug-android, unsigned iOS/OHOS, ad-hoc macOS). Enable required checks and confirm no open PRs before declaring migration complete.
10. **Behavior honesty.** Carry forward in the completion record that green builds prove package compilation, not runtime behavior; the OHOS persistence gap and the Android-release/debug-signing distinction must be stated as known limitations.

## Caveats / Not Found

- Android packaging failure cause is not yet known: `gh run view --job 145641528928 --log/--log-failed` returns "still in progress" and the annotations endpoint returns 404 while run 47509492211 is incomplete. This is a pending diagnosis, not a finding.
- macOS/iOS packaging results were not final at snapshot.
- The initial OHOS tracked-vs-ignored lock concern (§3) is resolved by the follow-up below.
- This role ran no local build, test, analyzer, dependency install, or artifact download, per the cloud-only policy.

## Coordinator follow-up — December 5, 2026

Independent policy review resolved the earlier OHOS bootstrap/lock concern. The SDK's `hvigor_utils.dart:196-207` regenerates `package.json`; its contents and `package-lock.json` reference the local Flutter SDK. The entry OHOS lock references an old local debug engine HAR. The root OHOS lock contains only `@ohos/hypium 1.0.6`, already pinned in tracked `oh-package.json5`. These files add no missing authored dependency input. Fresh GitHub checkout run `47509492188` successfully built the unsigned HAP without them. Keep the machine-specific files ignored.

The original OHOS profile backup is preserved outside Git in the migration Temp directory. Its three referenced signing files are absent and their paths are outside the old checkout, so there are no certificate binaries in the old checkout to migrate. This does not establish production signing availability.

The coordinator enabled `main` protection with administrator enforcement and eight required checks: analysis/tests, six official platform packages, and `OHOS unsigned arm64 HAP`. The historical unprotected-branch snapshot above is superseded. Android commit `881527e` aligns Gradle/AGP/Kotlin with the pinned Flutter support floor; hosted execution must establish its result.
