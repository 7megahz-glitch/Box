# Project change log

Record major verified changes only. Do not describe plans as completed work.

## 2026-12-31 — README and skill documentation correction

- Replaced the inherited root README with a concise, fork-specific project guide.
- Simplified the skill guide and corrected its description of the disabled remote featured-skill allowlist.
- Updated status.md to CI run #33; confirmed it failed on the unchanged main baseline before candidate build.
- Clarified that the historical APK baseline is not a current candidate measurement and is not reproducible with the current CI toolchain without resolving the baseline Kotlin DSL error.
- Kept built-in app skill assets and repository skill examples; their separate roles are documented.
- Documentation-only change. No app source, dependencies, Gradle configuration, or workflow files changed.

## 2026-12-31 — Agent documentation consolidation

- Consolidated agent rules in AGENTS.md and durable project context in context.md.
- Updated status.md from the latest CI logs.
- Kept BASELINE.md as the historical main-branch measurement.
- Removed redundant memory.md and sysprompt.md.
- Removed Android/README.md (block-character data without readable documentation) and the placeholder model_allowlists/README.md.
- Preserved runtime skill Markdown and useful skill-development documentation.

## 2026-12-31 — APK audit setup

- Active development uses optimize/apk-size-audit; main remains the reference/backup branch.
- PR #1 merged main into the optimization branch. The default branch remains main.
- Historical main release APK measured 401,350,790 bytes (382.76 MiB), with 41 arm64-v8a native libraries. See BASELINE.md.
- The current comparison workflow is blocked while building the unchanged main baseline; no candidate APK comparison is available.
- QNN/LiteRT libraries remain included pending compatibility validation.
