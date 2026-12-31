# Project change log

Keep only major, verified milestones. Record implementation, build, workflow, and documentation changes. Do not describe planned work as completed.

## 2026-12-31 — Documentation consolidation

- Consolidated agent operating rules in AGENTS.md.
- Simplified project goals and preservation requirements in context.md.
- Updated status.md from the latest CI log, including run #32's baseline Kotlin DSL failure.
- Kept BASELINE.md unchanged as the historical main-branch measurement.
- Removed duplicate memory.md and sysprompt.md; their useful instructions and decisions now live in AGENTS.md and context.md.
- Removed Android/README.md (block-character data with no readable Markdown content) and the placeholder model_allowlists/README.md.
- Preserved root README.md and all app/skill Markdown because they contain user-facing or in-app content.
- Documentation-only change. No Android source, Gradle configuration, dependencies, or workflow files were changed.

## 2026-12-31 — Branch and APK audit setup

- Active development moved to optimize/apk-size-audit; main remains the preserved reference/backup branch.
- PR #1 merged main into the optimization branch. The repository default branch remains main.
- Historical main release APK measured 401,350,790 bytes (382.76 MiB), with 41 arm64-v8a native libraries. See BASELINE.md.
- The latest comparison workflow is blocked while building the unchanged main baseline; no comparable optimization-branch APK measurement is available.
- QNN/LiteRT libraries remain included pending compatibility validation. No backend removal is considered verified.