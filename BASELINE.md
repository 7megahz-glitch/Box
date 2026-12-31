# Box Android APK Baseline

**Audit date:** 2026-12-31  
**Repository:** [7megahz-glitch/Box](https://github.com/7megahz-glitch/Box)  
**Branch:** `main`  
**Audited application source commit:** `1760e46e0fca1a021f87fa61cbc3251ead2ab3b7`  
**Android project:** `Android/src`  
**Application module:** `:app`  
**Application ID:** `com.box.gallery`  
**Version:** `1.0.12` (versionCode `26`)

## Build status

<badge color="warning">Build pending</badge>

The ARM64 release build has not yet completed. A GitHub Actions workflow was added at `.github/workflows/box-arm64-baseline.yml` to build and inspect the APK without changing application source files.

- Current workflow run: [Run #4](https://github.com/7megahz-glitch/Box/actions/runs/52915581139)
- Current status at report update: in progress; repository checkout step.
- No APK artifact or size measurements are available yet.

### CI issues identified and corrected

1. The previous Kotlin DSL migration script assumed four-space indentation. The app Gradle file uses two-space indentation, so the patch matched zero blocks. The replacement parser now handles the actual formatting and migrates the four Kotlin module compiler settings only in the temporary CI checkout.
2. The Android SDK setup action attempted to install the obsolete SDK package named `tools`, which is no longer available. The workflow now uses the runner's preinstalled Android SDK command-line tools and installs only the required platform, NDK, and CMake packages.

Earlier workflow attempts failed before Gradle started:
- Run #1 and run #2: Android SDK setup failed while requesting the obsolete `tools` package.
- Run #3: same SDK setup failure.
- The original APK audit workflow on `optimize/apk-size-audit` also had the Kotlin indentation mismatch.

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
| Compile SDK | `36` |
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

- The failed workflow attempts did not reach Gradle; they produced no application build warnings or compiler errors.
- Complete Gradle output will be included in the successful workflow artifact as `build.log`.
- The current build result remains pending.

## Integrity and scope

- Repository and application build configuration were inspected through GitHub.
- No application source files, Gradle build scripts, or dependency declarations were changed.
- Only the CI workflow and this report were added/updated.
- Kotlin DSL compatibility edits occur only in the ephemeral GitHub Actions runner checkout; they are not committed to the repository.
- This report is not a completed APK size baseline until the actual ARM64 APK is built and measured.

## Build command

The CI workflow runs:

```bash
./gradlew --no-daemon --stacktrace \
  -Pandroid.newDsl=false \
  -Pandroid.injected.build.abi=arm64-v8a \
  :app:assembleRelease
```
