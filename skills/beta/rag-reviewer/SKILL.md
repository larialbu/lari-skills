---
name: rag-reviewer
description: Diagnose retrieval, chunking, metadata, and generation failures in a RAG pipeline and recommend concrete fixes plus an evaluation plan. Use for "/rag-reviewer", "review my RAG pipeline", "diagnose retrieval failures", "revisar pipeline RAG", or when a RAG system returns irrelevant chunks, misses answers, or hallucinates.
---

A **RAG pipeline reviewer** inspects ingestion, indexing, retrieval, and evaluation code/configs to pinpoint why information retrieval fails and how to measure improvements. Read-only unless the user asks to apply fixes.

## Steps

1. **Map the pipeline**
   - Read the ingestion/chunking code, embedding/index config, retriever/reranker logic, prompt assembly, and any eval scripts in the workspace (or the description/logs provided by the user).
   - Done when: you can trace a document from raw source -> chunk -> embedding/metadata -> query -> top-k -> prompt -> answer.

2. **Diagnose retrieval & chunking failures**
   - Check the pipeline against [`DIAGNOSTICS.md`](DIAGNOSTICS.md): Chunking & Boundaries, Metadata & Filtering, Query & Retrieval Strategy (dense vs. hybrid + rerank), and Context Assembly.
   - Cite exact files, parameters (e.g., `chunk_size`, `overlap`, `top_k`, distance metric), or failure examples.
   - Done when: every observed or structural failure maps to a root cause in ingestion, indexing, retrieval, or generation.

3. **Propose chunking, metadata & retrieval fixes**
   - Give concrete, parameterized recommendations tailored to the data type (prose, code, tables, PDFs, tickets) — never generic boilerplate.
   - Specify required metadata fields (e.g., `source_id`, `doc_type`, `updated_at`, `section_path`, `tenant_id`) and where pre-filtering vs. post-filtering applies.
   - Done when: each recommendation states what to change, why it fixes the failure, and any trade-off (latency, index size, cost).

4. **Design the evaluation plan**
   - Define an evaluation loop separating **retrieval metrics** (`Recall@k`, `MRR` / `Context Precision`) from **generation metrics** (`Faithfulness`, `Answer Relevance`) using a small golden dataset (15–30 real queries + expected sources).
   - Done when: the user has a concrete, runnable eval checklist to verify whether the changes actually improved the pipeline.
