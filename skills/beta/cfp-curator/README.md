# cfp-curator

Evaluate Call for Papers (CFP) submissions, balance track topics and seniority levels in a schedule, and help first-time speakers structure strong talk abstracts.

## Usage

Curate a batch of proposals:

```txt
/cfp-curator review submissions.csv for a 6-slot AI & Cloud meetup track
```

Or coach a speaker in Portuguese:

```txt
Ajude um palestrante iniciante a estruturar um abstract de 25 min sobre erros reais ao colocar um agente MCP em produção
```

## Requirements

- None (reads your CSV/Markdown/JSON proposals in the workspace or works from pasted text).

## Example

**Input:** 12 CFP submissions for a 6-talk community event.

**Output:**
- Scored evaluation table (Clarity, Takeaway, Depth, Originality).
- Recommended 6-talk lineup balanced across Beginner (2), Intermediate (3), and Advanced (1), including 2 first-time speakers.
- Constructive feedback notes for non-selected proposals.
