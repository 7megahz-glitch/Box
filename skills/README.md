# Box Android — Agent Skills

This directory contains skill examples and authoring notes for the app's Agent Skills feature.

## Where skills live

- **Bundled app skills:** `Android/src/app/src/main/assets/skills/<skill-name>/`.
- **Repository examples:** `skills/built-in/` and `skills/featured/`.
- **Imported skills:** users can import a local skill folder or add one from a URL in the app.

The app loads bundled skills from its Android assets. The repository examples are authoring/reference material; they are not automatically copied into the app's assets. Some example files intentionally mirror bundled skills. Do not remove or synchronize duplicates without checking their role.

## Current availability

- Bundled skills are loaded from `Android/src/app/src/main/assets/skills`.
- Local-folder import and URL-based skill import are implemented.
- The remote featured-skill allowlist is currently disabled: `SKILL_ALLOWLIST_URL` is empty in `SkillManagerViewModel.kt`. The `skills/featured/` directory contains examples, but those examples are not automatically offered in the app's featured picker.

## Skill structure

A skill folder contains a `SKILL.md` file. JavaScript skills can also contain:

```text
skill-name/
├── SKILL.md
├── scripts/
│   └── index.html
└── assets/
    └── optional-ui.html
```

The Markdown file starts with YAML frontmatter containing at least:

```yaml
---
name: skill-name
description: Short description of the skill
---
```

The remaining Markdown contains instructions for the model.

## Supported skill types

### Text-only

Provide instructions in `SKILL.md`. No script is required.

### JavaScript

The app's `runJs` tool loads the skill's script through the app's WebView execution path. The script exposes `window.ai_edge_gallery_get_result` and returns a JSON string.

The result can contain:
- `result`: text shown in chat.
- `error`: an error message.
- `image`: image data for an image result.
- `webview`: a URL and optional aspect ratio for an interactive view.

The tool passes the skill name, script name, and JSON data. Use `index.html` as the script entry point unless the skill specifies another file.

### Secrets

A skill can request a secret using `require-secret: true` in its metadata. The app prompts the user and stores the value through its skill data store. Never put API keys or tokens in prompts, source examples, or public skill files.

### Native actions

The app exposes `runIntent`. The current `IntentHandler` implements only:
- `send_email`
- `send_sms`

Other native actions require an app-code change and must not be documented as supported until implemented.

## Add a skill

1. Create the skill folder and its `SKILL.md`.
2. For a JavaScript skill, add its script and any required assets.
3. Test the skill in the app using a supported local import or URL import.
4. Verify script paths, returned JSON, secrets handling, and any interactive output.

The URL importer fetches `SKILL.md` from the skill folder URL. The local importer reads `SKILL.md` from a selected folder and copies the skill into app storage.

## Source of truth

Check these files before changing the skill format or runtime:
- `Android/src/app/src/main/java/com/google/ai/edge/gallery/customtasks/agentchat/AgentTools.kt`
- `Android/src/app/src/main/java/com/google/ai/edge/gallery/customtasks/agentchat/SkillManagerViewModel.kt`
- `Android/src/app/src/main/java/com/google/ai/edge/gallery/customtasks/agentchat/IntentHandler.kt`
- `Android/src/app/src/main/assets/skills/`

Runtime code outranks this guide. Update this document when the implementation changes.
