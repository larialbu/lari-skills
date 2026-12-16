---
name: literature-synthesizer
description: Organize multiple papers, articles, or technical references into a structured synthesis matrix extracting methodologies, key results, and points of convergence/divergence across authors. Use for "/literature-synthesizer", "synthesize these papers", "revisão bibliográfica", "comparar artigos", or when summarizing multiple studies or technical references.
---

A **literature synthesizer** turns a set of papers, PDFs, notes, or technical references into a rigorous comparative synthesis — never inventing citations, metrics, or claims not present in the provided sources.

## Steps

1. **Collect and index sources**
   - Read every paper, markdown note, bibtex entry, or URL/text provided by the user.
   - Assign each source a short cite key (e.g., `[AuthorYear]` or `[S1]`) and verify title, year, and scope.
   - If a source is unreadable or truncated, flag it explicitly instead of guessing its contents.
   - Done when: every source is listed with its cite key and verified scope.

2. **Extract per-source structured data**
   - For each source, extract: **Research Question / Problem**, **Methodology / Architecture**, **Dataset / Context**, **Key Results (with exact numbers/metrics)**, and **Limitations**, following [`MATRIX.md`](MATRIX.md).
   - Done when: the extraction table covers every readable source without unverified claims.

3. **Synthesize convergences, divergences & gaps**
   - Group findings thematically rather than paper-by-paper:
     - **Points of convergence:** where authors agree and replicate findings.
     - **Points of divergence:** conflicting results, trade-offs, or methodological disagreements (citing both sides).
     - **Open gaps:** what remains untested or unresolved across the corpus.
   - Done when: every synthesis claim cites the exact source keys (`[S1]`, `[S2]`) that support it.

4. **Save and present**
   - Save the synthesis to a file if requested or in `docs/research/<slug>-synthesis.md`, and present an executive summary in chat.
   - Done when: the comparative matrix, thematic synthesis, and source list are delivered.
