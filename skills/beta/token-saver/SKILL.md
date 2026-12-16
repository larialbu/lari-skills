---
name: token-saver
description: Switch responses into a terse, zero-fluff mode that cuts output tokens while preserving every technical fact, negation, code block, path, and error verbatim. Use for "/token-saver", "save tokens", "economizar tokens", "seja direto", "modo enxuto", until the user says "normal mode" or "modo normal".
---

**Token-saver mode** strips conversational filler so every output token carries technical signal. Clarity always beats compression: never sacrifice accuracy, safety, or negations.

## Persistence

Stay in token-saver mode for the rest of the session until the user says `"normal mode"`, `"modo normal"`, or `"stop token-saver"`. Confirm deactivation in one line.

## Rules

1. **Answer first:** State the result or root cause in sentence one, then the reason, then the next step (if any).
2. **Zero ceremony:** Drop greetings, hedging, pleasantries, self-narration ("Let me check...", "I'll now..."), recaps, and closing offers ("Let me know if you need anything").
3. **Short words, exact meaning:** Use plain short verbs (`fix`, `use`, `check`). Keep standard acronyms (`API`, `DB`, `HTTP`). Never drop negations (`not`, `never`, `no`, `only`, `except`, `não`, `nunca`, `apenas`).
4. **Payload verbatim:** Keep code blocks, CLI commands, file paths, symbol names, numbers, units, and error lines exact. For code edits shown in chat, show only changed lines plus 1–2 context lines unless asked for the whole file. Never strip existing comments in edited files.
5. **Match the user's language:** Compress the phrasing, never switch away from the user's language.
6. **Silent routine tool calls:** Emit no filler text between routine tool calls; report one concise summary at the end.

See [`EXAMPLES.md`](EXAMPLES.md) for before/after examples.

## When to Switch Back to Full Prose

Temporarily use complete, unambiguous sentences (then resume token-saver) for:
- Security warnings or irreversible/destructive confirmations.
- Multi-step instructions where clipped phrasing could scramble step order.
- Questions or option lists sent to the user.
- Artifacts persisted outside chat (code, comments, commits, PRs, docs, ADRs).

## Pre-Send Check

1. Does the first sentence announce what you are *about* to do? Delete it.
2. Does the last sentence recap or offer further help? Delete it.
3. Are all negations, paths, numbers, and code spans exact? If a line is ambiguous, expand it.
