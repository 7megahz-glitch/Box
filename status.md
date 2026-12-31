# Box Android — current status

**Last updated:** 2026-12-31 (documentation audit; latest workflow run #52980152571)  
**Repository:** 7megahz-glitch/Box  
**Active branch:** optimize/apk-size-audit

## Branch integration

- PR #1 merged `main` into `optimize/apk-size-audit`: https://github.com/7megahz-glitch/Box/pull/1.
- Merge commit: `f2bb5a569c9ebfd4e87dd6ac87c26d70c23c1db2`.
- `main` remains the reference/backup branch. Do not modify it during optimization work.
- Restored the 15 Qualcomm LiteRT/QNN native libraries on the optimization branch. They remain packaged pending compatibility validation; no accelerator-removal decision has been made.
- The repository default branch remains `main`; changing it requires explicit user approval.

## Historical ARM64 baseline

- Successful historical workflow: [Run #12](https://github.com/7megahz-glitch/Box/actions/runs/52930125681).
- Source commit built: `4eed2fb243df3d4a3348991e407e4f0751cf2d3d`.
- Gradle task: `:app:assembleRelease`.
- APK size: **401,350,790 bytes (382.76 MiB)**.
- APK contains 41 native libraries under arm64-v8a only.
- ZIP integrity and ABI checks passed.
- Full historical measurements: [BASELINE.md](BASELINE.md).

This is a historical main-branch measurement, not a post-merge candidate measurement.

## Current optimization branch configuration

- R8/minification: enabled in `Android/src/app/build.gradle.kts`.
- Resource shrinking: enabled.
- ABI filter: `arm64-v8a`.
- Release signing: debug signing configuration; not production-ready.
- Qualcomm LiteRT/QNN libraries remain included pending runtime and compatibility validation.

## Latest audit workflow result

**Latest observed run failed before the candidate build.**

- Latest workflow run: https://github.com/7megahz-glitch/Box/actions/runs/52980152571 (run #26; head `2f47d8bca9e34158011e12e703e627124d13cfaa`).
- The latest job record confirms that the baseline build failed and the candidate build, APK measurement, and artifact upload were skipped. No candidate APK was produced.
- Earlier diagnostic run: https://github.com/7megahz-glitch/Box/actions/runs/52979664268
- Job: `compare-release-apks`.
- Baseline checkout and candidate checkout both completed.
- The baseline `main` build failed during Kotlin Gradle script compilation in `Android/src/app/build.gradle.kts` at lines 67–68:
  - `jvmTarget = "11"`
  - `freeCompilerArgs += "-Xcontext-receivers"`
- The compiler reports both properties as deprecated DSL members and treats the script compilation diagnostics as errors.
- Candidate build, APK measurement, and artifact upload were skipped.
- No APK artifacts were produced by this run.

The earlier diagnostic run identified a baseline-branch Kotlin DSL compilation failure at `jvmTarget = "11"` and `freeCompilerArgs += "-Xcontext-receivers"`. The latest run #26 again failed in the baseline build step, but its detailed log has not been inspected in this review; do not assume the exact same error without checking that run's log. Neither run establishes whether the optimization candidate builds successfully. The historical successful baseline workflow used a temporary Kotlin DSL conversion; the current audit workflow intentionally builds checked-in scripts without that conversion.

## Not verified

- A clean build of the current optimization branch using the latest audit workflow.
- A comparable post-merge baseline/candidate APK size result.
- Physical-device installation and runtime behavior.
- Model import/download and offline inference after the optimization changes.
- QNN/LiteRT acceleration on supported physical hardware.
- Encrypted history and biometric behavior after the latest build.
- End-to-end behavior of all Box AI/media features.
- Automated test execution; no test source directories were found in the inspected tree.
- Whether the cpp-httplib OpenSSL warning affects any Box-used code path.

## Known issues / audit items

| Priority | Item | Current evidence / action |
|---|---|---|
| High | Build pipeline | Current comparison workflow is blocked by deprecated Kotlin DSL in the main baseline. Resolve the baseline build path without changing main unless explicitly authorized. |
| High | Large native payload | Native libraries are about 80.8% of the historical baseline APK. Audit consumers and backends before removal. |
| High | Model payload provenance | Archive-name scan found no obvious common model-weight files; inspect AARs, generated assets, and renamed payloads. |
| High | Device validation | No physical-device test yet; validate core AI, storage/security, and accelerator behavior. |
| Medium | Manifest SDK declaration | Manifest explicitly says compile/target 36 while Gradle uses compile 37.1 / target 37. Effective merged values have not been verified. |
| Medium | Release signing | Release currently uses debug signing. Root README describes upstream release signing and must not be read as proof that this fork's release is production-signed. Do not publish this build as a production release. |
| Medium | README accuracy | Root README describes upstream v3.5.8, Android 13+, and PQC-signed releases, while current fork Gradle values are 1.0.12/code 26, min SDK 35, and debug signing. A fork-specific notice is required; feature claims still need source verification. |
| Medium | R8/resource shrinking | Enabled in the optimization branch; verify keep rules and runtime paths after a successful build. |
| Medium | OpenSSL warning | cpp-httplib reports HTTPS disabled. Trace whether Box uses that code path; do not weaken security. |
| Low | AGP deprecations / C++ warnings | Review after size and correctness priorities. |

## Recommended next task

1. Inspect the detailed log for latest run #52980152571 and establish the current baseline failure cause.
2. Decide whether to repair the audit workflow in a CI-only way or compare the candidate against the historical baseline with environment differences clearly documented.
3. Run the candidate build independently on `optimize/apk-size-audit`.
3. Inspect R8 output and packaged native libraries; verify no required JNI/reflection paths were stripped.
4. Test local inference and QNN/LiteRT acceleration on supported physical hardware before considering Qualcomm library removal.
5. Record comparable APK sizes and environment details.

Do not change Android source merely to bypass the current workflow failure. First establish the smallest safe CI-only correction and preserve `main`.

## Documentation maintenance

After each implementation/configuration/dependency/build/workflow change:
- Update this file with verified state and tests.
- Add a dated entry to CHANGELOG.md.
- Update context.md and memory.md when their durable facts or decisions change.
- Keep BASELINE.md as a historical measurement; add a new dated comparison rather than overwriting its original results.
