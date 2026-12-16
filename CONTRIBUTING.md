# Contributing

## Development

```sh
scripts/install.sh                 # install your working copy to Antigravity
scripts/install.sh --target claude # or install to Claude Code
```

## How changes are made

- A new skill ships as `skills/beta/<name>/` with `SKILL.md` and `README.md` (usage, requirements, an example), plus its row in the Skills table of `README.md` and `README.pt-BR.md`.
- Keep `SKILL.md` small and focused on steps with clear completion criteria; move long examples, style guides, or scripts into separate files inside the skill folder.
- Run the skill end to end on a real example before committing.
- Keep each skill atomic and open source by default ([ADR 001](docs/adr/001-atomic-skills.md), [ADR 003](docs/adr/003-open-source-by-default.md)).
