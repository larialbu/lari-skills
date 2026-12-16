---
name: video-edit-style
description: Maintain a living video editing style guide (edit-style.md), calibrate visual/pacing rules from reference videos, apply them to new edits with safe-zone and cut checks, and log corrections so mistakes never repeat. Use for "/video-edit-style", "learn my editing style", "meu estilo de edição", "editar vídeo no meu estilo", or "registrar correção de edição".
---

A **video edit style** manager keeps a single living style file (`edit-style.md`, bootstrapped from [`STYLE-TEMPLATE.md`](STYLE-TEMPLATE.md)) so every short-form video stays consistent without re-explaining preferences.

## Steps

1. **Detect workflow & load `edit-style.md`**
   - Look for `edit-style.md` in the target video folder (or create it from [`STYLE-TEMPLATE.md`](STYLE-TEMPLATE.md) if absent).
   - Route to the matching mode: **Calibrate**, **Edit**, or **Record Rule**.
   - Done when: `edit-style.md` is loaded and the active mode is clear.

2. **Execute the mode**
   - **Calibrate (from reference videos):** Inspect the 2–3 reference videos/frames for typography, palette, caption pacing, cut rhythm, overlay triggers, and sound levels. Ask the user for anything not visible instead of guessing, update `edit-style.md`, and render/describe a **test frame** (title + caption) for approval before touching any edit.
   - **Edit (a new video):** Apply `edit-style.md` to the source video, topic, CTA keyword, and redaction list (hide private info). Trim silences while verifying word boundaries aren't clipped, respect 9:16 platform safe zones, generate any requested overlays as transparent HTML using the guide's palette/fonts, and run the **Pre-Export Gate** in [`STYLE-TEMPLATE.md`](STYLE-TEMPLATE.md).
   - **Record Rule (feedback loop):** Fix the reported issue, then append a concise rule + reason to the **Do Not Repeat** and **Changelog** sections of `edit-style.md`.
   - Done when: the mode's deliverable (approved test frame, verified preview/edit plan, or updated `edit-style.md`) is complete.

3. **Close with verification**
   - Summarize what was applied or updated in `edit-style.md`, and list any Pre-Export Gate items that still require human audio/visual sign-off.
   - Done when: the summary is in chat and `edit-style.md` reflects all approved rules.
