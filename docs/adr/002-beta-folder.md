# ADR 002: Everything starts in beta

| Status | Date | Deciders |
|---|---|---|
| Accepted | 2026-12-16 | Larissa Albuquerque |

## Context
Skills are used daily and evolve quickly, but it is still useful to version, install, and share them right away.

## Decision
- **All skills live in `skills/beta/`** until they stabilize.
- **Graduation:** used across 3+ different projects, 2 weeks without major structural changes, and nothing tied to personal paths, accounts, or machine-specific setup.

## Alternatives considered
| Option | Why not |
|---|---|
| Publish only finished skills | Delays usage and iteration |
| Per-skill version numbers | Unnecessary overhead for small atomic skills; the folder signals maturity |

## Consequences
Names and supporting files may evolve while in `skills/beta/`; the README states this up front.
