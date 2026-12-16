# rag-reviewer

Diagnose retrieval, chunking, metadata, and generation failures in a RAG pipeline and recommend concrete fixes plus a separated retrieval/generation evaluation plan.

## Usage

Ask your agent:

```txt
/rag-reviewer inspect src/rag/ and tell me why queries about error codes fail
```

Or in Portuguese:

```txt
Revisar o pipeline RAG em src/rag/ e diagnosticar falhas de recuperação
```

## Requirements

- None (reads your RAG ingestion, retriever, and eval files in the workspace, or analyzes logs/configs you paste).

## Example

**Input:** A RAG pipeline over API docs using `chunk_size=2000`, dense-only embeddings, `top_k=4`, and no metadata filters.

**Output:**
- Root causes: dense-only search misses exact error codes; 2000-char fixed chunks split API examples; no `api_version` pre-filter.
- Fixes: hybrid search (BM25 + dense) with `top_k=25` + rerank to `5`, Markdown-header + code-block-aware chunking, `api_version` + `doc_type` metadata filters.
- Eval plan: 25-query golden set measuring `Recall@5` and `Faithfulness` separately.
