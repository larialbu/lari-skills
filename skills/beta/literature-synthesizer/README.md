# literature-synthesizer

Organize multiple papers, articles, or technical references into a comparative synthesis matrix, extracting methodologies, key results, convergences, divergences, and open gaps.

## Usage

Ask your agent:

```txt
/literature-synthesizer papers/
```

Or in Portuguese:

```txt
Sintetizar revisão bibliográfica dos artigos em docs/refs/ sobre chunking e reranking em RAG
```

## Requirements

- None (reads PDFs, markdown notes, or pasted abstracts/texts in the workspace).

## Example

**Input:** 5 papers/notes on RAG chunking and reranking strategies.

**Output (`docs/research/rag-chunking-synthesis.md`):**
- Source index (`[S1]`..`[S5]`).
- Comparative extraction matrix (methodology, datasets, exact `Recall@k` / `MRR` numbers, limitations).
- Thematic synthesis of convergences, divergences (e.g., latency vs. recall trade-offs), and open gaps.
