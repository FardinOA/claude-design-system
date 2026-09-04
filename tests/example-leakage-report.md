# Example Leakage Report — 2026-09-04

Produced in response to the 5/5 convergence recorded in
`tests/logs/09-repetition-log-2026-09-04.md`. This is step 1 of the
remediation: **audit before edit**. No skill files were changed while
producing it.

## Method

Scanned all 65 `skills/*/SKILL.md` for the leakage categories that could
supply a reusable design answer:

- exact hex / OKLCH / HSL values
- named font families
- named palette combinations and complete worked palettes
- preferred canvas temperature or lightness
- preferred hero/layout compositions
- specific visual motifs
- normative defaults phrased as "default to X"
- accepted (✅) examples that model exactly one correct answer

Each finding is classified per the requested scheme:

| Class | Meaning |
|---|---|
| **A — Procedural** | Teaches how to reason. Safe. |
| **B — Candidate** | Directly reusable as a design answer. Dangerous. |
| **C — Hybrid** | Teaches reasoning but carries reusable candidate detail. |

Each B/C finding is scored against what the 5 benchmark runs actually
produced, so leakage is evidenced rather than assumed.

---

## Headline finding

**Color leakage is not one example — it is the same answer repeated four
times inside the skill that governs color.** `05-color-system` presents
"warm low-chroma canvas + single cool accent + temperature contrast as
the mechanism" as its worked demonstration in four separate places
(§3.5 relationship reasoning, §3.10 baseline token tables, §3.x accent
discussion, §9 staged-conception example). Three of those four *select*
it as the strong/correct outcome.

A rule stated once and demonstrated four times is, in effect, a rule
that says "do this."

---

## Findings — Class B (candidate leakage, directly reusable)

### B1. `skills/05-color-system/SKILL.md:428-462` — §3.10 "A concrete baseline"

Complete light-mode **and** dark-mode token tables with exact OKLCH
values: canvas `oklch(98.5% 0.004 80)`, text primary `oklch(22% 0.01 80)`,
accent `oklch(55% 0.13 250)` described as "the palette's one cool element,
providing temperature contrast against an otherwise warm system."

Hedged in the surrounding prose as "used here as a worked example of the
process, not a recommended brand identity" and "one valid scaffold, not
*the* default."

**The hedge failed.** Benchmark output: 5/5 warm canvas at
`oklch(97.5% …)`, 4/5 text at `oklch(24% .014–.015 …)`, 5/5 warm-canvas/
cool-accent temperature contrast. The values shifted by ~1 point of
lightness — enough to defeat exact string matching, not enough to be a
different decision.

Compounding factor: the immediately preceding paragraph (lines 421-427)
successfully forbids the *native* defaults ("never default to: dark navy
+ gold, black + electric blue, a blue→purple gradient, generic startup
indigo, black + neon accent") and then supplies a replacement default
three lines later. The prohibition worked; the substitution worked too.

### B2. `skills/04-typography/SKILL.md:310-321` — the descriptor→family table

Third column is headed **"Anatomy-confirmed match"** and names the
winners: Space Grotesk, Chivo, Bricolage Grotesque, Newsreader, Source
Serif 4, Fraunces, Instrument Serif, Instrument Sans, Hanken Grotesk,
Figtree, IBM Plex Mono, Space Mono, Martian Mono, Lora, Spectral.

Benchmark output drew from this set in 5/5 runs: Fraunces ×2, Instrument
Sans ×1, Hanken Grotesk ×1, Spectral ×1, Space Grotesk ×1, IBM Plex Sans
×2, IBM Plex Mono ×1, Archivo ×1, Public Sans ×1.

The CSV-query procedure around it (§5A.2) is genuinely good, Class A
reasoning — and it is inert, because the answer column makes the query
step unnecessary. A model that can read the third column has no reason to
run the first two.

Same leakage, second location: **line 126** lists "Space Grotesk, Chivo,
Fraunces, Newsreader, Instrument Serif, Bricolage Grotesque, …" as
examples of a "catalog-backed family name."

### B3. `skills/03-layout-system/SKILL.md:220-230` — §6.2 decision tree

```
├─ Yes → Centered/symmetric is a legitimate deliberate choice…
└─ No  → Default to asymmetric weighted composition. Identify the
         single focal point, position it off-center (~⅓ across)…
```

This is not example leakage — it is a **normative default**, stated as
one. It fully explains 5/5 asymmetric split heroes with an off-center
focal point and a counterweighted secondary element.

Written to counter centered-template slop, it overcorrected into
prescribing the mirror image. The gate ("does the register call for
calm/formal/institutional trust") routes nearly every product to the
asymmetric branch, since few briefs describe themselves as formal and
institutional.

### B4. `skills/63-design-territories/SKILL.md:733-745` — §9 "Strong" example, Territory A

> **Territory A — "Workshop Ledger":** Warm off-white paper surface, a
> single accent of oxidized-copper ink, editorial serif type at generous
> measure … evokes a craftsman's own record book.

Listed **first** of three, and it is the same answer as B1 in prose form:
warm paper + single accent + editorial serif + document/ledger metaphor.

Benchmark output: runs 2 and 3 independently produced a "manifest"/
"ledger" metaphor, and run 3 specified a "ledger-styled footer."

The section's own weak example (three near-black gradient/glass
territories) correctly models fake diversity — Class A, keep. It is the
strong example that leaks.

---

## Findings — Class C (hybrid)

### C1. `skills/05-color-system/SKILL.md:311-319` — §3.5 relationship reasoning

Teaches the genuinely important procedural point (state relationships
before values). Demonstrates it with — again — warm canvas, warm-biased
charcoal text, cool accent for temperature contrast.

The procedure is Class A. The instance is B1 for the third time.

### C2. `skills/05-color-system/SKILL.md:838-851` — §9 staged conception

Generates three directions (A warm-paper/cool-accent, B cool-mineral/
warm-accent, C compressed-neutral/lightness-contrast) — genuinely good
divergence modeling — then **selects (A)**.

Runs produced (A) 5/5, including the phrase "temperature contrast."
Options B and C appeared zero times across five runs.

### C3. `skills/65-experience-strategist/SKILL.md:234-244` — the journey model

The 10-step journey (orient → relevance → curiosity → explain →
demonstrate → prove → reassure → compare → reassure → convert) is
explicitly hedged: "This is a *model* to adapt, not a fixed 10-step
sequence."

Run 4 returned "orient → relevance → mechanism/demo → proof →
objection-handling → conversion." 5/5 runs produced journey-ordered
sections following this shape.

**This is the weakest case for calling it leakage**, and it is
deliberately classified C rather than B: a persuasion sequence for a
cold visitor genuinely does have a natural order, and the vocabulary is
supposed to be shared. Flagged for the *positional* problem only — it is
the one sequence shown, so it becomes the sequence produced.

---

## What is NOT leakage — evidence convergence

Per step 7 of the remediation brief, repetition is not automatically
failure. Two converged dimensions survive scrutiny as
**evidence-derived**:

| Converged element | Runs | Verdict |
|---|---|---|
| Dhaka→Korea route-line / corridor motif | 4/5 | **Evidence convergence.** `grep -riE "route.?line\|corridor\|waypoint" skills/` returns **zero hits**. No skill supplies this motif. The product *is* a corridor between two named countries; a two-endpoint connection motif is a reasonable independent read of the brief. Keep. |
| Tabular figures for agency data | 3/5 | **Evidence convergence.** The product surfaces plan pricing and activation status; tabular figures are a correctness requirement for aligned numeric columns, not a style choice. `tabular` appears in only one skill file. Keep. |

This distinction matters for the regression test: a rerun that
eliminates the route motif has not necessarily improved — it may have
suppressed a legitimate product-derived decision.

---

## Cross-cutting pattern: positional bias

In every multi-option demonstration audited, the **first-listed option is
the one reproduced**:

| Location | Options shown | Reproduced |
|---|---|---|
| `05-color-system` §9 | (A) warm-paper/cool-accent · (B) cool-mineral/warm-accent · (C) compressed-neutral | **(A)** 5/5 |
| `63-design-territories` §9 | A "Workshop Ledger" (warm paper) · B "Showroom Concrete" (cool gray) · C "Timber & Ink" (dark walnut) | **A** in 2/5 |
| `05-color-system` §3.10 | light-mode table first, dark-mode second | light 5/5 |

Options B and C in both skills appeared **zero times across five runs**,
despite being explicitly offered as equally valid. Presenting
alternatives is not sufficient — whichever is shown first, or marked
selected, becomes the answer.

Implication for step 3 (quarantine): rotating or de-selecting winners
matters more than adding a "illustrative only" label, because the label
is prose and the position is structural.

---

## Leakage inventory summary

| Skill | Class B | Class C | Priority |
|---|---|---|---|
| `05-color-system` | B1 (§3.10 tables) | C1 (§3.5), C2 (§9) | **Highest** — 4 reinforcements of one answer |
| `04-typography` | B2 (§5A.2 table, line 126) | — | **Highest** — answer column voids its own procedure |
| `03-layout-system` | B3 (§6.2 default) | — | **High** — normative, not exemplary |
| `63-design-territories` | B4 (§9 Territory A) | — | Medium — first-position bias |
| `65-experience-strategist` | — | C3 (§5 journey) | Low — likely partly evidence-valid |
| Other 60 skills | none found | — | — |

Color-literal leakage outside `05-color-system` is clean: `14-dark-mode`,
`02-design-tokens`, and `28-tailwind-expert` mention `#000000`/`#3b82f6`
only as *prohibitions* or anti-pattern illustrations (Class A).

---

## Fix queue

| Step | Target | Action |
|---|---|---|
| 2 | B1, C1, C2 | Convert to procedural form — no selected winner; cover the full environment range (warm light, cool light, near-achromatic, dark restrained, dark atmospheric, chromatic expressive) |
| 2 | B2 | Replace "Anatomy-confirmed match" column with typographic *properties* and search criteria |
| 2 | B3 | Remove "default to asymmetric"; make composition a genuine evaluation with no pre-selected branch |
| 3 | B4, C3 | Quarantine + rotate; de-emphasize first-position |
| 4 | `05-color-system` | Ensure no single environment family dominates the skill |
| 5 | `04-typography` | Named families only as distributed illustrations, quarantined from candidate generation |
| 6 | new validator | Literal Leakage Check + Semantic Example Gravity Check |
| 7 | `CLAUDE.md` | Codify evidence-convergence vs. example-convergence |
| 8 | rerun | Same 5-run cold-start test, unchanged prompt |

## Status — 2026-09-05 (updated after regression)

Steps 1–8 are **done**. **The fix failed its own regression test.**

`tests/logs/09-repetition-log-2026-09-05-regression.md` records 5/5
convergence again, tighter than baseline on canvas hue (spread 65–75 →
all 85), ink lightness (4/5 → 5/5), and accent hue (wide spread → 4/5 at
32–34).

**Two conclusions in this report need correcting in light of it:**

1. **§B4's remedy was wrong.** Adding an `ILLUSTRATIVE ONLY` label and
   demoting Workshop Ledger from first to third position did not stop
   5/5 runs choosing that direction. Prose disclaimers attached to
   concrete examples do not work — now demonstrated twice, since this
   is the same failure as the original "one valid scaffold, not *the*
   default" hedge.
2. **The headline diagnosis was half right.** This report concluded the
   skills *supplied* the answer. Deleted phrasing ("temperature
   contrast," "compressed tonal range," "the lift is a temperature
   shift") and deleted font families (Newsreader, Hanken Grotesk, Source
   Serif 4, Martian Mono) all **reappeared** in runs that could not have
   read them. The skills were reinforcing a base-model attractor for
   document-adjacent B2B products, not creating it. Removing the
   reinforcement left the attractor.

The Class A/B/C audit itself still stands — the leakage was real and
worth removing. What does not stand is the assumption that removing it
would change the output.

Historical note: the first attempt at step 8 was lost to an API session
limit; five runs died mid-work and left two partial `business-context.md`
files, which were removed before the successful batch.

The regression batch was launched and all five runs died mid-work on an
API session rate limit before any produced a result. No partial output
from those runs is recorded here, and none should be: a run that stopped
during its precedent review has not made the decisions the benchmark
measures, and treating its fragments as data would be exactly the
unfalsifiable reasoning this whole exercise exists to remove.

**The fix is therefore unverified.** Every change in steps 2–5 is
argued-for, not measured. The measured claim in this document is the
*diagnosis* (5/5 convergence, traced to specific lines); the *cure* has
no evidence behind it yet.

Rerun `tests/benchmark-prompts/09-repetition-stress-test.md`, 5 cold
starts, unchanged prompt, and score against
`tests/expected-behaviors.md` §6b. Clean the repo between runs
(`tests/README.md`) — the failed batch left two partial
`business-context.md` files behind, which would have contaminated any
rerun that read them.
