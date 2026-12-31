# Box Android — project context

**Repository:** https://github.com/7megahz-glitch/Box  
**Upstream:** https://github.com/jegly/Box  
**Active branch:** optimize/apk-size-audit  
**Reference branch:** main  
**Android project:** Android/src

## Goal

Optimize the existing Box Android app into a substantially smaller, installable **arm64-v8a APK**. Keep its useful features, reliability, security, and local AI capabilities.

This is a fork-maintenance and APK-optimization project—not a rewrite, a new app, or a cloud-AI migration.

## Product capabilities to preserve

Preserve capabilities present in the current source unless the user explicitly approves a removal after an impact review:

- Offline, on-device AI inference.
- Model catalogue, selection, local import, and on-demand download.
- Existing text, vision, image, document, speech, audio, and media features.
- GGUF / llama.cpp and other required inference backends.
- LiteRT and supported CPU, GPU, and accelerator paths.
- Encrypted chat history, SQLCipher, biometric protection, and other security features.
- Existing user data and downloaded models.

The upstream README describes a broad AI suite. Verify each feature in this fork's source before promising it or changing its implementation.

## Model policy

Do not bundle large model weights in the base APK when they can safely be delivered on demand. Preserve model discovery, selection, download, and local import. Do not automatically download models or delete user-managed model files. A smaller APK does not mean less storage after users download models.

A previous archive-name scan found no obvious common model-weight extensions in the historical baseline APK. It did not rule out weights embedded in AARs, generated assets, renamed files, or other payloads.

## Repository layout

- App module: **:app** at **Android/src/app**.
- Native modules: **:smollm** (llama.cpp/GGML), **:stablediffusion** (stable-diffusion.cpp), and **:whisper** (whisper.cpp).
- Main code uses Kotlin and Jetpack Compose.
- Native projects are Git submodules under Android/src.

## Branch and project boundaries

- Do all Box development on **optimize/apk-size-audit**.
- Preserve **main** as the original/reference backup. Do not modify it or change the default branch without explicit authorization.
- Windscribe Zero is a separate project. Its VPN requirements and Quick Settings tile do not belong to Box.

## Optimization order

1. Build and measure a reproducible ARM64 baseline.
2. Trace model payloads through source assets, generated resources, AARs, dependencies, and the final APK.
3. Externalize eligible model weights without breaking import, download, selection, or offline inference.
4. Trace native libraries to JNI calls, runtime loading, backend selection, and retained features before considering removal.
5. Verify ARM64 packaging and remove only proven-unneeded ABIs.
6. Validate R8/resource shrinking against reflection, serialization, Hilt, JNI, and native loading.
7. Audit DEX, assets, resources, dependencies, and services by measured APK contribution.
8. Test retained behavior on a real ARM64 device and compare like-for-like APKs.

## Safety and verification

Never delete user data or downloaded models. Never weaken encryption, TLS, certificate validation, biometrics, or offline protections. Do not remove a dependency because it looks large. Prove its purpose, references, APK contribution, and compatibility impact first.

Distinguish static inspection, automated tests, CI builds, APK inspection, emulator tests, and physical-device tests. A successful build alone does not prove runtime features work.

See [status.md](status.md) for current blockers, [BASELINE.md](BASELINE.md) for historical measurements, and [CHANGELOG.md](CHANGELOG.md) for major project changes.