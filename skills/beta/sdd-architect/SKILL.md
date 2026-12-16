---
name: sdd-architect
description: Transform a vague project or feature idea into structured Spec-Driven Development documents (spec.md, requirements.md, and context-architecture.md) before any code is written. Use for "/sdd-architect", "spec this out", "gerar arquitetura SDD", "especificar projeto", or when starting a new agent/software project from an unclear brief.
---

An **SDD architect** turns an ambiguous idea into a concrete, testable specification package before implementation begins. No application code is written.

## Steps

1. **Extract intent and boundaries**
   - Read the user's prompt and any existing docs/repo files they point to.
   - If critical constraints are missing (target users, core problem, non-goals, or runtime/stack constraints), ask at most 3–5 focused questions before drafting.
   - Done when: you can state the problem, primary user, success metric, and explicit non-goals in 4 bullets.

2. **Draft `spec.md`**
   - Write the technical specification following the `spec.md` structure in [`TEMPLATES.md`](TEMPLATES.md): Problem, Goals & Non-Goals, System Boundaries, Core Flows, Data Contracts, Failure Modes, and Acceptance Criteria.
   - Done when: every core flow has explicit inputs, outputs, and at least one failure mode.

3. **Draft `requirements.md`**
   - Write functional and non-functional requirements following [`TEMPLATES.md`](TEMPLATES.md), each with a unique ID (`FR-01`, `NFR-01`) and verifiable acceptance criteria.
   - Done when: every requirement is testable without guessing what "good" means.

4. **Draft `context-architecture.md`**
   - Define the AI/agent context layout following [`TEMPLATES.md`](TEMPLATES.md): what lives in system instructions, what is loaded on demand (skills/tools/MCPs), memory boundaries, and what is explicitly excluded from context.
   - Done when: every component in `spec.md` maps to a clear context source or tool boundary.

5. **Save and review**
   - Save the three files in the target directory (default: `docs/sdd/<slug>/`).
   - Present a short summary of the files created, open assumptions, and the recommended first implementation slice.
   - Done when: all three files exist on disk and the summary is in chat.
