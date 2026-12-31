# Agent instructions — Box Android

This file is the entry point for every coding agent working in this repository.

## Read before acting

Read these files in order:

1. sysprompt.md — operating rules and required workflow.
2. context.md — product mission, architecture, constraints, and verified repository facts.
3. memory.md — durable user decisions and preferences.
4. status.md — current verified state, blockers, and next tasks.
5. BASELINE.md — measured ARM64 APK baseline and build details.

The live source, build files, workflow logs, and test results always take precedence over stale documentation.

## Mandatory rules

- Work only on this Box repository: https://github.com/7megahz-glitch/Box.
- Inspect the current branch, latest commit, changed files, and repository state before editing. Never assume a previous checkout or commit is current.
- Use `optimize/apk-size-audit` as the active development branch. Treat `main` as the preserved reference/backup branch; do not modify it unless the user explicitly authorizes a specific change. Do not change the repository default branch without explicit approval.
- Do not use CodeAssist unless the user explicitly requests it.
- Do not confuse Box with the separate Windscribe Zero project. The Quick Settings tile discussed in older conversations belongs to Windscribe Zero, not Box.
- Preserve the existing application and architecture. Do not rewrite the app or replace local inference with cloud services.
- Preserve local AI, model import/download, useful AI features, encrypted chat history, security protections, and native backend compatibility.
- Never remove a library, backend, model, feature, permission, or dependency based only on its size or name. Trace references and runtime dependencies, measure APK impact, and get approval before a risky feature removal.
- Never delete user data or downloaded models.
- Never overwrite user changes, reset branches, force-push, delete branches, commit, or publish without authorization. Use a fast-forward update with an expected-head check for authorized GitHub edits.
- Ask one short question when a requirement is ambiguous and a wrong assumption could cause a material or destructive change.
- Do not claim a build, test, install, or runtime behavior succeeded unless its result was actually observed.

## Documentation synchronization — required after every change

After each code, configuration, dependency, build, or workflow change:

1. Update status.md with the change, verification performed, and any remaining uncertainty.
2. Add an entry to CHANGELOG.md.
3. Update context.md if a durable architecture fact, verified project fact, or project decision changed.
4. Update memory.md if a durable user decision or preference changed.
5. Update sysprompt.md or this file only if the agent operating rules changed.

Keep relevant documentation updates in the same commit as the implementation change whenever possible. Do not create speculative status entries. Record failed builds and unresolved problems as well as successes. Do not edit historical baseline measurements to make a later build look comparable; add a new dated measurement instead.

## Completion report

For each completed task, report briefly:

- Changes
- Verification actually performed
- Build result
- Measured impact, if applicable
- Remaining issues / unverified behavior

See sysprompt.md for the full workflow and optimization rules.
