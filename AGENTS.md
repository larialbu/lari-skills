# AGENTS.md

## Installing the skills for someone

```sh
scripts/install.sh                    # every skill to ~/.gemini/antigravity/skills
scripts/install.sh <skill-name>       # specific skills only
scripts/install.sh --target claude    # install to ~/.claude/skills
```

- Ask which skills they want if they didn't say; each skill's `README.md` lists what it needs.
- By default, it copies each skill to `~/.gemini/antigravity/skills/<name>` (override with `SKILLS_DIR` or `--target`).
- Check prerequisites listed in each skill's `README.md` before installing. If a system tool is missing, tell the user how to install it; don't install system packages yourself.
- Never ask for API keys or secrets in chat or write them to tracked files.
- When finished, tell the user how to invoke each installed skill (from the **Try** column of `README.md`).

## Working on the skills

- Keep each skill atomic: one job, clear completion criteria per step, and reference details pushed to supporting files (e.g., `STYLE.md`, `SOURCES.md`, `scripts/`) behind a pointer from `SKILL.md`.
- Keep `SKILL.md` concise and agent-agnostic (standard YAML frontmatter `name` and `description`).
- Decisions are ADRs in `docs/adr/`.
- Adding a new skill:
  1. Copy `skills/_template/` to `skills/beta/<name>/`.
  2. Write `SKILL.md` (with `name` and `description` frontmatter, clear numbered steps, and completion criteria) and `README.md` (usage, requirements, example).
  3. Add a row to the Skills table in `README.md` and `README.pt-BR.md`, and update the skills badge count.
  4. Add an entry to `CHANGELOG.md`.
  5. Test the skill end to end on a real task before committing.
