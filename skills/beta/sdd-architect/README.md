# sdd-architect

Transform a vague project or feature idea into structured Spec-Driven Development documents (`spec.md`, `requirements.md`, and `context-architecture.md`) before any code is written.

## Usage

Ask your agent:

```txt
/sdd-architect I want to build an autonomous support triage agent that reads tickets, checks Notion docs, and drafts replies
```

Or in Portuguese:

```txt
Gerar arquitetura SDD para um agente de triagem de suporte que lê tickets, consulta o Notion e sugere respostas
```

## Requirements

- None (works in any coding agent).

## Example

**Input:** "I want an agent that reviews PRs for security issues."

**Output in `docs/sdd/pr-security-reviewer/`:**
- `spec.md` — scope, PR diff inputs, severity rubric, failure modes (rate limits, truncated diffs), acceptance criteria.
- `requirements.md` — `FR-01..FR-05` and `NFR-01..NFR-03` with verifiable targets.
- `context-architecture.md` — always-on rules, on-demand OWASP checklist, read-only `gh` tool boundary, and grounding rules.
