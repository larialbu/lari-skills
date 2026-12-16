# Context & Harness Audit Rubric

Evaluate each dimension and cite exact files, prompts, or tool schemas.

## 1. Context Budget & Signal-to-Noise
- **Check:** Are large docs, examples, or tool schemas injected into the always-on system prompt instead of loaded on demand?
- **Smell:** Conflicting rules, duplicated instructions across files, or >1,500 tokens of static boilerplate before the first user message.
- **Fix:** Move reference material behind explicit pointers (`SKILL.md` -> `STYLE.md` / `RUBRIC.md`); keep always-on rules to hard invariants.

## 2. Grounding & Anti-Hallucination
- **Check:** Does the prompt tell the agent what to do when required context is missing or a tool returns empty/ambiguous data?
- **Smell:** Open-ended instructions ("be helpful", "answer the user") with no rule to cite sources, verify file paths/symbols, or fail closed.
- **Fix:** Add explicit "verify before citing" and "ask or report missing data instead of guessing" invariants.

## 3. Tool & MCP Boundaries
- **Check:** Are read-only vs. mutating/external tools clearly separated? Are schemas minimal and unambiguous?
- **Smell:** Overlapping tools with similar descriptions, missing confirmation gates for destructive/external actions (emails, DB writes, deploys), or raw unbounded outputs flooding context.
- **Fix:** Narrow tool descriptions to non-overlapping scopes, require explicit confirmation for side effects, and truncate/summarize large tool outputs.

## 4. Memory Hygiene
- **Check:** Is there a clear split between **working context** (current task), **session state** (scratch files), and **long-term memory** (preferences/facts)?
- **Smell:** Dumping full logs or unverified intermediate guesses into long-term memory; no rule for updating stale facts.
- **Fix:** Persist only verified decisions/preferences; store intermediate artifacts in scoped scratch paths; define when memory is read vs. written.

## 5. Failure & Escalation Paths
- **Check:** What happens when an MCP times out, auth expires, or a loop hits N retries?
- **Smell:** Silent retries, infinite tool loops, or swallowed errors.
- **Fix:** Cap retries (e.g., max 2–3), surface exact error + blocked state to the user, and never bypass auth/permission boundaries.
