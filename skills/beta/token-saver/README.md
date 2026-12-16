# token-saver

Switch agent responses into a terse, zero-fluff mode that cuts output tokens while preserving every technical fact, negation, code block, file path, and error verbatim.

## Usage

Ask your agent:

```txt
/token-saver
```

Or in Portuguese:

```txt
Ativar modo economizar tokens
```

To turn it off:

```txt
normal mode
```

## Requirements

- None.

## Example

**Before:** "Sure! I'd be happy to help. The bug is likely in `src/auth.ts` where `<` is used instead of `<=`. Let me know if you'd like me to update it!"

**After:** "Bug in `src/auth.ts`: expiry check uses `<` instead of `<=`."
