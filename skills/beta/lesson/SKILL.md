---
name: lesson
description: Write a single self-contained HTML lesson that teaches one concept from first principles, starting with a world map and climbing from real scenario, failure, and root cause to the technical name and solution—grounded strictly in primary sources read on the spot. Use for "/lesson", "teach me", "explicar conceito em HTML", "aula visual sobre…", or when studying a technical concept in depth.
---

A **lesson** builds one self-contained HTML page (`lessons/<slug>.html`) that makes a single concept unavoidable: the learner sees *why* it had to be invented before hearing its technical name.

## Steps

1. **Read primary sources first (never from memory)**
   - Before writing any explanation, read 1–3 **primary sources** on the spot: official documentation, the original RFC/paper, or the actual source code in the workspace.
   - Extract exact terms, limits, defaults, and trade-offs. Every factual claim in the HTML must trace back to a source read in this session.
   - Done when: you have verified source URLs/paths and concrete facts for every claim you plan to make.

2. **Map the pedagogical ladder**
   - Structure the lesson in this exact order:
     1. **World Map:** Visual diagram showing where this concept lives in the broader system and what neighbors it interacts with.
     2. **Real Scenario:** A concrete, everyday engineering situation (specific numbers, payloads, or actors).
     3. **What Breaks:** Show the exact failure that happens without the concept.
     4. **Why It Breaks:** Expose the underlying mechanism/constraint causing the failure.
     5. **The Technical Name & Solution:** Introduce the formal term only *after* the pain is clear, then show how it solves the root cause (plus when *not* to use it).
   - Done when: all 5 rungs are outlined without skipping straight to jargon.

3. **Generate the single-file HTML**
   - Write one self-contained `lessons/<slug>.html` (inline CSS + minimal inline JS/SVG diagrams, zero external CDN dependencies required to read) following [`STYLE.md`](STYLE.md).
   - Include a **Primary Sources** footer linking every reference read in Step 1.
   - Done when: `lessons/<slug>.html` is written and self-contained.

4. **Verify and deliver**
   - Re-check every technical number, definition, and behavior in `lessons/<slug>.html` against the primary sources read in Step 1.
   - Open or preview the file if a browser/viewer is available, or verify valid HTML structure, then share the file path and a 3-line summary in chat.
   - Done when: the HTML file is verified and delivered to the user.
