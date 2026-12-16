# Lesson HTML Style Guide

## Layout & Visual Hierarchy
- **Single self-contained file:** Inline `<style>` and `<script>`; readable offline.
- **Theme:** Clean light editorial theme by default (`#FAFAFA` background, `#18181B` text, `#2563EB` primary accent, `#DC2626` for failure states, `#16A34A` for resolution states). Support `--dark` if requested.
- **Typography:** System sans-serif for prose (`max-width: 760px`, `line-height: 1.65`), monospace for code, payloads, and metrics.

## Required Visual Blocks
1. **World Map (Top):** An inline SVG or clean CSS box-and-arrow diagram placing the concept inside its ecosystem (e.g., Client -> Load Balancer -> App -> **Concept** -> DB).
2. **Failure vs. Solution Contrast:** Side-by-side or before/after visual showing what breaks vs. what changes after applying the concept.
3. **Interactive or Step-Through Check (Optional):** A tiny inline JS toggle (e.g., "Without X" vs. "With X", or step-by-step state trace) only if it clarifies the mechanism.
4. **Sources Footer:** Explicit list of primary sources read (title + URL or repo file path).

## Writing Rules
- No jargon before Rung 5 (Technical Name).
- Short paragraphs (2–4 sentences), concrete numbers, zero filler.
- Always state one clear trade-off or cost of the solution.
