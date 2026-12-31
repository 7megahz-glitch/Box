# Box Android — current status

**Reviewed:** 2026-12-31  
**Development branch:** `optimize/apk-size-audit`  
**Reference branch:** `main`  
**Documentation commit before this update:** `f9224fa6f7e0c104eceaa92f178106978fcb2f96`  
**main head observed:** `a0cadd1d0e884b2daaab4211cc4a70d86abe2cc1`

## Current app configuration

Verified in `Android/src/app/build.gradle.kts` on the development branch:

| Setting | Value |
|---|---|
| Application ID | `com.box.gallery` |
| Namespace | `com.google.ai.edge.gallery` |
| Version | `1.0.12` / versionCode `26` |
| Minimum SDK | `35` |
| Compile SDK | `37.1` |
| Target SDK | `37` |
| ABI filter | `arm64-v8a` |
| R8 / minification | Enabled |
| Resource shrinking | Enabled |
| Release signing | Debug signing config; not production-ready |

**Manifest discrepancy:** `AndroidManifest.xml` declares min SDK 35 and compile/target SDK 36. Gradle declares compile SDK 37.1 and target SDK 37. The merged manifest has not been inspected, so effective values are unverified.

## Historical APK baseline

The historical main-branch release APK is **401,350,790 bytes (382.76 MiB)**, built from source commit `4eed2fb243df3d4a3348991e407e4f0751cf2d3d`. It contains 41 ARM64 native libraries. APK ZIP integrity and ABI checks passed.

This is not a measurement of the optimization branch. See [BASELINE.md](BASELINE.md) for the full inventory and build details.

## Latest APK comparison CI

[Run #33](https://github.com/7megahz-glitch/Box/actions/runs/52988324890) failed on 2026-12-31.

The workflow failed while building the **main baseline**, before the candidate build. The error is in `baseline/Android/src/app/build.gradle.kts`, lines 67–68:

- Deprecated Kotlin DSL property `jvmTarget`.
- Deprecated Kotlin DSL property `freeCompilerArgs`.

The active CI toolchain treats both deprecations as script-compilation errors. Candidate build, APK comparison, and artifact upload were skipped. Run #32 failed at the same baseline stage.

**No comparable candidate APK or optimization result is available.** Do not edit `main` to work around this. Fix the comparison workflow or use a separate candidate-only build while preserving `main` unchanged and documenting any comparison limitations.

## Remaining verified gaps

- No successful candidate ARM64 release build has been recorded.
- No comparable candidate APK size or contents measurement exists.
- No physical-device regression test after optimization changes is recorded.
- Model payloads have not been fully traced through AARs and generated assets.
- QNN/LiteRT and other native backends remain included pending compatibility checks.
- R8/resource shrinking has not been runtime-validated.
- Gradle and manifest SDK declarations disagree.
- Release signing still uses the debug configuration.
- The repository tree contains no `src/test` or `src/androidTest` source directories.
- The cpp-httplib OpenSSL warning's impact on Box-used code paths is unknown.

## Next steps

1. Resolve the baseline-first CI blocker without changing `main`.
2. Build the candidate branch independently and inspect its ARM64 release APK.
3. Trace large model payloads through AARs, generated assets, and packaged files.
4. Audit large native libraries against actual code paths and supported devices.
5. Apply measured, safe reductions; verify retained functionality on ARM64 hardware.

**Inspection scope:** GitHub's committed repository tree and CI logs were inspected. This does not reveal uncommitted changes in a separate local checkout. Always inspect local Git status before editing from a checkout.
