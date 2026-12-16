# Collaboration & Visibility Playbook

## 1. Living Documentation (Anti-Rot Rules)
Only create a doc if it has an **owner** and an **update trigger**:
- **Entry point (`README.md`):** What this is, current status, who owns it, how to run/use it in 5 minutes.
- **Contribution guide (`CONTRIBUTING.md`):** How to propose changes (issue/RFC first vs. direct PR), review SLA, definition of done.
- **Decision log (`docs/adr/`):** Short 1-page ADRs for architectural/process choices that are expensive to reverse.
- **Project pulse (`docs/STATUS.md` or pinned tracker):** Current milestone, active workstreams, blockers, next demo date.

## 2. InnerSource Practices
- **Discoverability:** Clear module owners (`CODEOWNERS` or owner table) and `good-first-issue` / scoped entry tasks.
- **Transparent decisions:** Discuss trade-offs in PRs/issues/ADRs rather than private DMs.
- **Safe contribution:** Fast local checks + clear PR template (What, Why, How tested, Screenshots/Logs).

## 3. Lightweight Rituals
- **Async Weekly Pulse (10 min write, 2 min read):** Shipped -> Next -> Blockers -> Decisions needed.
- **Demo / Review Cadence (biweekly or per milestone):** Show working outputs, not slide decks.
- **Blocker Escalation Rule:** If blocked >24h, tag the owner publicly in the thread/issue with what was tried.

## 4. Progress Metrics (Outcome > Activity)
Choose 3–5 max:
- **Delivery:** Milestone burn-up or completed deliverables vs. committed scope.
- **Flow:** PR/review turnaround time, mean time to unblock.
- **Adoption / Health:** Active contributors outside core team, onboarding time for first PR, doc freshness.
