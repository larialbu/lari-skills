# SDD Architect Templates

Use these structures when generating the three Spec-Driven Development documents. Keep sections concise and concrete; omit nothing that defines a boundary or failure mode.

## 1. `spec.md`

```markdown
# <Project / Feature Name> — Technical Spec

## Problem
What is broken or missing today, and for whom.

## Goals & Non-Goals
- **Goals:** measurable outcomes.
- **Non-Goals:** what this version explicitly will NOT do.

## System Boundaries & Interfaces
- **Inputs:** triggers, payloads, user actions.
- **Outputs:** artifacts, API responses, side effects.
- **Dependencies:** external services, MCPs, models, storage.

## Core Flows
1. **<Flow name>:** Step-by-step happy path + data contracts.

## Failure Modes & Recovery
| Failure | Detection | Fallback / Recovery |
|---|---|---|

## Acceptance Criteria
- [ ] Verifiable condition 1
```

## 2. `requirements.md`

```markdown
# <Project / Feature Name> — Requirements

## Functional Requirements
| ID | Requirement | Acceptance Criteria | Priority |
|---|---|---|---|
| FR-01 | ... | ... | Must |

## Non-Functional Requirements
| ID | Category (Latency / Cost / Security / Observability) | Target | How to Verify |
|---|---|---|---|
| NFR-01 | ... | ... | ... |

## Open Assumptions
- Assumption 1 (and what changes if it's false)
```

## 3. `context-architecture.md`

```markdown
# <Project / Feature Name> — Context Architecture

## Context Budget & Layers
- **Always-on (System / Rules):** minimal invariants (<500 tokens).
- **On-demand (Skills / Docs):** loaded only when task matches.
- **Runtime state (Memory / Files):** persisted between turns/sessions.

## Tool & MCP Boundaries
| Tool / MCP | Allowed Actions | Forbidden / Guarded Actions |
|---|---|---|

## Anti-Hallucination & Grounding Rules
- Sources of truth the agent must cite or verify before acting.
- What the agent must do when context is missing (ask vs. fail closed).
```
