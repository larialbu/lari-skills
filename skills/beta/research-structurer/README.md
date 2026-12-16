# research-structurer

Transform loose notes or an initial idea into a structured research, TCC, or dissertation project proposal with a clear research question, literature gap, objectives, and methodology.

## Usage

Ask your agent:

```txt
/research-structurer notes/tcc-ideas.md
```

Or in Portuguese:

```txt
Estruturar projeto de pesquisa para minha dissertação sobre detecção de alucinações em RAG clínico
```

## Requirements

- None (reads your notes/drafts in the workspace or works from a prompt).

## Example

**Input:** Loose notes about wanting to compare hybrid search vs. graph RAG for Portuguese legal documents.

**Output (`docs/research/legal-rag-proposal.md`):**
- Narrowed research question + gap in Portuguese legal retrieval evaluation.
- 1 General Objective + 4 Specific Objectives mapped to datasets, baselines, and metrics (`Recall@k`, `Faithfulness`, human legal review).
- Scope boundaries and feasibility risks.
