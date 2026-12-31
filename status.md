# Box Android — current status

**Reviewed:** 2026-12-31  
**Active branch:** optimize/apk-size-audit  
**Reference branch:** main  
**Branch head reviewed before this documentation cleanup:** 3eec4f7610fef9e4d10f9594ca2d937e0080564a  
**main head observed:** a0cadd1d0e884b2daaab4211cc4a70d86abe2cc1

## Current build configuration

Verified in Android/src/app/build.gradle.kts on the active branch:

| Setting | Value |
|---|---|
| Version | 1.0.12 / versionCode 26 |
| Minimum SDK | 35 |
| Compile SDK | 37.1 |
| Target SDK | 37 |
| ABI filter | arm64-v8a |
| R8 / minification | Enabled |
| Resource shrinking | Enabled |
| Release signing | Debug signing config; not production-ready |

**Manifest discrepancy:** AndroidManifest.xml explicitly declares min SDK 35 and compile/target SDK 36. Gradle declares compile SDK 37.1 and target SDK 37. The merged manifest has not been inspected; effective values are unverified.

## Historical APK baseline

The verified historical main-branch release APK is **401,350,790 bytes (382.76 MiB)**, from source commit **4eed2fb243df3d4a3348991e407e4f0751cf2d3d**. It contains 41 ARM64 native libraries. ZIP integrity and ABI checks passed.

This is not a measurement of the current optimization branch. Full measurements and the native-library inventory are in [BASELINE.md](BASELINE.md).

## Latest CI result

[APK size audit run #32](https://github.com/7megahz-glitch/Box/actions/runs/52985127823) failed on 2026-12-31 while building the **main baseline**.

The failure is in main's Android/src/app/build.gradle.kts at lines 67–68:
- The Kotlin Gradle script uses deprecated **jvmTarget**.
- It also uses deprecated **freeCompilerArgs**.
- The current CI toolchain treats both as script-compilation errors.

The candidate build, APK measurement, and artifact upload were skipped. **No comparable candidate APK or size result exists.** Earlier run #26 had the same baseline-first failure sequence.

Do not edit main to work around the baseline failure. A CI-only compatibility step or another comparison method must preserve main unchanged and clearly document any environment differences.

## Known gaps

- No verified post-merge candidate APK build or size measurement.
- No confirmed physical-device regression testing after optimization changes.
- Model weights have not been fully traced through AARs and generated assets.
- QNN/LiteRT and other native backends remain included pending dependency and device-compatibility checks.
- R8/resource shrinking has not yet been runtime-validated.
- The source manifest and Gradle SDK values disagree.
- Release signing uses the debug configuration.
- No automated test source directories were found in the inspected tree.
- The cpp-httplib OpenSSL warning's impact on Box-used code paths is unknown.

## Next steps

1. Resolve the baseline-first CI blocker without changing main.
2. Build the optimization branch independently and measure its ARM64 release APK.
3. Inspect APK contents and trace model payloads through AARs and generated assets.
4. Audit large native libraries against actual code paths and supported devices.
5. Apply only measured, safe size reductions; test affected features on ARM64 hardware.

**Repository inspection note:** this review used GitHub's committed branch/tree data. It cannot reveal uncommitted changes in a separate local working copy. Always inspect local Git status when working from a checkout.