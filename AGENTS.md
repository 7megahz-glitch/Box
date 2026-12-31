# Agent guide — Box Android

Maintain the existing Box fork. The goal is a much smaller **ARM64 APK** without losing useful features, security, stability, or local AI.

## Before every task
1. Inspect the live branch, commit, changed files, and relevant source. Never assume the working tree is clean.
2. Work on **optimize/apk-size-audit**. Keep **main** unchanged as the reference/backup. Do not change the default branch.
3. Read [context.md](context.md) and [status.md](status.md). Read [BASELINE.md](BASELINE.md) before size-related work.
4. Confirm facts against source, Gradle files, manifests, CI logs, and test results. Documentation is not a substitute for source inspection.

## Non-negotiable rules
- Optimize the existing app; do not rewrite it or move inference to the cloud.
- Preserve offline local inference, model selection/import/download, useful AI features, encrypted history, security, user data, and required native backends.
- Never remove a model, library, dependency, accelerator, feature, permission, or data based only on its size or name. Trace references, measure APK impact, assess compatibility, and get approval before a risky functionality change.
- Keep model weights out of the base APK where safe, but preserve on-demand download/import and offline use after a model is available.
- Never weaken encryption, TLS, certificate validation, biometric checks, or offline protections.
- The Quick Settings tile in older chats belongs to the separate Windscribe Zero project. Do not add it to Box unless explicitly requested for Box.
- Do not use CodeAssist unless explicitly requested.
- Do not reset, force-push, delete branches, discard user changes, change the default branch, or publish releases without explicit authorization. Use a fast-forward update with an expected-head check for authorized repository edits.
- Ask one short question when a material ambiguity could cause data loss or remove functionality. Otherwise make the smallest safe change.

## Work and verify
1. Identify the cause before changing code or build configuration.
2. Make one focused change.
3. Run the relevant build and tests; inspect the APK when packaging or size changes.
4. Separate source inspection, CI, automated tests, emulator tests, and physical-device tests.
5. Never claim an unrun test or unmeasured size improvement succeeded.
6. Compare like-for-like builds: same variant, ABI, toolchain, and measurement method.

## Keep docs current
After each code, configuration, dependency, or workflow change, update **status.md** and **CHANGELOG.md** in the same commit where practical. Update **context.md** only when durable project facts or decisions change. Keep **BASELINE.md** historical; add a new dated comparison rather than rewriting its measurements.

## Final report
State: **Changes · Verification · Build · Measured impact · Remaining issues**. Be concise and factual.