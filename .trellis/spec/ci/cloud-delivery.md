# Cloud delivery

## 1. Scope and trigger

Applies to CI, signing configuration, Git ignore rules, and checkout migration. Preserve application behavior and existing platform identifiers.

## 2. Commands

Inspect remote execution with `gh run list --repo azurekiln2333/azurekiln-englearning --branch main` and `gh run view <run-id> --log-failed`. Compare checkouts with `git rev-parse HEAD`, `git rev-parse HEAD^{tree}`, `git ls-files`, and `git status --porcelain`. These metadata operations are allowed locally; Flutter/Dart/Gradle/Hvigor execution is hosted only.

## 3. Contracts

Workflow events include `pull_request`, `push` to `main`, and `workflow_dispatch`. Build jobs require `GITHUB_ACTIONS=true`, `CI=true`, and `RUNNER_ENVIRONMENT=github-hosted`. Artifacts retain source SHA, run ID, SDK revision, target, signing state, and SHA-256 checksums. Public jobs have read-only repository permission and no production keys.

Track `.trellis/.version`, `.trellis/.developer`, durable tasks/specs/journals, portable agent integrations, application source, platform source, and Gradle wrapper bootstrap inputs. Ignore build outputs, dependencies, local properties, credentials, and runtime sessions.

## 4. Validation and error matrix

| Condition | Required result |
| --- | --- |
| Non-hosted runner | Reject build execution |
| Failed PR job | Keep PR unmerged |
| Missing source in new checkout | Keep old checkout and repair migration |
| Credential field or local signing path | Remove from publishable configuration; preserve outside Git |
| Unsigned package | Report unsigned; never claim certificate equality |
| Unfinished old task | Preserve its in-progress status |

## 5. Good, base, and bad cases

Good: three matching commit/tree IDs, full tracked-content comparison, clean checkouts, and successful hosted workflows. Base: a source snapshot is safely pushed while CI is still running; migration remains in progress. Bad: identical HEAD IDs with uncommitted source missing from the clone, or a green packaging job reported as runtime validation.

## 6. Required hosted checks

Run the existing application analysis and test suite plus platform packaging jobs. Require missing-artifact uploads to fail. Check the Gradle wrapper and absence of signing material in versioned files. Record run IDs and job conclusions; do not download packages locally. OHOS persistence needs its own plugin integration and hosted validation before claiming runtime support.

When changing the pinned Flutter revision, read its `DependencyVersionChecker.kt` and Android compatibility table before selecting Gradle, AGP, and Kotlin. Keep a distribution checksum for the wrapper. Do not bypass dependency validation. `main` requires all eight checks with administrator enforcement.

## 7. Wrong and correct

Wrong: run `flutter test` locally, copy the build directory into the new checkout, or infer a shared production certificate from debug signing. Correct: read Actions results through `gh`, clone committed source, compare tracked content, and verify production fingerprints only in the private signing service.
