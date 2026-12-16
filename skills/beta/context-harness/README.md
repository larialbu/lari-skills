# context-harness

Audit prompts, agent instructions, MCP/tool definitions, and memory setups to design an efficient context engineering harness that reduces hallucinations and enforces clear boundaries.

## Usage

Ask your agent:

```txt
/context-harness audit the prompts and MCP config in src/agent/
```

Or in Portuguese:

```txt
Revisar o harness e engenharia de contexto dos prompts em src/agent/
```

## Requirements

- None (reads your prompt files, rules, or MCP config in the workspace).

## Example

**Input:** An agent with a 4,000-token system prompt, 18 overlapping MCP tools, and frequent hallucinations on missing DB records.

**Output:**
- Scorecard across the 5 rubric dimensions (`Context Budget`, `Grounding`, `Tool & MCP Boundaries`, `Memory Hygiene`, `Failure Paths`).
- Prioritized fixes: split static docs into on-demand skills, add fail-closed grounding rule for empty DB results, gate write MCPs, and cap tool output size.
