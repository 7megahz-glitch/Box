# Box Android — project context

**Repository:** https://github.com/7megahz-glitch/Box  
**Upstream:** https://github.com/jegly/Box  
**Development branch:** `optimize/apk-size-audit`  
**Reference branch:** `main`  
**Android project:** `Android/src`

## Goal

Significantly reduce the size of the existing **arm64-v8a APK** without sacrificing functionality, stability, security, or local AI. Maintain the current app; do not rewrite it or replace on-device inference with cloud services.

## Preserve

Preserve every existing user-facing capability and its required implementation unless the user explicitly approves a removal after an impact review. In particular, preserve:

- Offline, on-device inference and all currently supported model/backend paths.
- Model discovery, selection, local import, and on-demand downloads.
- Existing chat, history, and user data.
- Encryption, SQLCipher, biometric protection, and network/security controls.
- Required Kotlin/Java code, native libraries, accelerator support, assets, and dependencies.

Do not infer that a feature is unused because it is not obvious from the UI. Trace its entry points, references, runtime loading, model compatibility, and tests.

## Model packaging

Keep large model weights out of the base APK when they can safely be downloaded or imported later. Preserve model discovery, selection, download, import, and offline inference after a model is available. Never delete user-managed models or change download behavior without approval.

The historical baseline scan found no obvious model-weight files by common extensions or directory names. That scan did not rule out weights embedded in AARs, generated assets, renamed files, or other packaged data.

## Architecture

- App module: `:app` at `Android/src/app`.
- Native modules: `:smollm` (llama.cpp/GGML), `:stablediffusion` (stable-diffusion.cpp), and `:whisper` (whisper.cpp).
- Main application code uses Kotlin and Jetpack Compose.
- Native projects are Git submodules under `Android/src`.
- Application ID: `com.box.gallery`; namespace: `com.google.ai.edge.gallery`.

## Branch boundaries

- Make Box changes on `optimize/apk-size-audit`.
- Keep `main` unchanged as the reference/backup branch.
- Do not change the repository default branch without explicit authorization.
- Windscribe Zero is a separate project; do not transfer its VPN or Quick Settings requirements into Box.

## Optimization order

1. Establish a reproducible ARM64 release build and measure the APK.
2. Trace model payloads through source assets, generated resources, AARs, dependencies, and the final APK.
3. Externalize eligible model weights without breaking model import/download or offline use.
4. Trace native libraries to JNI calls, runtime loading, backend selection, and device compatibility before considering removal.
5. Verify ARM64 packaging.
6. Validate R8 and resource shrinking against reflection, serialization, dependency injection, JNI, and native loading.
7. Measure DEX, assets, resources, dependencies, and services before optimizing them.
8. Test affected functionality on ARM64 hardware and compare like-for-like APKs.

## Safety

Never remove code, libraries, backends, permissions, data, or features based only on size or naming. Measure the APK contribution and verify references and compatibility first. Never weaken encryption, TLS, certificate validation, biometrics, or offline protections.

A successful build does not prove runtime behavior. Clearly distinguish source inspection, automated tests, CI builds, APK inspection, emulator tests, and physical-device tests.

## Document map

- `AGENTS.md`: agent workflow and non-negotiable rules.
- `context.md`: durable goal, architecture, invariants, and optimization strategy.
- `status.md`: current verified state and blockers.
- `BASELINE.md`: immutable historical baseline measurements.
- `CHANGELOG.md`: major verified milestones.
- `skills/README.md`: skill authoring/runtime notes.

Use source code and current Git state as the authority when documentation conflicts. See [status.md](status.md) for the current handoff.
