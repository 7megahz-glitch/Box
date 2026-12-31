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
- Updated the APK audit workflow to stop rewriting Kotlin DSL and to report Qualcomm library packaging rather than failing solely because the libraries are present.
- Updated branch policy and current status documentation. The repository default branch remains `main` pending successful optimization validation.
- Post-merge candidate build and APK comparison remain pending.


## 2026-12-31 — APK audit workflow repair

- Replaced the malformed audit workflow with a clean workflow that builds the current `main` baseline and the optimization candidate using checked-in Gradle scripts.
- Removed the obsolete runner-only Kotlin DSL rewrite step.
- Changed Qualcomm LiteRT/QNN validation from a removal assertion to an inventory report, preserving the backend until compatibility is verified.
- CI verification of the corrected workflow is pending.


## 2026-12-31 — Correct workflow expression escaping

- Corrected GitHub Actions expression and shell-regex escaping in the APK audit workflow after the initial replacement failed before job creation.
- The next workflow run is the first valid verification attempt for the merged candidate.
