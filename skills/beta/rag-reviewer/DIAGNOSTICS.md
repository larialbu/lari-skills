# RAG Pipeline Diagnostics

Use this checklist to isolate whether a failure happens at **ingestion**, **retrieval**, or **generation**.

## 1. Chunking & Document Parsing
- **Broken structure:** Fixed-character splitting cuts tables, code blocks, or headings in half -> switch to structure-aware splitting (Markdown headers, AST/function boundaries, table-preserving parsers) or parent-child chunking (small child chunks for search, larger parent window for generation).
- **Chunk too large / too small:** Huge chunks (>1,500 tokens) dilute embeddings; tiny chunks (<100 tokens) lose surrounding context -> match chunk size to query granularity and verify overlap (10–15%).
- **Dirty extraction:** PDF headers/footers, navbars, or boilerplate repeated in every chunk -> strip boilerplate before embedding.

## 2. Metadata & Indexing
- **Missing filters:** Multi-tenant, multi-version, or time-sensitive docs retrieved without `tenant_id`, `version`, or `updated_at` filters -> enforce metadata pre-filtering at query time.
- **No source provenance:** Chunks lack `source_url`, `file_path`, or `section` -> store provenance in metadata so the generator can cite and deduplicate.
- **Stale index:** Updates/deletes in source docs don't propagate -> add `content_hash` + `updated_at` upsert/delete pipeline.

## 3. Retrieval & Reranking
- **Exact-match blind spots:** Dense-only search misses IDs, error codes, SKUs, or function names -> use **hybrid search** (BM25/sparse + dense) with Reciprocal Rank Fusion (RRF).
- **Vocabulary mismatch:** User asks in colloquial terms while docs use formal jargon -> add query rewriting or HyDE only if latency budget allows.
- **Noisy top-k:** Relevant chunk is at rank 12 while `top_k=5` -> retrieve broader (`top_k=20–40`) and apply a **cross-encoder reranker** down to final `top_n=5–8`.

## 4. Context Assembly & Generation
- **Lost in the middle:** Best chunks buried in the middle of a long prompt -> order by relevance score (or place highest-signal chunks at edges) and deduplicate overlapping chunks.
- **No abstention rule:** Model answers from parametric memory when `top_k` is empty or below threshold -> set a minimum similarity/rerank threshold and instruct the model to say "not found in sources" when below it.

## 5. Evaluation Separation
Never debug RAG with end-to-end vibes alone:
1. **Retrieval eval (no LLM):** Given a golden query + expected doc/chunk IDs, measure `Recall@k` and `MRR`. If the right chunk isn't in `top_k`, no prompt tweak will fix it.
2. **Generation eval (LLM-as-judge or human):** Given retrieved chunks + answer, measure **Faithfulness** (every claim supported by chunks) and **Answer Relevance** (actually answers the question).
