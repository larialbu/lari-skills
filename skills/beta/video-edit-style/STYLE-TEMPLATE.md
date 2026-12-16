# Living Video Edit Style (`edit-style.md` Template)

Copy this into `<videos-folder>/edit-style.md` and refine it over time.

```markdown
# Video Edit Style Guide

## Identity & References
- **Vibe (1 line):** Direct, conversational, uncluttered.
- **Reference clips:**
  1. `<clip-1>` — what works
  2. `<clip-2>` — what works
  3. `<clip-3>` — what works

## Visual System
- **Palette:** Primary `#...` · Accent `#...` · Caption `#...`
- **Typography:** Title `<font/weight>` · Caption `<font/weight>` · Highlight `<font/weight>`
- **Overlays:** Transparent HTML/CSS using this palette & fonts. Only add a visual if removing it hurts comprehension.

## 9:16 Safe Zones (1080×1920)
Keep titles, captions, and overlays inside:
- **Top margin:** 220 px · **Bottom margin:** 450 px
- **Left/Right:** 35 px · **Bottom-right extra clearance:** 100 px (UI icons)

## Hook (0–3s) & Captions
- **Hook rule:** On-screen title and spoken opener must complement each other, never repeat verbatim.
- **Captions:** `<2–4 words/beat>`, `<size px>`, positioned `<below chin / center-low>`, highlight only key terms.
- **Custom glossary (fix auto-transcription):** `<names, brands, technical terms>`

## Pacing, Cuts & Audio
- **Silence trimming:** Cut dead air, keep natural breath before topic shifts; verify audio seams so no word onset/tail is clipped.
- **Zoom cadence:** e.g. alternate `100%` / `114%` on cuts.
- **SFX & Mix:** Subtle cues early (e.g., cut click `-0.1s` before transition, pop for cards, background music `~5%`), minimal SFX after the hook.
- **CTA:** `Comment "<keyword>"` held until end.

## Do Not Repeat (Anti-Patterns)
- Generic white emoji cards, fake chat bubbles, or artificial progress bars.
- *(Append every rejected style choice here)*

## Rule Changelog
| Date | Rule Added / Changed | Reason |
|---|---|---|
```

## Pre-Export Gate
- [ ] Watched end-to-end with sound; no clipped words at cut seams.
- [ ] Captions accurate (glossary checked) and inside safe zones.
- [ ] No private keys, emails, or sensitive screen info visible.
- [ ] Correct CTA keyword displayed.
