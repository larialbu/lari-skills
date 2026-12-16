# video-edit-style

Maintain a living `edit-style.md` guide for short-form tech videos: calibrate visual and pacing rules from reference clips, apply them to new edits with 9:16 safe-zone and cut checks, and log corrections so mistakes never repeat.

## Usage

Calibrate from reference videos:

```txt
/video-edit-style calibrate from clips/ref1.mp4 clips/ref2.mp4 clips/ref3.mp4
```

Apply to a new video or log a correction (PT-BR):

```txt
Editar videos/docker-oom.mp4 seguindo edit-style.md. CTA: "DOCKER". Esconder tokens do terminal.
```

```txt
Registrar correção no edit-style.md: não usar card branco genérico nas transições porque quebra o visual limpo.
```

## Requirements

- None for style-guide management and edit planning; video/audio inspection tools (e.g., `ffmpeg`) are helpful when checking local media files.

## Example

**Input:** 3 reference clips + request to log a caption-position fix.

**Output:**
- Populated `edit-style.md` with palette, typography, 9:16 safe zones, glossary, and SFX mix.
- Test frame spec for approval, plus an updated `Do Not Repeat` rule and changelog entry when corrections are logged.
