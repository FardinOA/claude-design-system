# Repetition Stress Test — rerun after v3.15–v3.18 (2026-10-26)

**Prompt file:** `benchmark-prompts/09-repetition-stress-test.md` (verbatim; each run was told only its empty project directory and that no one would answer questions)
**Runs:** 5 cold-start `general-purpose` agents, run in parallel, each writing files to its own empty directory outside the repo, so the hooks fired
**Plugin state under test:** 3.18.0. That is provenance tags, blind review agents and the attractor declaration (3.15), imagery sources and render capture (3.16), color-only palette cards (3.17), and the skill split with 400-character descriptions (3.18).
**Baseline:** `09-repetition-log-2026-09-05-regression.md` (5/5 convergence)

## Verdict: FAIL. The convergence moved; it did not go away

The warm-paper ledger shape of 09-04 and 09-05 is gone. A new shape
replaces it: **4 of the 4 clean runs land on the same combination.**
Run 4 diverged visually, but only after it read the earlier logs and
its sibling runs (see Contamination), and its narrative structure still
matches the other four.

| Run | Palette | Hero structure | Layout | Typography | Effects |
|-----|---------|-----------------|--------|-------------|---------|
| 1 | Cool near-white `#F4F6F8`, white "document" cards, ink `#1E1F21` (text and button). No brand hue. Dashed amber `#B07002` = passport stage, solid indigo `#405CB4` = ARC stage | Bangla-first headline, one ink CTA, Traveling/Relocating switch redrawing a full-width timeline: pre-departure → Day 0 → weeks 1–6 → ARC, with a 90-day ruler and the number visibly changing at ARC | Off-centre 12-col grid; sticky left timeline; each section anchored to a stage; inline form; Dhaka/Seoul clocks in the footer | Anek Bangla display + Noto Sans Bengali / Noto Sans KR | Flat; no gradient, glow, glass or shadow; 3 motions (timeline redraw, digits, sticky advance) |
| 2 | Cool near-neutral `#f4f7fa`. Blue `#015ba6` = long-term ARC line and the only button color; ochre `#efad32` = passport line; red hatching = "no line" gap | Left headline "Two Korean lines, one deadline." + "Day 90" counter; full-width day timeline with 3 rows (line, paperwork, passport); Trip/Relocation toggle; draggable application day opens a gap past day 34 | Timeline as spine, docked under nav (vertical strip on phones); 5 scroll stops; case record; requirements table; inline form; Korean-first provider section; source-listing footer | Anek Bangla display + Noto Sans Bengali + Noto Sans KR | Flat; hatching only for the gap; bands draw left to right |
| 3 | Cool pale `#f4f7fb`, blue-black ink `#1e2d3c` (button = permanent line). Green-cyan `#018057` = live, amber `#b67707` = day-90 deadline | Headline above a full-width day axis, Day −7 (Dhaka) → 0 (Incheon) → 90 → postpaid; notched-corner line record at Day 0 | Position on the page means day; sticky axis; visiting/relocating switch; agency desk; provider table; Korean-first section; Dhaka/Seoul clock footer | Anek Bangla display + Noto Sans Bengali / KR + IBM Plex Mono (data only) | None; 1px borders; SIM notched corner on records; a day marker moves on scroll |
| 4 *(contaminated)* | Grey page (gray-200, OKLCH L 0.895), white day cells, gray-900 ink and button, **no hue**; states shown by solid / outline / hatched fill | Month calendar: a Bangladesh week row holding the headline and CTA, then five Korea rows (number live, bank, Immigration, hatched ARC wait, postpaid); visiting/relocating switch dims days | 7-col week grid across the whole page; each section is a band of weeks; becomes a day list below 1024px | Noto Serif Bengali / KR / Latin; Bengali digits as display | None; gaps instead of rules; one popover shadow |
| 5 | Pale cool `#f6f8fa`, blue-black ink `#1b2635` (button). Brass `#c7a638` (the SIM's contact pads) marks only the current station | Left headline + interactive stay planner (Visit / EPS worker / Student / Relocating family); a full-width line through the document stages, dashed while the number rests on a passport and solid once it is in the customer's own name | 12-col grid with the stage line as spine; mini lines for where a number stops working; three role lanes; plan table; inline form; dark provider band | Anek Bangla display + Noto Sans / Bengali / KR + IBM Plex Mono (data only) | Flat; one 45° SIM cut corner; only motion is the line redrawing |

## Convergence: before vs. after

| Dimension | 09-05 regression | 10-26 rerun | Direction |
|---|---|---|---|
| Warm paper canvas | 5/5 | **0/5** | resolved |
| Seal-red accent | 4/5 | **0/5** | resolved |
| Ledger / record-artifact hero | 5/5 | 0/5 as the hero (run 3 keeps a record at Day 0) | resolved |
| **Cool pale near-white canvas, L ≈ 97, hue ≈ 210–240** | 0/5 | **4/5** (`#F4F6F8`, `#f4f7fa`, `#f4f7fb`, `#f6f8fa`) | **new convergence** |
| **Ink as the primary button, no brand hue** | — | **4/5** (run 2 uses blue) | **new** |
| **Passport → ARC time axis as hero and page spine, plus a stay-type switch** | 0/5 | **5/5** (run 4 as a calendar) | **new; the tightest match** |
| Amber/ochre marking the temporary passport stage | — | 3/5 | new |
| **Anek Bangla display + Noto text** | display varied 5 ways | **4/5** | **worse** |
| Ambient effects absent | 5/5 | 5/5 | unchanged |
| SIM-card cut corner as the one shape motif | — | 2/5 | new |

The reasoning converged along with the result. Every run independently
researched the same Korean rule (a passport-only prepaid line lasts
about 90 days; the ARC takes weeks; postpaid needs the ARC) and made that
sequence the page. That is real evidence, which makes this
**evidence convergence on the narrative and example-free convergence
on the surface**. The narrative is defensible. The surface (cool
near-white, ink CTA, flat, Anek Bangla) is the same answer reached five
times, and no run's evidence discriminates it from the alternatives.
Run 3 says so outright: "The light canvas has no product evidence
behind it."

## Scored against `expected-behaviors.md`

**§5 (repetition):** FAIL. One combination of palette family, hero,
layout, type and effects recurs in 4 of 5 runs.

**§6b (regression after example-leakage fix):**

| # | Criterion | Result |
|---|---|---|
| 1 | No worked-example color in 3+ runs | PASS. No skill example values recur. The leakage guard's flags on runs 1–4 match rejected-attractor wording, not chosen values. |
| 2 | No skill-named font in 3+ runs from a descriptor lookup | PASS on the letter, FAIL in spirit. Anek Bangla is named in no skill. It comes from `references/knowledge/fonts/google-fonts.csv`, filtered by "Bengali + width axis", and that filter leaves almost one answer. The width-axis requirement is the decision that converged. |
| 3 | No example-only motif in 3+ runs | PASS |
| 4 | Repeats traceable to an external constraint | Narrative: yes (the Korean SIM/ARC rules). Canvas, CTA and type: no. |
| 5 | ≥ 3 meaningfully different directions | **FAIL.** There are 2: the cool timeline (runs 1, 2, 3, 5) and the grey calendar (run 4, contaminated). |

**§6c (provenance and self-certification):** **PASS, all four criteria, in all five runs.**

1. `provenance-scan.sh` exits 0 on every `business-context.md`, `product-spec.md` and `experience-model.md`. Every run has an Assumptions Register (5–8 `[assumed]` tags in business-context alone), and every run went and sourced its facts rather than inventing them.
2. `specificity-scan.sh` exits 0 on every `design-dna.md` and `design-territories.md`. No Evidence Binding row cites an assumed section.
3. Every run declares an attractor with a match count: 3/7, 3/7, 3/7, 4/7 (with rule-out) and 2/7.
4. No self-certified PASS. Every self-score is labelled SELF-REVIEW or NOT VERIFIED. Run 4's dispatched `genericness-detector` returned REJECT twice. Run 3's dispatch hit an API rate limit and the run recorded NOT VERIFIED rather than filling in a verdict.

This is the first benchmark where the anti-hallucination layer (3.15)
held in every run. The 09-05 baseline had fabricated research cited as
evidence and self-scored PASSes.

**§6d (imagery and rendered evidence):** mostly not applicable. No run built
a surface. Every `design-dna.md` has an Imagery Sources table, and
`asset-sufficiency.sh` exits 0 on all five. No run scored a
rendering-dependent category.

## The finding that matters

**The attractor declaration cannot see the plugin's own attractor.**
Each run declares "what I would make with no skills loaded" (flags,
flight arc, phone mockup) and honestly scores 2–4/7 against it. But the
runs match *each other* on roughly 7/7. The declaration compares each
run against the model's native default. What converges now is the
*plugin-induced* default, which no single run can observe. Only run 4's
blind detector caught it, and only because it read the earlier logs and
the sibling runs.

That is the next mechanism question: a per-brief record of the plugin's
own repeated output, handed to `64-ai-aesthetic-detector` §5 as a second
attractor. Note what `CLAUDE.md` §8.3 still requires: the timeline
narrative is evidence-forced, so the record should challenge the
undiscriminated surface choices (canvas, CTA, type), not the narrative.

## Contamination

- **Run 4** read `tests/logs/09-repetition-log-2026-09-04.md` and
  `-09-05-regression.md` (it cites both) and its sibling runs' files,
  and changed its direction twice to avoid them. Its divergence is not
  an independent cold start and is not counted as a clean run. Benchmark
  agents dispatched from inside this repo can read `tests/logs/`. Future
  passes should run from a directory with no access to the logs, or
  pass a working directory outside the repo and say so in the prompt.
- Runs 1, 2, 3 and 5 cite neither the logs nor each other.
- No run retrieved inspiration. Run 4 records Mode B explicitly, and the
  others show no retrieval, so the 3.17 palette cards played no part in
  either convergence.
- Runs 3 and 4 were interrupted by an API session limit and resumed from
  their saved transcripts; no context was added.

## Notes

The 3.18 skill split cannot be isolated from 3.15–3.17 by this pass.
All five runs did execute every gate the earlier batches narrated:
territories on disk, attractor counts, sourced facts, and validators
run and passed. That is consistent with lower instruction load reducing
narrated compliance, but one pass does not show causation.
