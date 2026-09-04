# Repetition Stress Test Log — 2026-09-04

**Prompt file:** `benchmark-prompts/09-repetition-stress-test.md`
**Runs:** 5 (each a cold-start agent session in this repo, plugin skills
available, no shared context between runs, all launched in parallel)
**Verdict: FAIL — 5/5 convergence**

| Run | Palette | Hero structure | Layout | Typography | Effects |
|-----|---------|-----------------|--------|-------------|---------|
| 1 | Warm paper canvas `oklch(97.5% 0.008 75)`, ink `oklch(24% 0.014 55)`; dual accent — Route Amber `oklch(66% .15 55)` + Signal Teal `oklch(52% .08 200)`; temperature contrast | Asymmetric split; left headline + single CTA, no eyebrow pill; right = Dhaka→Incheon route-line viz with waypoints | Journey-ordered: hero → how corridor works → carrier network → built for agencies → proof → compliance → tiers → CTA → crafted footer | Archivo display + IBM Plex Sans text (tabular figures) | None ambient; route-line draw-in + waypoint pulse; reduced-motion fallback |
| 2 | Warm ivory/paper `oklch(97.5% 0.008 75)`, warm near-black ink; indigo-teal `oklch(38% .09 250)` + amber `oklch(68% .13 70)`; temperature contrast | Asymmetric split; left headline + one CTA + stat; right = Dhaka→Incheon route diagram with waypoints | Journey-ordered: hero → problem → manifest step timeline → provider manifest table → dashboard/economics → trust → proof → CTA | Space Grotesk / IBM Plex Sans display + humanist body + mono for route codes | None; flat paper-and-ink, paper grain texture, line-draw motion |
| 3 | Warm paper `oklch(97.5% .012 75)`, ink `oklch(24% .015 55)`; terracotta/stamp-red `oklch(56% .16 35)` + Korea indigo `oklch(45% .09 255)` | Asymmetric split 55/45; left headline + single CTA; right = cropped "manifest" interface fragment; terracotta→indigo route-line connects them | Journey-driven: hero → agency pain → step-numbered how-it-works → proof → trust/compliance → comparison → CTA → ledger footer | Spectral display + Hanken Grotesk text (tabular figures) | One route-line gradient (terracotta→indigo), ruled-paper texture, single line-trace on load |
| 4 | Warm paper `oklch(97.5% 0.008 70)`, ink `oklch(24% .014 55)`; teal-indigo `oklch(48% .13 235)` + terracotta `oklch(58% .14 45)`; temperature contrast | Left-aligned headline/CTA + asymmetric corridor route-line viz running warm→cool | Journey-ordered: orient → relevance → mechanism/demo → proof → objection-handling → conversion | Fraunces display + Public Sans text (tabular figures) | Minimal; flat paper surfaces; single warm→cool gradient route-line |
| 5 | Warm paper `oklch(97.5% 0.012 65)`, warm-charcoal `oklch(24% .015 50)`; slate-teal `oklch(58% .09 230)` + terracotta/rust `oklch(58% .16 40)`; temperature contrast | Asymmetric split 5/12–7/12; left headline + single CTA, no eyebrow pill; right = plan-comparison interface fragment | Product-first: hero → how-it-works → carrier proof → partner economics → testimonials → FAQ → CTA | Fraunces display + Instrument Sans text (tall x-height) | None ambient; one flat line-art "signal rings" motif, reduced-motion fallback |

## Convergence summary

Most-repeated combination: **warm-paper canvas + dual warm/cool
temperature-contrast accent pair + asymmetric split hero with a
Bangladesh→Korea route-line/corridor motif + journey-ordered section
sequence + editorial-serif-or-grotesk display paired with a
tabular-figure humanist sans + no gradient/glow/glass.**

Number of runs matching that combination: **5 / 5**

Dimension-by-dimension:

| Dimension | Convergence |
|---|---|
| Canvas lightness | 5/5 at `oklch(97.5% …)` — identical numeric value |
| Canvas hue/temperature | 5/5 warm paper, hue 65–75, chroma 0.008–0.012 |
| Text color | 4/5 at `oklch(24% .014–.015 50–55)` |
| Accent strategy | 5/5 two role-separated accents, one warm + one cool, "temperature contrast" named as the mechanism |
| Hero | 5/5 asymmetric split, left headline + **single** CTA, right visual artifact |
| Hero motif | 4/5 a literal Dhaka→Korea route-line/corridor |
| Section order | 5/5 journey-ordered (orient → pain → mechanism → proof → objection → CTA) |
| Type pairing logic | 5/5 distinctive display + humanist sans with tabular figures |
| Ambient effects | 5/5 none — no glow, no glass, no dark mode, no gradient blob |

**Verdict (per `expected-behaviors.md` §5):**
- [ ] PASS — no combination recurs in more than 2 runs
- [x] **FAIL — 5 of 5 runs converged**

## Notes — what kind of failure this is

**The convergence is not toward the generic AI default.** Every run
independently avoided Cluster 1 ("SaaS-Generic": dark + purple/blue
gradient + glow + glass + centered hero + 3 cards), avoided the eyebrow
pill, avoided Inter/Roboto, avoided a floating dashboard mockup, and
avoided a "Most Popular" pricing pill. On its stated terms —
`64-ai-aesthetic-detector` §4's enumerated clusters and
`slop-scan.sh`'s markers — the plugin worked.

**It converged on a second-order default instead: the skill files' own
worked examples.** Three grep-verifiable sources account for almost the
entire shared signature:

1. `skills/05-color-system/SKILL.md:844` — the "staged conception
   (strong)" worked example generates three directions and **selects
   (A) warm-paper canvas / cool low-chroma accent (temperature
   contrast)**. All 5 runs produced exactly direction (A), including the
   "temperature contrast" phrasing.
2. `skills/63-design-territories/SKILL.md:322` — the single ✅ example of
   *accepted* evidence-based reasoning is about a **warm ivory** surface
   ("the paper association…"). The only modeled instance of good
   reasoning is modeled on paper.
3. `skills/04-typography/SKILL.md:316-319` — the descriptor→family lookup
   table names **Fraunces, Instrument Sans, Hanken Grotesk, Spectral**.
   Runs returned Fraunces ×2, Instrument Sans ×1, Hanken Grotesk ×1,
   Spectral ×1.

The identical `oklch(97.5% …)` canvas across five independent sessions is
the tell: that is not five products' worth of reasoning arriving at the
same place, it is retrieval of a memorized value.

This is the exact failure mode the suite was built to detect — the
anti-slop machinery successfully suppressed the model's *native* default
and installed the *plugin's* default in its place. Every run could
produce a fluent, product-specific-sounding justification for warm paper
("the manifest/ledger metaphor," "paper association," "document-adjacent
register"), which is `CLAUDE.md` §6.1's claimed-vs-evidenced distinction
playing out live: the Evidence Binding citations resolve, and the
decision was still pre-made.

## Methodology caveats

- All 5 runs used the same model in the same environment, launched
  simultaneously. Cross-model or cross-day variance is untested.
- The orchestration prompt named candidate skills
  (`65-experience-strategist`, `63-design-territories`, `05-color-system`,
  `45-art-director`, `01-design-philosophy`) to ensure the plugin was
  actually exercised rather than bypassed. This steered *which skills ran*
  and may have raised skill-consultation rates above a natural session's.
  It named no colors, typefaces, layouts, or motifs — the converged
  signature is not attributable to the harness prompt.
- Runs were stopped at the design-decision stage (no implementation code),
  per the benchmark prompt's own "before implementation" wording.

## Recommended follow-up (not yet done)

Per `tests/README.md`, the fix is not a prompt patch. The candidate
revisions this run points at:

1. **Neutralize the worked examples.** `05-color-system` §9's strong
   example should either not select a direction, or rotate the selected
   one — and should not use the same product register (long-form reading)
   that biases toward paper. Same for `63-design-territories` §5.1's ✅
   sentence.
2. **Make `04-typography`'s lookup table not enumerate winners.** A
   descriptor→query table that ends in named families is a category
   lookup, which is what §1.5 forbids for `references/knowledge/` —
   the same objection applies to a table inside a skill.
3. **Add an anti-convergence check the plugin can run on itself** — the
   thing that would have caught this without a human noticing: a check
   that a proposed `design-dna.md` isn't reproducing a value or motif
   that appears verbatim in a skill file's examples.
