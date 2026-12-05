# GitHub and workspace migration

User authorization: create the Trellis task and proceed without another confirmation.

Preserve the existing Flutter application, local changes, all platform source, and durable Trellis progress. Publish https://github.com/azurekiln2333/azurekiln-englearning as a public repository and migrate from D:/MyOtherNewProj/englearning to E:/MyNewProjects/AppProjects/azurekiln-englearning only after pushing the old checkout successfully.

Acceptance: main is the sole branch; no open PRs; GitHub Actions for the final source pass; old/new/GitHub commit and tree agree; tracked files agree with the source inventory; no artifacts or secrets are published; commits have no AI attribution. Track Trellis 0.6.17, .developer, and Claude/Codex/Pi portable configuration. Runtime state remains local. Preserve unfinished earlier tasks accurately.

Align cloud-only validation and signing policy with E:/MyNewProjects/QFLIProjects/qflistudio-next. No local builds, tests, analyzers, dependency installs, SDK downloads, or artifact downloads. All temporary files live under E:/MyNewProjects/Temp/azurekiln-englearning-migration-20261205. Do not delete the old checkout.

Use four Herdr Pi workers on newapi/gpt-6.1-sol with max thinking, one deepseek-v4.1-flash Pi watchdog, and hand off to a Codex gpt-6-astra ultra coordinator in the new workspace. Watchdog watches errors and 100-turn resets and reassigns recorded tasks.
