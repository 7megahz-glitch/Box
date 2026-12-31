# Agent and project change log

Record meaningful repository changes, including documentation changes. Keep entries factual and link commits or CI runs when available.

## 2026-12-31 — Agent project files created

- Added root AGENTS.md as the coding-agent entry point.
- Added sysprompt.md with the required inspection, implementation, verification, and safety workflow.
- Added context.md with the Box mission, source layout, current build facts, optimization priorities, and known discrepancies.
- Added memory.md with durable project decisions and the Windscribe Zero scope clarification.
- Added status.md with the verified ARM64 build, baseline, limitations, and next audit task.
- Established this changelog and the documentation synchronization policy.
- No Android source, Gradle configuration, dependencies, or workflow files were changed in this documentation-only update.

### Repository facts used

- Repository head before this documentation change: 75c4448f9582c9c18ae6b9d024aea5d34a653bc2.
- Successful ARM64 CI run: [#12](https://github.com/7megahz-glitch/Box/actions/runs/52930125681).
- Baseline APK: 401,350,790 bytes (382.76 MiB), 41 ARM64 native libraries.
- Full baseline: [BASELINE.md](BASELINE.md).

## 2026-12-31 — Main integration and audit workflow correction

- Merged `main` into `optimize/apk-size-audit` through [PR #1](https://github.com/7megahz-glitch/Box/pull/1); merge commit: `f2bb5a569c9ebfd4e87dd6ac87c26d70c23c1db2`.
- Kept `main` unchanged as the reference/backup branch.
- Restored all 15 Qualcomm LiteRT/QNN native libraries on the optimization branch pending compatibility validation; no removal is considered verified.
- Updated the APK audit workflow to build both branches using their checked-in Gradle scripts and to report Qualcomm library packaging rather than fail solely because the libraries are present.
- Updated branch policy and current status documentation. The repository default branch remains `main` pending successful optimization validation.

## 2026-12-31 — APK audit workflow repair

- Replaced the malformed audit workflow with a clean workflow that builds the current `main` baseline and the optimization candidate using checked-in Gradle scripts.
- Removed the obsolete runner-only Kotlin DSL rewrite step.
- Changed Qualcomm LiteRT/QNN validation from a removal assertion to an inventory report, preserving the backend until compatibility is verified.

## 2026-12-31 — Correct workflow expression escaping

- Corrected GitHub Actions expression and shell-regex escaping in the APK audit workflow after the initial replacement failed before job creation.
- The corrected workflow started, but its baseline build failed at Kotlin Gradle script compilation; see the latest entry below.

## 2026-12-31 — Audit run blocked by baseline Kotlin DSL

- Inspected workflow run [#52979664268](https://github.com/7megahz-glitch/Box/actions/runs/52979664268) and its job log.
- The baseline `main` build failed while compiling `Android/src/app/build.gradle.kts` at the deprecated `jvmTarget` and `freeCompilerArgs` properties (lines 67–68).
- The candidate build and APK comparison were skipped; no artifacts were produced.
- Updated context.md to reflect the current optimization-branch R8/resource-shrinking configuration and distinguish the historical baseline from the unverified candidate.
- Updated status.md with the exact failure, verification limits, and next steps.
- Documentation-only change. No Android source, build configuration, workflow, or branch contents outside these Markdown files were changed by this update.


## 2026-12-31 — Documentation consistency audit

- Rechecked the repository Markdown inventory and current optimization-branch Gradle/manifest configuration.
- Updated `status.md` to identify the latest audit run (#52980152571), distinguish its confirmed skipped candidate build from the earlier diagnostic failure, and preserve uncertainty about the latest run's exact error.
- Updated `context.md` to document the verified fork-versus-upstream README mismatch and the unresolved manifest/Gradle SDK discrepancy.
- Added a fork-specific notice to the root README so upstream release claims are not mistaken for this branch's build state.
- Kept `BASELINE.md` unchanged because it records a historical `main` build; its R8-disabled and build-configuration values are not current optimization-branch values.
- No Android source, Gradle configuration, dependencies, or workflow files were changed. No build or tests were run as part of this documentation audit.
