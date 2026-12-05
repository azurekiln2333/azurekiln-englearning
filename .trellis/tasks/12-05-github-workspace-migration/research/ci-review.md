# Research: Cloud CI and signing review

- Query: Recommend a GitHub-only build pipeline from existing englearning platform inputs and qflistudio-next conventions, with attention to Android wrapper recovery, OHOS dependencies, and certificate alignment.
- Scope: Internal source/workflow/documentation inspection. No builds, tests, analyzers, installation, artifact download, Git command, or key-material inspection.
- Date: 2026-12-05
- Reference root: E:/MyNewProjects/QFLIProjects/qflistudio-next.
- Signing service root: E:/MyNewProjects/QFLIProjects/qflistudio-release.

## Findings

### Recommended pipeline boundary

1. Commit a project cloud-only policy overriding historical local validation instructions. Restrict CI to GitHub-hosted runners and check GITHUB_ACTIONS, CI, and RUNNER_ENVIRONMENT before tool installation/builds. Reference: qflistudio-next/.github/workflows/app-installers.yml:102-124.
2. Trigger verification and packaging on pull_request to main, push to main/the migration branch, and workflow_dispatch. All PR jobs must succeed before merging. Keep concurrency cancellation scoped to workflow/ref, not the entire repository.
3. Use a simple standalone setup action/script for this app. Do not copy qflistudio-next's app-setup action unchanged: it checks out qflistudio-core and enforces three sibling path dependencies, which englearning does not have. Reference: qflistudio-next/.github/actions/app-setup/action.yml:60-169; local pubspec.yaml:30-45.
4. Pin SDK revisions and action commits using the inspected reference as a starting point. Record resolved Flutter/Dart/tool revisions in each hosted run. The local package requires Dart ^3.11.5 (pubspec.yaml:22; pubspec.lock:345), so an OHOS SDK version string alone is not proof of compatibility: the hosted dependency-resolution job must verify its actual Dart version.
5. Run Flutter analysis and the existing tests in a hosted verification job. Package existing platforms independently, with clear artifact names and fail-on-missing-upload behavior. Preserve all platform source folders even if a platform job reveals an existing compatibility defect.
6. Emit artifact SHA-256 files and a small source/build record containing repository, source SHA, run ID/attempt, SDK revision, target architecture, app ID, version, and signing state. Keep artifacts on GitHub.
7. Keep workflow permissions at contents: read for PR/build jobs. Any release publication belongs to a separately gated job after required validation. Do not use pull_request_target to build untrusted PR source with secrets.

Suggested initial hosted jobs: verify (Linux), Android APK, web bundle, Linux bundle, Windows bundle, macOS bundle, iOS unsigned bundle, and OHOS unsigned HAP. The repo already contains source for all seven targets. The migration should report each actual job result instead of treating one web build as platform-wide validation.

### Android wrapper: preserve or recover in the cloud

- Current android/settings.gradle.kts:22-23 pins Android Gradle Plugin 8.11.1 and Kotlin 2.2.20. android/gradle/wrapper/gradle-wrapper.properties:5 selects Gradle 8.14. android/app/build.gradle.kts:14-19 requests Java 17; use JDK 17 in the hosted Android job.
- android/.gitignore:1,4-5 excludes gradle-wrapper.jar, gradlew, and gradlew.bat. Those files already exist locally (53,636; 4,971; and 2,404 bytes respectively). A fresh clone will lack them unless deliberately preserved or regenerated on the runner.
- The reference project's android/.gitignore:1-2 explicitly documents that its wrapper is committed so clean clones build without preinstalled Gradle. That is the closest alignment to the reference: review and track the portable wrapper bootstrap files, retaining exclusion of .gradle, local.properties, keys, and build output. A wrapper JAR is a build-tool bootstrap input, not this application's compiled output.
- If preserving the existing wrapper is not selected, recover only the three wrapper files on a GitHub runner. Generate from a pinned toolchain in RUNNER_TEMP, copy only wrapper inputs, retain the project's committed Gradle distribution properties and Android source, and verify those source files did not change. Avoid running flutter create over the application checkout; it can rewrite unrelated platform defaults.
- For a committed wrapper, add hosted wrapper-integrity verification and a pinned Gradle distribution checksum when the workflow owner resolves the authoritative checksum. This audit did not download a wrapper or resolve a checksum.
- Existing raw-byte SHA-256 values for provenance, not proof of upstream authenticity:

| File | SHA-256 |
| --- | --- |
| android/gradlew | ec56c02543666d92d9ac5ae7fcc48f88ce4de0deb8b7f9b39928ca46f68c1b2b |
| android/gradlew.bat | c13c6e91b9a517783976de213d46398c661ea9e17651376d7301e839eaedcc62 |
| android/gradle/wrapper/gradle-wrapper.jar | 16caeaf66d57a0d1d2087fef6a97efa62de8da69afa5b908f40db35afc4342da |

### OHOS: setup order and current dependency gap

- Existing root OHOS model version is 5.1.0; dev dependency is @ohos/hypium 1.0.6. ohos/entry/oh-package.json5 initially has an empty dependency map. ohos/hvigorconfig.ts:2-4 imports flutter-hvigor-plugin and injects native modules. These are build inputs; do not copy ignored local oh_modules/node_modules into Git.
- The reference pins HarmonyOS tools 26.0.0.821, API 26, Flutter OHOS 3.41.10-ohos-1.0.1 at adaf911c35c9136a7d18fc424d714c9ec7724e60, and Node 24.14.1 (reference workflow:75-79). These are the inspected reference values, not a claim about latest upstream releases.
- Reference workflow:2028-2045 installs HarmonyOS tools before Flutter pub get, because the Flutter OHOS tool resolves the SDK during dependency setup. Reference workflow:2074-2118 validates sdk-pkg.json, toolchains, ohpm, hvigorw, HOS_SDK_HOME, and DEVECO_SDK_HOME. Preserve this order and validation in an adapted standalone OHOS job.
- Reference workflow:2154-2189 pins NODE_HOME as well as Node on PATH, because hvigorw resolves NODE_HOME first. Copying setup-node alone loses that guard.
- The current local build profile declares compatibleSdkVersion 5.1.0(18) and initially has no targetSdkVersion. The reference's target-SDK validator assumes that field exists. Adapt the validator to the actual profile or make a separately reviewed compatibility change; do not copy the validator blindly or silently change the app's API compatibility target.
- The reference's setup-ohos composite is vendored with an MIT license and names its upstream source revision in action.yml. If adopted, retain its LICENSE and provenance, and describe its tools as a third-party redistribution, matching reference workflow:2216.
- Reference workflow:2235-2262 builds HAP with --release --target-platform ohos-arm64 --no-codesign, accepts the documented alternate HAP output paths, and rejects unexpected signed output. No signing material is required for this packaging job.
- **Existing runtime compatibility gap:** pubspec.yaml:37 depends on shared_preferences. pubspec.lock:203-258 lists Android, Apple, Linux, Web, and Windows implementations, with no OHOS implementation. The ignored .flutter-plugins-dependencies snapshot explicitly contains an empty ohos plugin list. The ignored ohos/entry/src/main/ets/plugins/GeneratedPluginRegistrant.ets has an empty registration body. lib/data/local_learning_store.dart:17,29,35 calls SharedPreferences.getInstance for load/save/clear. Therefore a generated HAP does not establish that learning-progress persistence works on OHOS.
- Preserve the current source, make this gap explicit in handoff/acceptance, and scope any OHOS preferences adapter separately. Do not inject a platform fallback, remove storage, or silently change product behavior during migration. The existing ignored generated files are inspection evidence only and must not be committed.

### What certificate alignment actually establishes

- qflistudio-next's public app workflow explicitly uses no production signing key (workflow:6). Android creates a temporary debug keystore per hosted job (workflow:1729-1752), Windows is unsigned, macOS is ad-hoc signed/not notarized, iOS is unsigned, and OHOS is unsigned (workflow:527,1135,1346,1679,2020).
- A freshly generated Android debug key has no fixed cross-run certificate identity. Following that public workflow gives the same signing policy, not the same production certificate fingerprint.
- Current englearning Android release configuration already selects its debug signing config (android/app/build.gradle.kts:34-37). Both its Android applicationId and OHOS bundleName are com.example.englearning. Migration does not authorize replacing them with qflistudio's identity.
- qflistudio-next/ohos/build-profile.json5 currently has an empty signingConfigs list. The local englearning profile contains credential fields and machine paths; sanitize them before publishing. Do not copy signing key material from either checkout.
- qflistudio-release/README.md:5-7 describes the central Android/OHOS signing service. apps.json registers the QFLI products plus shellcat and zentick at this snapshot; **azurekiln-englearning is not registered**.
- Central signing is therefore not configured for this app merely by adopting the reference public workflow. qflistudio-release/docs/development.md:7,26-28 requires a product mapping, a source .github/release-artifacts.json manifest, an independently checked Android ID, and an OHOS bundle/profile mapping. Lines 131-133 require the HAP/APP bundle identity to match its release profile. The Studio profile cannot simply be substituted for an English-learning bundle.
- The central service's current documented OHOS acquisition contract requires HAP and APP for mapped OHOS products (docs/development.md:151); a HAP-only workflow is insufficient for full central-service onboarding.
- Full production-certificate alignment needs an approved registration in the signing service, artifact-manifest agreement, an app-specific OHOS profile if OHOS signing is selected, and hosted signed-output verification with matching signer fingerprints. Changes to that separate repository are not owned by this research task. Report policy alignment separately from completed production-signing integration.

## Files and related specs

- Local pubspec.yaml / pubspec.lock: SDK floor and plugin graph.
- Local android/*.kts and gradle/wrapper/gradle-wrapper.properties: exact Android tool inputs.
- Local ohos/ manifests and Hvigor files: current OHOS build model and source identity.
- Local lib/data/local_learning_store.dart: storage dependency used by application behavior.
- Reference .github/workflows/app-installers.yml: runner guards, pinned tools, platform jobs, and package-signing declarations.
- Reference .github/actions/app-setup/action.yml: shared-core-specific setup that must not be copied wholesale.
- Reference .github/actions/setup-ohos/: vendored OHOS tools setup and license.
- Signing service apps.json and docs/development.md: registration, artifact acquisition, per-app profile, and verification contracts.
- .trellis/spec/frontend/quality-guidelines.md and backend/quality-guidelines.md remain placeholders; committed project policy and this migration task must carry the cloud-only contract.

## External references / versions

- This review relies on the checked-out primary workflow/configuration sources listed above. No online version or checksum was established. An attempted web query returned no source content and is not used as evidence.

## Final Review Pass (read-only, this turn)

Status: **nothing to review yet.** No `.github/workflows/` directory exists at this snapshot. `.github/` contains only Trellis agent/skill/hook scaffolding (`copilot-instructions.md`, `agents/`, `copilot/`, `hooks/`, `prompts/`, `skills/`). A repository-wide search for `*.yml` / `*.yaml` outside build/`.dart_tool` returns only `analysis_options.yaml`, `pubspec.yaml`, and `.trellis/config.yaml`.

Therefore every CI acceptance item remains unverified: pinned versions/SHAs, triggers (`pull_request`, push to `main`, `workflow_dispatch`), platform coverage (Android/web/Linux/Windows/macOS/iOS/OHOS), unsigned-or-debug-only artifacts, Flutter SDK pin compatible with `environment.sdk: ^3.11.5` (`pubspec.yaml:20-21`), artifact upload/provenance/checksums, and whether the jobs are configured as required merge gates. Report these as pending, not passed.

Re-confirmed OHOS persistence gap for the review record (now upstream of any workflow):

- `ohos/oh-package.json5` and `ohos/entry/oh-package.json5` declare `dependencies: {}`; neither the root nor the entry module registers a `shared_preferences` OHOS package, and `ohos/oh-package-lock.json5` contains no `shared_preferences` entry.
- `pubspec.yaml:37` depends on `shared_preferences: ^2.5.3`, and `lib/data/local_learning_store.dart:17,29,35` uses `SharedPreferences.getInstance` for load/save/clear.
- Consequence for CI judgement: a green OHOS HAP build (even `--release --no-codesign`) proves compilation only. It does **not** prove runtime persistence. Any review that treats a successful OHOS job as acceptance of learning-state storage on OHOS is wrong.

Reviewer note on process: this role is read-only. No `.github/` file was created or modified by this pass.

## Review of committed workflows (756d88a) — read-only, remote metadata only

Reviewed `.github/workflows/ci.yml`, `.github/workflows/ohos.yml`, `.github/actions/setup-flutter/action.yml`, `.github/actions/setup-ohos/action.yml` + `setup.sh`, `tool/ci/archive.py`, `analysis_options.yaml`. No local builds or tests were run; CI facts come from GitHub API/`gh run view` only.

### Verified good

- **Triggers**: both workflows declare `push: branches: [main]`, `pull_request: branches: [main]`, and `workflow_dispatch`. Confirmed live: PR runs 47509121119 (ci.yml) and 47509121140 (ohos.yml) both fired on `pull_request` for `756d88a`.
- **Pinning**: `actions/checkout@3d3c42e5…` (v7.0.1), `actions/cache@55cc834586…` (v6.1.0), `actions/setup-node@949feb2413…` (v7.1.0), `actions/upload-artifact@cf430e03…` (v7.0.2) — all commit SHAs, not tags. Flutter pinned to tag `3.50.0` with a hard `rev-parse HEAD` assertion of `ab2912035e160d9cad6306df307576da6128ebdb`; the same SHA is re-asserted in `tool/ci/archive.py`. OHOS stack pinned by version+commit (`3.41.10-ohos-1.0.1` / `adaf911c…`), SDK tools `26.0.0.821`, API `26`, Node `24.14.1` with `NODE_HOME` pinning after the SHA-verified upstream download.
- **Platform coverage**: verify (analyze+test) plus matrix android/web/linux/windows/macos/ios, and a separate OHOS job — all seven platforms present.
- **Signing policy**: android uses release APK with the project's existing debug signing config, ios uses `--no-codesign`, macos is ad-hoc, linux/windows unsigned, OHOS `--no-codesign` with an active assertion that **no** `*-signed.hap` exists. OHOS also asserts `signingConfigs == []` in `build-profile.json5`. No secrets are referenced anywhere in either workflow.
- **Hosted-only enforcement**: every build/package path (composite actions, archive.py, and both workflows' first steps) hard-fails when `RUNNER_ENVIRONMENT != github-hosted`. Hosted execution was observed live: all steps including SDK install ran on `ubuntu-22.04`.
- **Provenance/checksums**: `BUILD_INFO.json` (source SHA, run id/attempt, toolchain revisions, signing) and `SHA256SUMS.txt` on both paths; artifacts uploaded with `if-no-files-found: error` and 14-day retention. `archive.py` computes checksums *after* writing BUILD_INFO, so both files are covered.
- **SDK compatibility**: `pubspec.yaml` floor `sdk: ^3.11.5` is satisfied by `flutter analyze` actually running and reporting on the pinned 3.50.0 SDK — the toolchain resolves and the app compiles against it.
- **OHOS registration gap is now explicitly declared** (good, do not regress): `ohos.yml` embeds `"coverage": "Compile and package only; OHOS shared_preferences persistence is not configured."` in BUILD_INFO and repeats it in the step summary. The job self-reports that a green run is not evidence of runtime persistence.

### Blocking (actionable now)

1. **`ci.yml:29` `run: flutter analyze` treats analyzer `info` diagnostics as failure.** Run 47509121119 conclusion `failure`; job *Analyze and test* failed at step *Analyze source* with `10 issues found` that are **all `info • deprecated_member_use`** for `package:flutter/material.dart` (deprecated after v3.47.0 in favour of `package:material_ui/material_ui.dart`) across `lib/app_theme.dart:1`, `lib/main.dart:1`, and 8 more files. Even the untouched scaffold `test/widget_test.dart:1` is flagged, so this is a toolchain-version effect, not new app defects. `analysis_options.yaml` sets no `errors:` overrides, so the Flutter 3.50 default severity applies and `flutter analyze` exits 1 on any info. Consequence: `package` matrix (`needs: verify`) is skipped entirely, so **no platform artifact is produced at all** and PR checks cannot pass. Fix belongs in the CI/analyzer-severity decision, not in rewriting ten `material.dart` imports mid-migration.
2. **`main` is not protected and no ruleset exists.** `GET /branches/main/protection` → `404 Branch not protected`; `GET /rulesets` → `[]`. Neither workflow is a required status check, so "all PR checks pass before merge" is currently unenforced policy rather than a gate. Requires enabling branch protection/ruleset with required checks after the workflows go green — decide explicitly whether `OHOS package` is required or advisory.

### Follow-ups (non-blocking, high value)

- **Flutter deprecation debt**: the ten `package:flutter/material.dart` imports will eventually break on a future SDK promotion. Track as its own scoped change; do not bundle into the migration.
- **Release command vs debug signing**: `flutter build apk --release` keeps the project's debug signing config, which is the documented policy, but the artifact name/metadata says `release` while provenance says `signing: debug`. Sufficient for CI, must not be offered as a store build.

### Not established by this review

- Whether the OHOS HAP build (run 47509121140, step *Build unsigned release HAP* still `in_progress` at inspection time) succeeds, and whether the packaging-platform `build/<target>` paths in `archive.py` match actual output for each matrix entry. Only completed green runs can establish that.

## Review status against the CI acceptance list

| Item | Status |
| --- | --- |
| Pinned versions/SHAs | verified |
| Triggers (pr / main / dispatch) | verified live |
| Android/web/Linux/Windows/macOS/iOS/OHOS coverage | verified present |
| Unsigned or explicit-debug artifacts only | verified (HAP `-signed` explicitly rejected) |
| Flutter SDK compatible with `^3.11.5` | verified (pinned 3.50.0 resolves and analyzes) |
| Artifacts/provenance/checksums | verified in config; **no artifact produced until blocker 1 is fixed** |
| Jobs gate PR merge | **blocking: branch protection/ruleset absent** |
| OHOS shared_preferences runtime registration | still a real gap; now honestly declared in-workflow |

## Caveats / Not Found

- No workflow implementation existed at .github/workflows/app-installers.yml at the first read in this review. Other agents own implementation; this document is recommendations only and does not overwrite their files.
- No hosted workflow execution was performed by this role. Only successful GitHub runs can establish that the chosen SDK pins resolve dependencies and compile this app.
- No production key, password, certificate binary, profile binary, or secret value was read. Signing conclusions derive from public workflow behavior and service configuration/documentation.
