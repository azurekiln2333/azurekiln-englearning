# Research: Independent migration audit

- Query: Preserve full English-learning source and durable Trellis/platform context during the GitHub and AppProjects migration.
- Scope: Internal repository text and metadata; inherited coordinator Git-command evidence. Read-only inspection except this research document.
- Date: 2026-12-05
- Baseline HEAD: 8e55409f95f8033e0debf4b13359dd5bb63d38a8 on master before migration.

## Findings

### Initial Git state and history

- .git/config:1 contains only the core section; no remote existed at this snapshot. .git/HEAD:1 points to refs/heads/master.
- The coordinator's initial Git status reports six modified tracked files: lib/screens/{home,learn,practice,profile}_screen.dart, lib/state/learning_controller.dart, and test/widget_test.dart. lib/screens/study_workspaces.dart is untracked. All are preservation inputs, not disposable work.
- The coordinator counted 37 tracked files before migration. Seven platform trees, Trellis runtime scripts/specs, and multiple AI integrations were still untracked.
- .git/logs/HEAD:1-11 records 11 commits, all attributed to the human account. The coordinator's full Git log contains no Claude attribution or Co-Authored-By/Generated-with trailers. Preserve that existing history rather than recreating it.
- The coordinator's initial worktree inventory reports only D:/MyOtherNewProj/englearning. No .git/worktrees directory exists at this snapshot. The final cleanup audit must repeat the inventory after any later worktree creation.
- E:/MyNewProjects/AppProjects/azurekiln-englearning exists and has zero entries at this snapshot.

### Durable Trellis and platform tracking

- .trellis/.version:1 is exactly 0.6.17.
- .trellis/.gitignore:2 ignores .developer, conflicting with the user's explicit requirement to track it. Its contents contain only a developer name and initialization timestamp. Unignore and track it deliberately; retain runtime/session/cache exclusions.
- .trellis/.gitignore:5,8 exclude current-task and per-session runtime pointers. These are local state and should remain excluded; durable task JSON/PRDs/research/journals must remain included.
- .claude/settings.json, .claude/hooks/, .claude/agents/, .claude/skills/, .codex/config.toml, .codex/hooks.json, .codex/hooks/, .codex/agents/, .agents/skills/, .pi/settings.json, .pi/agents/, .pi/prompts/, and .pi/extensions/trellis/index.ts exist. The initial coordinator Git status lists these platform roots as untracked. Include portable integration files in the migration snapshot.
- .pi/settings.json:2-4 enables shared skill commands and loads its Trellis extension. .codex/config.toml:10 uses AGENTS.md as project guidance. Model selection is not established by these files; verify live Herdr agent model/session state separately.
- .trellis/tasks/09-22-cet-learning-engine/task.json:6,15-16 records an in-progress task and the historical master branch/base. .trellis/tasks/00-bootstrap-guidelines/task.json:6 is also in progress. Migrating their records does not establish feature or spec completion; retain honest progress and hand it off.
- .trellis/spec/frontend/quality-guidelines.md and .trellis/spec/backend/quality-guidelines.md contain placeholder sections. Do not report the bootstrap task as complete merely because these files are committed.

### Source preservation and artifact boundaries

- lib/screens/study_workspaces.dart:10,234,467,684 defines listening practice, translation practice, writing practice, and mock-exam pages. It is an essential untracked application source file.
- lib/state/learning_controller.dart:525 provides backup export and lib/screens/profile_screen.dart:306 calls it. Preserve all existing screen/controller edits, including backup and exam behavior; migration does not authorize UI redesign.
- android/.gitignore:1,4-5 ignores Gradle wrapper JAR/scripts. A fresh clone's Android CI must explicitly recover its wrapper on GitHub runners or deliberately track approved portable wrapper inputs. No local regeneration or dependency download is allowed.
- .metadata:4 identifies Flutter metadata as version-controlled project data. Preserve it together with pubspec files, platform source/resource trees, and analysis configuration.
- .gitignore:29,33-34 excludes .dart_tool, root build output, and coverage. Platform ignore files exclude ephemeral SDK/plugin output, local properties, caches, OHOS dependencies/build output, and signing files. Keep those excluded; generated plugin registration files already admitted by platform templates require individual review, not blanket deletion of platform folders.
- ohos/build-profile.json5:3-22 contains local signing configuration, machine-specific certificate/profile references, and credential fields. Values are intentionally omitted here. Sanitize those fields before any public commit, preserving local-only material outside the public source tree. Coordinator owns alignment with qflistudio-next signing policy.
- ohos/entry/src/main/resources/rawfile/buildinfo.json5 contains an Impeller configuration value, not a local build binary; do not discard it merely because of its filename.

### Cloud-only policy and acceptance

- .trellis/tasks/09-22-cet-learning-engine/implement.md:10,16-18 instructs local Flutter/Dart formatting, analysis, and tests. The new committed project policy must explicitly supersede historical local-validation examples; do not execute them during this migration.
- Existing journal success claims describe the 2026-09-22 work. They do not prove the current uncommitted feature additions or new CI pass. Require fresh GitHub-hosted CI success before merging the migration PR.
- Compare source and durable-context inventories between the old working directory, the new GitHub clone, and the final GitHub commit/tree. Equal HEAD values alone do not prove that ignored or untracked source was preserved. The application hash baseline below provides an independent preservation input.

## Related specs and references

- .trellis/workflow.md:5-9: persist research, planning, and knowledge.
- .trellis/workflow.md:49-52: durable task artifacts.
- .trellis/spec/frontend/index.md and .trellis/spec/backend/index.md: guideline inventories still marked To fill.
- User-provided global AGENTS.md and QFLI workspace rules: cloud-only validation, preserve concurrent work, no AI signatures, PR before main for code/workflows, temporary work under E:/MyNewProjects/Temp.
- No external API or package-version assumptions were needed for this audit.

## Caveats / Not Found

- This is a pre-migration snapshot, not final migration acceptance. The coordinator must append final commit/tree IDs, workflow-run conclusions, source-comparison counts, and old/new worktree inventories after integrating the other agents' changes.
- This role did not invoke Git commands, project tests, builds, dependency installers, or analyzers. Git-command findings above are explicitly sourced from the coordinator's inherited tool evidence; independent checks used repository text and filesystem metadata.
- Cloud publication, release-signing availability, and live Herdr model/watchdog configuration remain owned by the coordinator and assigned Pi agents.

## Application-source SHA-256 baseline

Raw file-byte hashes captured before migration; line-ending normalization can change byte hashes without changing source text, so any mismatch requires a content diff rather than an automatic loss claim.

| File | Bytes | SHA-256 |
| --- | ---: | --- |
| lib/app_theme.dart | 1748 | 17f61a631983a1f081d9473aad36b0cd9bd103769b1f62cf57758f49ba5bdfa2 |
| lib/data/backup_codec.dart | 777 | 75d10111338792bad1da0cdd42d901c8538e984d333791380d67a8c06bf489cc |
| lib/data/learning_repository.dart | 6091 | f848441c3e1df1d63608aa18f3dc1d63db7ff76469a1de66decc824a6442dd68 |
| lib/data/local_learning_store.dart | 1043 | f3f4b2fe9b2bcbf06fee1460892da4be0e520f465806e573b94f821cf2a28ce9 |
| lib/data/review_scheduler.dart | 861 | e10f0cb38abcf04fe308d07dbe94fb266d5472c392e6d02eb4a842c054f10577 |
| lib/main.dart | 2736 | 0255fe3b1cb60cb9d91feb6502daf368422504afe75a87241717d209887fc95e |
| lib/models/learning_models.dart | 3780 | a73671909d0d283f3a502ef29cd52b7a38b64dd3f60058d14fe9f82a00861039 |
| lib/models/study_state.dart | 8060 | edcde4c6e01d53e1765f550fc7cf563e6ca0b3737a69fc121898cc885c1a5360 |
| lib/screens/home_screen.dart | 13282 | c0eb472bae25d7dcd6fcafc2e7ce123d092a1484b3585a5812643dfb30d18e84 |
| lib/screens/learn_screen.dart | 18143 | 74c969b8412b3ad39282d9422e8339da91b8dec8eebd16807b27d7115e5a3623 |
| lib/screens/mistakes_screen.dart | 8484 | f871bfc518c674ff11134a0a3779ad1cc37d4fd9639d9daed1963dda69d76d1c |
| lib/screens/practice_screen.dart | 16444 | fded341ad44c824091f542e7c14c886158948db76b7892dcd8e2574a9b6eb742 |
| lib/screens/profile_screen.dart | 19807 | e2ebbd60e4fed39020b249a361df4a1a30e9f2b134235a128635c4c10907c0b0 |
| lib/screens/study_workspaces.dart | 45416 | d1ec2d28b25ed24282a27ba4ee46a5265c8ea9fe428b96083481f7af6a4fcc88 |
| lib/state/learning_controller.dart | 17713 | 07ef91b406c578ad696f283b50bba60240814223d788bd44c21a7cd972d4428e |
| lib/widgets/learning_widgets.dart | 9785 | 074dc3b6bc93b574ecdb6bdcab75441ed52e06c85496ceac7fd00b93db50501a |
| test/learning_state_test.dart | 4152 | fa90179f798688adbfc7f9e5333ec28bc445e0eaecd5034dfcbc24211b99f212 |
| test/widget_test.dart | 2119 | 91d019342fd47647fe93b24505ca97847c679628253b449dea98b909852bf8f5 |
