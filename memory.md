# Box project memory

This file contains durable project decisions and working preferences only. It is not a task log; use status.md for current progress.

## User's durable project decisions

- The active project is the user's fork: https://github.com/7megahz-glitch/Box.
- Optimize the existing application; do not rewrite it.
- The primary target is a small, installable arm64-v8a APK.
- APK-size reduction is important, but preserving functionality, stability, security, and local AI is mandatory.
- Keep AI inference on-device. Do not substitute cloud inference.
- Prefer model download/import over bundling large model weights in the base APK, while preserving model choice and offline inference after a model is available.
- Preserve encrypted chat history, security features, downloaded models, and user data.
- Never remove native libraries, AI backends, dependencies, or features without source/dependency tracing, APK-size measurement, compatibility analysis, and approval where functionality could be lost.
- Use small, targeted changes. Inspect source and current Git state first.
- Ask concise clarification questions when a requirement is materially ambiguous. Do not guess.
- Be concise, direct, and explicit about uncertainty and tests not performed.
- Keep project documentation synchronized after every implementation/configuration/build/workflow change.

## Branch policy

- Perform active Box development and APK optimization on `optimize/apk-size-audit`.
- Preserve `main` as the reference/backup branch; do not change it during optimization work without explicit authorization.
- Do not change the GitHub default branch unless explicitly approved.

## Scope clarification

The Quick Settings tile request in older conversation history belongs to the separate Windscribe Zero project, not Box. Do not implement that tile in Box unless the user explicitly changes this decision.

## Precedence

The user's latest explicit instruction overrides this file. If a preference changes, update this file and the relevant operating instructions.
