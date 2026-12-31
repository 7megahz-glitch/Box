# Box Android APK Baseline

**Audit date:** 2026-12-31  
**Repository:** [7megahz-glitch/Box](https://github.com/7megahz-glitch/Box)  
**Branch:** `main`  
**Initial source snapshot:** `1760e46e0fca1a021f87fa61cbc3251ead2ab3b7`  
**Current build candidate commit:** `1ea8b3a4bd5604eae4554da7aa6a95f32156ec14`  
**Android project:** `Android/src`  
**Application module:** `:app`  
**Application ID:** `com.box.gallery`  
**Version:** `1.0.12` (versionCode `26`)

## Build status

**Build in progress; no successful APK is verified yet.**

- Current workflow run: [Run #10](https://github.com/7megahz-glitch/Box/actions/runs/52926919218), commit `1ea8b3a4bd5604eae4554da7aa6a95f32156ec14`.
- Checkout, JDK 21, Android SDK setup, and temporary Kotlin DSL compatibility steps passed.
- The ARM64 release build is running. APK verification and measurements have not run.
- Failure-log artifacts from earlier runs are not APK artifacts.

### Build blockers found and fixes applied

1. **Android SDK package / compile API:** The plain `platforms;android-37` package request failed. Android dependencies also require API 37.1. The workflow now installs `platforms;android-37.1`, and all four Android modules compile against API 37.1. SDK setup passed on runs #8, #9, and #10.
2. **Kotlin metadata in Hilt KAPT:** Kotlin 2.5.0 generated metadata that Hilt 2.61's processor could not parse (maximum supported 2.4.0). A version-catalog entry and KAPT-only dependency constraint now align `kotlin-metadata-jvm` with Kotlin 2.5.0. Run #9 advanced past KAPT into Kotlin source compilation, confirming this blocker is cleared.
3. **Compose source compile error:** Run #9 failed because `ExposedDropdownMenu` was used without importing its Material 3 extension. The missing import has been added; run #10 is validating the fix.
4. **Build trigger coverage:** The workflow previously watched only selected Gradle files, so source-only edits did not run CI. The path filter now covers `Android/src/**` and `.gitmodules`.

The workflow also uses updated major versions of checkout, setup-java, and upload-artifact actions, and validates that the requested SDK, NDK, and CMake packages exist after installation.

## APK measurements

| Measurement | Result |
|---|---:|
| ARM64 release APK | Pending |
| APK file size | Pending |
| Packaged content totals by category | Pending |
| Native library names and sizes | Pending |
| APK compressed / uncompressed entry sizes | Pending |

Measurements will be recorded only from the actual generated APK. The workflow verifies that the APK contains native libraries for `arm64-v8a` only.

## Build configuration inspected

| Setting | Value |
|---|---|
| Gradle project root | `Android/src` |
| Gradle wrapper | `9.9.4-bin` |
| Android Gradle Plugin | `9.5.3` |
| Kotlin | `2.5.0` |
| Compile SDK | `37.1` (API 37, minor API 1) |
| Target SDK | `37` |
| Minimum SDK | `35` |
| Java source / target | `11` |
| Kotlin JVM target (app) | `11` |
| Build variant | `release` |
| Minification | Disabled (`isMinifyEnabled = false`) |
| Release signing | Debug signing config |
| Compose | Enabled |
| BuildConfig | Enabled |
| Gradle JVM args | `-Xmx2048m -Dfile.encoding=UTF-8` |
| Legacy JNI packaging | Enabled (`useLegacyPackaging=true`) |
| Native build system | CMake `3.22.1` |
| Android NDK (native modules) | `27.2.12479018` |
| Build JDK in CI | Temurin 21 |
| Requested ABI | `arm64-v8a`; APK entry verification required |

### Native modules

- `:smollm` — llama.cpp / GGML; shared libraries enabled in its CMake arguments.
- `:stablediffusion` — stable-diffusion.cpp; shared libraries disabled in its CMake arguments.
- `:whisper` — whisper.cpp; shared libraries disabled in its CMake arguments.

No explicit `abiFilters` setting was found in the inspected application or native-module Gradle configuration. ARM64-only packaging must therefore be confirmed from the APK entries, not assumed from the requested build property.

## Warnings and errors

### Verified

- The SDK-install failure is cleared; API 37.1 setup passed.
- The Hilt/KAPT Kotlin metadata failure is cleared; run #9 moved beyond KAPT.
- Run #9 failed at `:app:compileReleaseKotlin` on the missing `ExposedDropdownMenu` import. The import is fixed in commit `af41d119e236d5d9b1049466b44a68fd67408d8f`; run #10 is validating it.
- Build output includes existing AGP/Kotlin DSL deprecation warnings and upstream stable-diffusion C++ warnings. These were not the cause of the failures listed above.

### Not yet verified

- Successful `:app:assembleRelease`.
- ARM64-only native-library contents.
- APK size, DEX/assets/native-library breakdown, and packaged model-weight scan.
- Installation and runtime behavior on a physical ARM64 device.

## Integrity and scope

- Changes were limited to build configuration, CI workflow, and one missing Compose import:
  - API 37.1 compile SDK declaration in `:app`, `:smollm`, `:stablediffusion`, and `:whisper`.
  - Kotlin metadata version-catalog entry and KAPT-only constraint for Hilt.
  - Missing `ExposedDropdownMenu` import.
  - CI SDK package validation, updated action major versions, and Android-source path coverage.
- No AI features, native libraries, model files, security behavior, or user data were removed or changed.
- No APK-size optimization has been claimed or measured.
- This report remains incomplete until an actual ARM64 APK is generated, inspected, and measured.
- Physical-device tests have not been performed.

## Build command

The CI workflow runs:

```bash
./gradlew --no-daemon --stacktrace \
  -Pandroid.newDsl=false \
  -Pandroid.injected.build.abi=arm64-v8a \
  :app:assembleRelease
```
