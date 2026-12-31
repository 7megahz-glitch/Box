# Box Android APK Baseline

**Audit date:** 2026-12-31  
**Repository:** [7megahz-glitch/Box](https://github.com/7megahz-glitch/Box)  
**Branch:** `main`  
**Audited commit:** `1760e46e0fca1a021f87fa61cbc3251ead2ab3b7`  
**Android project:** `Android/src`  
**Application module:** `:app`  
**Application ID:** `com.box.gallery`  
**Version:** `1.0.12` (versionCode `26`)

## Build result

**Status: NOT BUILT — no APK artifact was produced during this audit.**

The connected GitHub interface provides repository inspection and file operations, but does not provide a shell/runner to execute Gradle. The `main` branch currently has no GitHub Actions workflow or completed Actions run to supply an APK artifact. The previous APK-audit workflow exists only on branch `optimize/apk-size-audit`; its latest inspected run (run #18, commit `1f82f770b3fb38927799b4784b6756b00c3586ef`) failed in the temporary Kotlin DSL patch step, before either APK build step ran. It is not a build result for the audited `main` commit.

Consequently, the following artifact measurements cannot be reported without executing the build:

| Measurement | Result |
|---|---:|
| ARM64 release APK | Not produced |
| APK file size | Not measured |
| Packaged content totals by category | Not measured |
| Native library names and sizes | Not measured |
| APK compression / entry sizes | Not measured |

No size values have been inferred from source files or previous workflow attempts.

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

### Native modules

The app depends on these native-code modules:

- `:smollm` — llama.cpp / GGML; shared libraries enabled in its CMake arguments.
- `:stablediffusion` — stable-diffusion.cpp; shared libraries disabled in its CMake arguments.
- `:whisper` — whisper.cpp; shared libraries disabled in its CMake arguments.

No explicit `abiFilters` setting was found in the inspected app or native-module Gradle configuration. The exact ABI set packaged by the build is therefore **unverified**. An ARM64-only artifact must be confirmed from the generated APK entries, not assumed from the build request.

## Warnings and errors

- **Build warnings:** Not available. Gradle was not executed for the audited commit.
- **Build errors:** Not available for the audited commit. No build was executed.
- **Existing CI evidence:** The latest inspected APK-audit run on `optimize/apk-size-audit` failed during its temporary Kotlin DSL patch step. The Gradle setup and APK build steps were skipped. This failure must not be attributed to the current `main` build.

## Integrity and scope

- Inspected the GitHub repository and current `main` commit.
- Inspected Gradle settings, root build script, app build script, version catalog, Gradle properties, wrapper configuration, and native-module build scripts.
- No application source files or build configuration files were changed as part of the inspection.
- This document records the verified configuration and explicitly marks unavailable build measurements; it is **not** a completed APK size baseline.

## Required next action

Run the unmodified project build in an Android-capable runner from `Android/src`:

```bash
./gradlew --no-daemon :app:assembleRelease
```

Then verify the generated APK contains `lib/arm64-v8a/` entries and measure its exact contents and native library sizes. If the build emits multiple ABIs, create or select an ARM64-only APK before recording the baseline.
