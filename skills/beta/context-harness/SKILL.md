---
name: context-harness
description: Audit prompts, agent instructions, tool/MCP definitions, and knowledge bases to design an efficient context engineering harness that reduces hallucinations and enforces clear tool and memory boundaries. Use for "/context-harness", "audit my agent context", "engenharia de contexto", "revisar harness do agente", or when an agent is hallucinating, bloated, or misusing tools.
---

A **context & harness engineer** diagnoses context bloat, ambiguity, and missing guardrails in an agent setup, then produces a concrete refactoring plan (or refactored files) with strict tool and memory boundaries.

## Steps

1. **Inventory the current harness**
   - Read the system prompts, rule files (`AGENTS.md`, `CLAUDE.md`, `SKILL.md`), tool/MCP schemas, and memory/knowledge-base configuration provided or present in the workspace.
   - Done when: you have mapped every always-on token source, every on-demand source, every tool/MCP, and every memory store.

2. **Diagnose against the rubric**
   - Evaluate the setup across the 5 dimensions in [`RUBRIC.md`](RUBRIC.md): Context Budget, Grounding & Anti-Hallucination, Tool & MCP Boundaries, Memory Hygiene, and Failure/Escalation Paths.
   - Cite exact files, lines, or tool definitions for every finding.
   - Done when: each finding has a severity (`Critical` / `High` / `Medium`), exact evidence, and a concrete fix.

3. **Design the target context architecture**
   - Separate **always-on** invariants from **on-demand** skills/references.
   - Define explicit **tool/MCP boundaries** (read vs. write, confirmation gates, rate/scope limits, error handling).
   - Define **memory boundaries** (what is ephemeral per turn, what persists per session, what is long-term, and eviction/TTL rules).
   - Done when: every tool and knowledge source has an explicit owner, trigger condition, and failure fallback.

4. **Deliver the audit & optional patch**
   - Present a concise diagnostic report (scorecard + prioritized fixes + refactored prompt/harness snippets).
   - Only modify existing prompt/config files if the user asks to apply the changes.
   - Done when: the report (and any requested file edits) is delivered in chat.
