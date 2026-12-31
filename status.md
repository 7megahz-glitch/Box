# Box Android — current status

**Last updated:** 2026-12-31  
**Repository:** 7megahz-glitch/Box  
**Active branch:** optimize/apk-size-audit  
**Documentation created against repository head:** 75c4448f9582c9c18ae6b9d024aea5d34a653bc2

## Branch integration (2026-12-31)

- PR #1 merged `main` into `optimize/apk-size-audit`: https://github.com/7megahz-glitch/Box/pull/1.
- Merge commit: `f2bb5a569c9ebfd4e87dd6ac87c26d70c23c1db2`.
- `main` remains unchanged at `a0cadd1d0e884b2daaab4211cc4a70d86abe2cc1` and is retained as the reference/backup branch.
- Restored the 15 Qualcomm LiteRT/QNN native libraries on the optimization branch. They remain packaged pending compatibility validation; no accelerator-removal decision has been made.
- The repository default branch remains `main`; changing it is deferred until the optimized branch builds and is validated.

## Current verified state

**ARM64 CI release build passed.**

- Successful workflow: [Run #12](https://github.com/7megahz-glitch/Box/actions/runs/52930125681).
- Source commit built: 4eed2fb243df3d4a3348991e407e4f0751cf2d3d.
- Gradle task: :app:assembleRelease.
- APK size: **401,350,790 bytes (382.76 MiB)**.
- APK contains 41 native libraries under arm64-v8a only.
- APK ZIP integrity and ABI checks passed.
- Full measurements: BASELINE.md.

**Important build caveat:** CI temporarily converts kotlinOptions to the newer Kotlin compiler DSL in all four module build scripts on the runner. These edits are not committed. The CI result verifies the runner's transformed build, not a clean local build of the checked-in Gradle scripts without that compatibility step.

## Confirmed build fixes already present

The baseline records these completed fixes:

1. Android SDK package mismatch corrected for API 37.1.
2. Kotlin metadata parser constraint added for the Hilt/KAPT compatibility issue.
3. Missing Material 3 ExposedDropdownMenu import added.
4. CI trigger expanded to cover Android/src/** and .gitmodules.
5. APK verification now searches the workspace rather than assuming a fixed output directory.

Do not reapply these fixes without inspecting current source and reproducing a failure.

## Current optimization validation

- R8/minification and resource shrinking are enabled in the optimization branch; ARM64 ABI filtering is configured.
- The previous APK audit workflow expected a legacy `kotlinOptions` block that no longer exists. A first workflow correction was malformed and failed before creating a job; the workflow has now been replaced with a clean version that uses the checked-in Kotlin DSL without source rewriting.
- The Qualcomm check now reports packaged libraries instead of failing on their presence; they remain included pending compatibility verification.
- A post-merge candidate APK build and size comparison are pending the corrected workflow run.

## Not verified

- Physical-device installation and runtime behavior.
- Model import/download and offline inference after the latest build.
- QNN/LiteRT acceleration on target hardware.
- Encrypted history and biometric behavior after the latest build.
- End-to-end behavior of all Box AI/media features.
- Automated test execution; no test source directories were found in the inspected tree.
- A local build without the CI-only Kotlin DSL migration.
- Whether the cpp-httplib OpenSSL warning affects any Box-used code path.

## Known issues / audit items

| Priority | Item | Current evidence / action |
|---|---|---|
| High | Large native payload | Native libraries are about 80.8% of APK. Audit consumers and backends before removal. |
| High | Model payload provenance | Archive-name scan found no obvious common model-weight files; inspect AARs, generated assets, and renamed payloads. |
| High | Device validation | No physical-device test yet; validate core AI, storage/security, and accelerator behavior. |
| Medium | Kotlin Gradle DSL compatibility | CI applies temporary runner-only conversion. Establish a supported committed build path without broad unrelated migration. |
| Medium | Manifest SDK declaration | Manifest explicitly says compile/target 36 while Gradle uses compile 37.1 / target 37. Inspect merged manifest. |
| Medium | Release signing | Release currently uses debug signing. Do not publish this as a production build. |
| Medium | R8 | Release minification is disabled; enable only with keep rules and runtime verification. |
| Medium | OpenSSL warning | cpp-httplib reports HTTPS disabled. Trace whether Box uses that code path; do not weaken security. |
| Low | AGP deprecations / C++ warnings | Review after size and correctness priorities. |

## Recommended next task

1. Complete the post-merge ARM64 baseline/candidate CI comparison.
2. Inspect R8 output and packaged native libraries; verify no required JNI/reflection paths were stripped.
3. Test local inference and QNN/LiteRT acceleration on supported physical hardware before considering Qualcomm library removal.
4. Compare APK sizes against the immutable main baseline using the same build environment.


Start with a source-backed APK size audit, not immediate removals:

1. Inspect model packaging paths, app assets, AAR contents, generated resources, and dependency artifacts.
2. Map each of the 41 native libraries to its source module, JNI/load references, feature, and supported accelerator/device.
3. Identify the largest safe reduction candidates and quantify their exact APK contribution.
4. Present any functionality trade-off before removing a backend or feature.

Do not change source until the audit establishes a safe minimal change.

## Documentation maintenance

After each implementation/configuration/dependency/build/workflow change:
- Update this file with verified state and tests.
- Add a dated entry to CHANGELOG.md.
- Update context.md and memory.md when their durable facts or decisions change.
- Keep the baseline report immutable as a historical measurement; add a new baseline section/report for later comparable builds.
