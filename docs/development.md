# Development and delivery

All dependency setup, analysis, tests, builds, and packaging run on GitHub-hosted Actions runners. Local work is limited to source editing, Git operations, text/metadata/hash inspection, and Herdr coordination. The repository AGENTS.md overrides older task examples that request local Flutter or Dart validation.

CI pins Flutter 3.50.0. Analysis uses --no-fatal-infos so its Material-import deprecation notices stay visible without forcing a UI framework migration. Analyzer warnings and errors remain fatal; the existing test suite must pass.

Android pins Gradle 9.3.1 (with its upstream distribution SHA-256), Android Gradle Plugin 9.1.1, Kotlin 2.4.10, and Java 17 to satisfy this Flutter revision's minimum supported toolchain. These version pins do not change the existing application identifier or debug signing policy.

GitHub is the sole remote. Code and workflow changes enter `main` through a PR whose checks all succeed. Keep build artifacts on GitHub and record source SHA, run ID, job conclusion, and artifact checksums in the migration task. The canonical checkout is `E:/MyNewProjects/AppProjects/azurekiln-englearning`.

The protected `main` branch requires all eight GitHub checks, including the OHOS package, and applies the gate to administrators. Documentation and task-record changes can also use a PR to satisfy this protection.

## Source and Trellis preservation

Track the application and all seven platform source trees, including the portable Gradle wrapper bootstrap files. The wrapper JAR is a build-tool input. Exclude compiled application packages, platform build output, SDK/dependency caches, local properties, signing material, and raw agent sessions.

Track Trellis 0.6.17, `.trellis/.developer`, durable tasks, specs, research, journals, and portable Claude/Codex/Pi integrations. Existing unfinished learning-engine and guideline-bootstrap tasks remain unfinished after migration.

## Signing policy and certificate status

The public CI policy follows `qflistudio-next`: Android packages use a debug signature; OHOS and iOS packages are unsigned; desktop signing state is recorded by the packaging job. Production credentials belong in the private `qflistudio-release` service. A disposable Android debug certificate does not establish a shared production signer identity.

As checked on December 5, 2026, `qflistudio-release/apps.json` does not register `azurekiln-englearning`, and its repository secret listing is empty. This project has no configured production-certificate alignment. The local OHOS signing configuration was preserved outside the repository and removed from the publishable build profile. The original HarmonyOS compatibility setting remains `5.1.0(18)`.

Production signing requires a central app registration, a source artifact manifest matching the release-service contract, configured signing credentials, and a provisioning profile for this app's OHOS bundle. Verify signed output fingerprints in the private service before declaring that certificates match. The existing app identifiers remain `com.example.englearning`; a Studio-specific profile cannot substitute for this app's profile.

## OHOS coverage

The current dependency graph has no OHOS `shared_preferences` implementation, and the inspected local generated OHOS plugin registrant is empty. The app uses `SharedPreferences.getInstance()` to load, save, and clear learning progress. An OHOS package build establishes compilation and packaging only; persisted learning progress on OHOS requires a separately scoped plugin integration and hosted validation. Migration preserves the application behavior and records this existing gap.

## Migration evidence

The migration task under `.trellis/tasks/` records the baseline source inventory, independent review, final Git/CI evidence, and Herdr handoff. Compare old/new checkout content as well as commit/tree IDs before deciding the old directory is disposable. Local build artifacts are excluded from that source comparison.
