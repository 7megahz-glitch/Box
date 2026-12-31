# Box Android

This repository maintains a fork of [Box](https://github.com/jegly/Box), based on Google's AI Edge Gallery.

## Project goal

Make the existing Android app substantially smaller, with **arm64-v8a** as the target, while preserving its functionality, stability, security, and on-device AI.

This is an optimization of the existing app—not a rewrite or a move to cloud inference.

## Development branches

- **Development:** `optimize/apk-size-audit`
- **Reference backup:** `main`

Keep development changes on the optimization branch. Do not modify `main` or change the default branch without explicit authorization.

## Android project

The Gradle project is in `Android/src`.

- Application ID: `com.box.gallery`
- Namespace: `com.google.ai.edge.gallery`
- Current version: `1.0.12` (versionCode `26`)
- Minimum SDK: `35`
- Compile SDK: `37.1`
- Target SDK: `37`
- ABI filter: `arm64-v8a`
- R8 and resource shrinking: enabled
- Release signing: debug configuration; not production-ready

The app has three native inference modules: `:smollm`, `:stablediffusion`, and `:whisper`.

## Build

From the repository root:

```bash
cd Android/src
./gradlew --no-daemon -Pandroid.newDsl=false :app:assembleRelease
```

A successful build on the current optimization branch has **not yet been verified**. The APK comparison workflow currently fails while building the unchanged `main` baseline, before it reaches the candidate build. See [status.md](status.md).

## Project documents

- [AGENTS.md](AGENTS.md) — rules for coding agents.
- [context.md](context.md) — project goal, preserved functionality, architecture, and optimization approach.
- [status.md](status.md) — current configuration, verified progress, blockers, and next steps.
- [BASELINE.md](BASELINE.md) — historical ARM64 APK measurement; not the current candidate result.
- [CHANGELOG.md](CHANGELOG.md) — major verified project changes.
- [skills/README.md](skills/README.md) — skill development notes.

## Baseline

The historical main-branch release APK measured **401,350,790 bytes (382.76 MiB)**. This is a reference measurement, not a result for the optimization branch. See [BASELINE.md](BASELINE.md).

## Upstream

The upstream project and its release page are maintained separately: https://github.com/jegly/Box. Upstream release downloads and feature descriptions do not establish the current state of this fork.
