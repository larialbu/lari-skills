<p align="center"><img alt="Agent Skills" src="https://img.shields.io/badge/Agent-skills-D97757?style=flat-square&labelColor=1B2632"> <img alt="Skills" src="https://img.shields.io/badge/skills-13-2F8A5B?style=flat-square&labelColor=1B2632"> <img alt="Status beta" src="https://img.shields.io/badge/status-beta-B87A12?style=flat-square&labelColor=1B2632"> <a href="LICENSE"><img alt="MIT license" src="https://img.shields.io/badge/license-MIT-8A6A3F?style=flat-square&labelColor=1B2632"></a></p>

<p align="center"><a href="README.pt-BR.md">Português</a></p>

**Atomic AI agent skills I actually use.** Each one does one job, so you install only what you need, slot it into your workflow, and adapt it. Open source and local by default; paid services are an option, never a requirement.

> Everything here is **beta**: skills are used daily and evolve continuously. Names and files may move.

## Skills

| Skill | Job | Try |
|---|---|---|
| **AI Engineering & Agents** | | |
| [`sdd-architect`](skills/beta/sdd-architect) | Turn a vague idea into `spec.md`, `requirements.md`, and `context-architecture.md` before coding. | `/sdd-architect support triage agent` |
| [`context-harness`](skills/beta/context-harness) | Audit prompts, MCP/tool boundaries, and memory to reduce hallucinations and bloat. | `/context-harness src/agent/` |
| [`rag-reviewer`](skills/beta/rag-reviewer) | Diagnose RAG retrieval failures and propose chunking, metadata, and eval fixes. | `/rag-reviewer src/rag/` |
| **Research & Collaboration** | | |
| [`research-structurer`](skills/beta/research-structurer) | Turn loose notes into a structured research/thesis proposal (problem, objectives, methods, gaps). | `/research-structurer notes.md` |
| [`collab-visibility`](skills/beta/collab-visibility) | Set up living docs, InnerSource workflows, lightweight rituals, and progress metrics. | `/collab-visibility` |
| [`literature-synthesizer`](skills/beta/literature-synthesizer) | Extract methodologies, results, convergences, and divergences across multiple papers/refs. | `/literature-synthesizer papers/` |
| **Community & Tech Events** | | |
| [`hackathon-architect`](skills/beta/hackathon-architect) | Design a full hackathon/ideathon: schedule, challenges, judging rubric, and host scripts. | `/hackathon-architect 24h AI hack` |
| [`cfp-curator`](skills/beta/cfp-curator) | Evaluate CFP proposals, balance track seniority, and coach first-time speaker abstracts. | `/cfp-curator submissions.csv` |
| **Tech Content & Career** | | |
| [`tech-content-scripter`](skills/beta/tech-content-scripter) | Turn complex infra/AI topics into cliché-free Reels or technical Carousel scripts. | `/tech-content-scripter Docker OOM` |
| [`socratic-code-mentor`](skills/beta/socratic-code-mentor) | Guide juniors/students through code reviews with Socratic questions instead of ready answers. | `/socratic-code-mentor UserList.tsx` |
| [`video-edit-style`](skills/beta/video-edit-style) | Maintain a living `edit-style.md` guide, calibrate from clips, and log edit corrections. | `/video-edit-style calibrate clips/` |
| **Study & Learning** | | |
| [`lesson`](skills/beta/lesson) | Single self-contained HTML lesson: world map, problem -> failure -> root cause -> concept, from primary sources. | `/lesson idempotency keys` |
| **Workflow & Productivity** | | |
| [`token-saver`](skills/beta/token-saver) | Terse, zero-fluff response mode that cuts output tokens while keeping every technical fact verbatim. | `/token-saver` |

Each skill's folder has its own `README.md` with usage, requirements, and an example.

## Install

```sh
git clone https://github.com/larialbu/lari-skills && cd lari-skills
scripts/install.sh                 # every skill (defaults to Antigravity)
scripts/install.sh <skill-name>    # or only the ones you want
```

By default, `scripts/install.sh` installs into `~/.gemini/antigravity/skills` (Antigravity). You can target any agent or custom directory:

```sh
SKILLS_DIR=~/.claude/skills scripts/install.sh   # Claude Code
scripts/install.sh --target claude               # shortcut for ~/.claude/skills
scripts/install.sh --target antigravity          # shortcut for ~/.gemini/antigravity/skills
```

Or ask your AI coding agent:

```txt
Install the skills from this repository for me, following its AGENTS.md.
```

## Architecture

| Concern | How | Decision |
|---|---|---|
| One job per skill | Skills compose through plain files, never through each other's internal steps | [ADR 001](docs/adr/001-atomic-skills.md) |
| Maturity | Every skill starts in `skills/beta/` and graduates when its steps stabilize | [ADR 002](docs/adr/002-beta-folder.md) |
| Dependencies | Open source and local by default; paid services are always optional | [ADR 003](docs/adr/003-open-source-by-default.md) |
| New skill | One folder in `skills/beta/<name>/` with `SKILL.md` and `README.md` | [Contributing](CONTRIBUTING.md) |

```
skills/beta/<name>/   SKILL.md · README.md · supporting files
skills/_template/     Starter template for new skills
scripts/install.sh    Copies skills to ~/.gemini/antigravity/skills (or SKILLS_DIR)
docs/                 ADRs and documentation
```

## Links

[ADRs](docs/adr) · [Changelog](CHANGELOG.md) · [Contributing](CONTRIBUTING.md) · [AGENTS.md](AGENTS.md) · MIT license.
