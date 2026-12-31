# Box Android — project context

**Reviewed:** 2026-12-31  
**Repository:** https://github.com/7megahz-glitch/Box  
**Branch:** main  
**Purpose:** Durable product, architecture, and verified-facts reference. Check the live repository before relying on any value below.

## 1. Mission

Maintain and optimize the existing Box Android fork as a lean, ARM64-focused, local-first AI application.

The main engineering objective is to reduce the installable APK size without sacrificing useful functionality, stability, security, or local AI inference. Keep model weights out of the base APK where they can safely be downloaded or imported on demand.

Do not rewrite the application. Do not replace on-device inference with cloud services.

## 2. Scope and preservation requirements

Preserve unless the user explicitly approves a change after reviewing its impact:

- Local/offline AI inference.
- Model catalogue, model selection, local import, and on-demand model download.
- Existing useful text, vision, image, document, speech, audio, and other AI features that are present in the current source.
- GGUF/llama.cpp support.
- LiteRT and supported accelerator paths.
- Encrypted chat history and SQLCipher protections.
- Biometric and other app-security features.
- Existing user data and downloaded models.

The README describes Box as a broad on-device AI suite, including local chat, GGUF, vision, document analysis, image generation/restoration, speech, music/audio, and CPU/GPU/NPU acceleration. These are product claims to verify against current implementation before changing or promising behavior.

**Out of scope:** a rewrite, cloud inference replacement, unrelated UI redesign, or Windscribe Zero features. The Quick Settings tile in older conversations belongs to Windscribe Zero, not Box; do not implement it here unless the user explicitly changes that scope.

## 3. Repository layout

### Branch policy

- Active development branch: `optimize/apk-size-audit`.
- Reference/backup branch: `main`; preserve it unchanged during optimization work.
- The one-way merge of `main` into `optimize/apk-size-audit` was completed in PR #1 on 2026-12-31. The merge commit is `f2bb5a569c9ebfd4e87dd6ac87c26d70c23c1db2`.
- Keep future optimization work on `optimize/apk-size-audit`. Do not change the GitHub default branch without explicit user approval.


- Fork: 7megahz-glitch/Box
- Upstream: jegly/Box
- Android Gradle root: Android/src
- Main app module: Android/src/app
- Native/inference modules:
  - :smollm — llama.cpp / GGML integration.
  - :stablediffusion — stable-diffusion.cpp integration.
  - :whisper — whisper.cpp integration.
- Native source projects are Git submodules declared in the root .gitmodules.
- Main app uses Kotlin and Jetpack Compose.

Repository root currently has README.md, BASELINE.md, Android/, .github/, skills/, and model allowlist files. No root agent instruction/context files existed before this documentation setup.

## 4. Verified repository/build facts

Facts inspected on 2026-12-31:

| Item | Observed value |
|---|---|
| Android project root | Android/src |
| Gradle wrapper | 9.9.4-bin |
| Android Gradle Plugin | 9.5.3 (recorded in baseline) |
| Kotlin | 2.5.0 |
| App namespace | com.google.ai.edge.gallery |
| App ID | com.box.gallery |
| App version | 1.0.12, versionCode 26 |
| App compile SDK | API 37.1 |
| App target SDK | 37 |
| App min SDK | 35 |
| Java/Kotlin JVM target | 11 |
| NDK | 27.2.12479018 |
| CMake | 3.22.1 |
| CI JDK | Temurin 21 |
| Release minification | Disabled |
| Release signing | Debug signing config |
| Requested personal build ABI | arm64-v8a |

The app module currently has dependencies for LiteRT/TFLite, CameraX, Room/SQLCipher, biometric, WorkManager, Firebase, Hilt, Compose, and the three native modules. This is not a dependency-removal recommendation; trace each dependency to its feature and APK contribution first.

### Configuration discrepancies to investigate

- The app Gradle file sets compile SDK API 37.1 and target SDK 37.
- The checked-in AndroidManifest.xml still contains an explicit <uses-sdk> declaration with compile/target values of 36. Inspect the merged manifest and determine whether this stale declaration is ignored, overridden, or harmful before changing it.
- The README describes Box release versions around v3.5.8, while the app Gradle version is 1.0.12 / code 26. Determine the intended fork release/versioning scheme before modifying it.
- Release currently uses debug signing and has minification disabled. Do not treat this configuration as production-ready.

## 5. Verified ARM64 baseline

See BASELINE.md for the complete measured APK inventory and native library sizes.

Latest verified baseline available in the repository:

- Build: :app:assembleRelease.
- Source commit used by the successful build: 4eed2fb243df3d4a3348991e407e4f0751cf2d3d.
- GitHub Actions run #12: https://github.com/7megahz-glitch/Box/actions/runs/52930125681
- APK size: **401,350,790 bytes (382.76 MiB)**.
- Native libraries: **41**, all under lib/arm64-v8a/.
- ABI archive check: ARM64 only.
- ZIP integrity: passed.
- Native libraries account for approximately 80.8% of APK size; DEX approximately 18.4%.
- No obvious model-weight files were identified by the baseline archive-name scan. This does not rule out model data embedded in renamed files, AARs, generated resources, or other payloads.
- No src/test or src/androidTest test source directories were found in the inspected repository tree.
- No emulator or physical-device testing was performed for this baseline.

The successful CI workflow temporarily rewrites the four module kotlinOptions blocks to the newer Kotlin compiler DSL on the runner before building. Those compatibility edits are not committed source changes. The workflow build passing therefore does not prove that the checked-in Gradle scripts build unchanged in every local environment.

## 6. High-cost native payloads

The baseline identifies these large entries:

- libQnnHtpPrepare.so: 78,131,288 bytes.
- libstablediffusion.so: 70,703,752 bytes.
- libllama.so: 33,298,992 bytes.
- Several QNN HTP skeleton libraries and other LiteRT/QNN dispatch components.

These are audit targets, not approved removals. Identify backend selection, JNI references, runtime loading, supported chipsets, and user-facing feature dependencies before changing packaging.

The build log also reports that OpenSSL was not found for a cpp-httplib component in the llama.cpp build. The baseline does not establish whether the affected HTTPS path is used by Box. Investigate actual call sites and runtime use before changing it; do not weaken TLS or network security.

## 7. Optimization sequence

1. Reproduce and preserve the current ARM64 baseline.
2. Trace model payloads through source assets, generated assets, AARs, dependencies, and final APK.
3. Preserve model selection/import/download while moving eligible model weights out of the base APK.
4. Audit native libraries and accelerator backends against actual consumers and target-device support.
5. Verify ABI packaging and eliminate only proven-unneeded architectures.
6. Enable R8/resource shrinking with correct JNI, reflection, serialization, Hilt, and library keep rules.
7. Audit DEX, resources, assets, and dependencies.
8. Test retained functionality on emulator and physical ARM64 hardware.
9. Record comparable before/after APK measurements.

Never conflate APK download size with model storage after download.

## 8. Required validation

For relevant changes, build the actual release variant and inspect the resulting APK. Validate:

- ARM64 ABI contents.
- APK size and category breakdown.
- Native libraries and required accelerator support.
- Model import, download, selection, and offline inference.
- Encrypted history and app security.
- Affected AI/media features.
- Startup, stability, and runtime logs.

Clearly distinguish static inspection, automated tests, CI builds, emulator tests, and physical-device tests. Do not report unperformed tests as passed.

## 9. Related project boundary

Windscribe Zero is a separate Android project. Do not transfer its VPN, server-selection, or Quick Settings tile requirements into Box. If an older Box conversation summary conflicts with this boundary, follow the user's latest correction.

## 10. Update policy

- Keep stable project goals and verified architecture facts here.
- Put current progress, test results, and blockers in status.md.
- Put durable user decisions/preferences in memory.md.
- Put operational instructions in sysprompt.md and AGENTS.md.
- After each implementation/configuration/workflow change, update the status and changelog in the same commit where practical.
