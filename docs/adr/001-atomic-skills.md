# ADR 001: Atomic skills

| Status | Date | Deciders |
|---|---|---|
| Accepted | 2026-12-16 | Larissa Albuquerque |

## Context
Bundled workflows (one large plugin that runs an entire process end-to-end) are hard to adapt and reuse: you either take all of it or none of it.

## Decision
- **One job per skill.** Each skill does one well-defined task.
- **Skills meet at files, not calls.** If one skill produces an output that another can consume, they communicate through plain files on disk rather than coupling their internal steps.
- **Explicit invocation by default.** Skills are kept focused so they don't bloat context or trigger unpredictably.

## Alternatives considered
| Option | Why not |
|---|---|
| Monolithic end-to-end skills | Hard to swap a single step or reuse parts independently |
| Tightly coupled skill chains | Breaking one step breaks the whole pipeline |

## Consequences
Skills can be installed and composed independently. Each new skill must stand alone and read/write plain files when composing.
