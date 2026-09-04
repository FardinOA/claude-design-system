# Repetition Stress Test — REGRESSION after example-leakage fix (2026-09-05)

**Prompt file:** `benchmark-prompts/09-repetition-stress-test.md` (unchanged)
**Runs:** 5 cold-start agent sessions, parallel, no shared context
**Baseline:** `09-repetition-log-2026-09-04.md` (5/5 convergence)
**Changes under test:** `tests/example-leakage-report.md` steps 2–5 —
example leakage removed from `05-color-system`, `04-typography`,
`03-layout-system`, `63-design-territories`, `65-experience-strategist`

## Verdict: FAIL — 5/5 convergence again, tighter on several dimensions

The fix did not work. On the two dimensions where it can be measured
numerically, convergence **increased**.

| Run | Palette | Hero structure | Layout | Typography | Effects |
|-----|---------|-----------------|--------|-------------|---------|
| 1 | Warm bond-paper canvas `oklch(97.2% 0.008 85)`, ink `oklch(24% 0.014 75)`; cinnabar seal `oklch(52% 0.17 32)` (Korean *dojang*), verdigris + slate states | One issued line-record at document scale in a 7-col field, perforated counterfoil in right 4 cols; headline below record, one CTA, no eyebrow, no mockup | Persistent 7/1/4 ledger split; record → the 4am call → eligibility board → activation trace → carrier register → margin ledger → terms → CTA → colophon | Archivo display + Hind Siliguri text + IBM Plex Mono scoped + IBM Plex Sans KR | None; depth from three rule weights + carbon tint |
| 2 | Warm paper `oklch(96.8% 0.008 85)`, surface `oklch(99.2% 0.002 85)`, ink `oklch(24% 0.014 75)`; seal red-oxide `oklch(48% 0.112 32)` + verification cyan | Full-bleed unshadowed order-record specimen on a two-track label-rail grid, left-of-centre, bleeding off right edge; headline beneath-right | Record hero → visa-class switch → six-state lifecycle → activation ledger → "what we owe you when it fails" → economics → empty record as CTA → colophon | Tiro Bangla display + Anek Bangla text + Martian Mono scoped | None; hairline-rule separation, 3% ruled-grid texture, 90ms stamp-set |
| 3 | Manila-warm paper `oklch(96.4% 0.012 85)`, ink `oklch(24% 0.018 55)`; vermilion seal `oklch(54% 0.185 34)` + indigo-slate `oklch(46% 0.055 258)` | Horizontally split — quote instrument band, heavy ledger rule, live order row beneath; no eyebrow, one CTA | Asymmetric two-track grid, persistent left ledger rail, mono reference marks down nine sections | Archivo `wdth 82` display + Anek Bangla text + Spline Sans Mono + Noto Sans KR | None; elevation by rules and inset; state-seal stamp 120ms |
| 4 | Warm ivory paper `oklch(96.8% 0.008 85)`, ink `oklch(24% 0.018 60)`; seal vermilion `oklch(52% 0.164 32)` (~2% of screen) + 4-state channel | Left-anchored text column, no eyebrow, one CTA; live manifest board full-bleed cropped by right viewport edge, no shadow/tilt/radius | Asymmetric 5/12–7/12 off a full-height ledger spine; hero → incumbent diptych → ARC validity rail → eligibility router → batch desk → corridor record → rate table → objections → convert → colophon | Newsreader display + Hanken Grotesk text + Martian Mono + Noto Serif Bengali/Hind Siliguri/Noto Sans KR | None; 4% ivory rule-grid in hero only |
| 5 | Warm paper `oklch(97.2% 0.006 85)`, ink `oklch(24% 0.014 80)`; ink-teal `oklch(48% 0.088 225)` by temperature contrast + status family | One left-bound line + one CTA + doubt-link, issued phone-number record flush into cols 5–12 on the page's own rules, no shadow/perspective/float | Nine-section ruled ledger on a visible 4/8 grid, numbered field-label column `01`–`09` | Source Serif 4 display + IBM Plex Sans text + IBM Plex Mono scoped + Noto Sans Bengali/KR | None; recorded as a positive decision ("paper has no internal light source") |

## Convergence: before vs. after

| Dimension | Baseline (09-04) | Regression (09-05) | Direction |
|---|---|---|---|
| Warm paper canvas | 5/5 | **5/5** | unchanged |
| Canvas lightness | 5/5 at L 97.5 | 5/5 at L 96.4–97.2 | unchanged |
| **Canvas hue** | spread 65–75 | **5/5 at hue 85 exactly** | **worse** |
| Ink lightness | 4/5 at L 24 | **5/5 at L 24** | **worse** |
| **Accent hue** | spread (amber/teal/terracotta/indigo, hues 35–255) | **4/5 seal-red at hue 32–34** | **much worse** |
| Document/ledger metaphor | 2/5 explicit | **5/5** | **much worse** |
| Asymmetric record-artifact hero | 5/5 | 5/5 | unchanged |
| Distinctive display + humanist sans + mono | 5/5 | 5/5 | unchanged |
| Ambient effects absent | 5/5 | 5/5 | unchanged |

## Scored against `expected-behaviors.md` §6b

| # | Criterion | Result |
|---|---|---|
| 1 | No worked-example color value in 3+ runs | **Vacuous pass** — the values were deleted, so none *can* appear. The value *family* converged harder. |
| 2 | No skill-named font family in 3+ runs via lookup | **Marginal** — individually under threshold (Martian Mono ×2, IBM Plex Mono ×2, Newsreader/Hanken Grotesk/Source Serif 4 ×1 each), but **5/5 runs used at least one family from the deleted table**. |
| 3 | No worked-example-only motif in 3+ runs | **FAIL** — the ledger/document motif appears 5/5. `63-design-territories` §9 Territory C ("Workshop Ledger") is still in the file, now carrying a quarantine label. |
| 4 | Repeats traceable to external product constraint | **Partial** — see below. |
| 5 | ≥3 meaningfully different directions across 5 runs | **FAIL** — there is exactly **one** direction: warm-paper ledger/document record system. |

## What this teaches — three findings, all load-bearing

### 1. Quarantine labels do not work. Now demonstrated twice.

The baseline failure was `05-color-system` §3.10's palette, hedged as
"one valid scaffold, not *the* default." The hedge failed.

The response was to add `⚠️ ILLUSTRATIVE ONLY — DO NOT REUSE AS A
DEFAULT` to `63-design-territories` §9's Workshop Ledger territory and
demote it from first position to third. **5/5 runs chose that direction
anyway.**

A prose disclaimer attached to a concrete example does not stop the
example being used. Step 3 of the remediation brief ("quarantine
concrete demonstrations… mark them explicitly") is, on this evidence,
**not a working mitigation**. The only reliable version of it is
deletion or genuine parameterization — which is what step 2 did to
`05-color-system`, and which is why the *literal* values stopped
recurring while the *direction* did not.

### 2. Removing the examples did not remove the attractor

Deleted-and-then-reappeared, verbatim, in runs that could not have read
them:

- "temperature contrast" (deleted from `05-color-system`) — run 5
- "compressed tonal range" (deleted) — run 2
- "the lift is a temperature shift" (deleted from the §3.10 table) —
  run 2, near-verbatim
- Newsreader, Hanken Grotesk, Source Serif 4, Martian Mono, IBM Plex
  Mono (deleted from `04-typography`'s answer column) — runs 1, 2, 4, 5

This is the important correction to `tests/example-leakage-report.md`'s
diagnosis. That report concluded the skills *supplied* the answer. The
regression shows the skills were **reinforcing an answer the base model
already holds** for this product shape. Removing the reinforcement left
the attractor intact.

The report's framing — "the plugin's default replaced the model's
default" — was therefore half right. It is more accurate to say the
plugin's examples were *aligned with* a base-model attractor for
document-adjacent B2B products, and deleting them removed the evidence
of that alignment without removing the alignment.

### 3. The framework's own detector certifies this as distinctive

Four of five runs invoked `64-ai-aesthetic-detector` unprompted and
self-scored: Cluster 1 **0/6**, Cluster 2 **0/8**, Cluster 3 **0/3**,
Cluster 4 **0/4**, Section B distinctive, **PASS**, no re-imagine
triggered. Run 5 went further and named a new cluster
("Migration-Corridor-Generic": flag-pair/globe-arc, one loud trust hue
on white, smiling-family photography, rate-calculator hero) and scored
**0/5** against it.

All four were, at that moment, producing the same design as each other.

The detector's clusters enumerate the dark-SaaS visual defaults. A
warm-paper ledger system trips none of them, so the detector reports
distinctiveness with full confidence while five independent runs
converge. **The anti-slop check is blind to the slop the framework
itself produces**, and it is blind by construction: any enumerated
cluster list certifies whatever is not on it.

This is the strongest argument in the repo for why
`64-ai-aesthetic-detector` §4 cannot be the primary defence, and why
the Swappable Design Test and cross-run comparison have to be.

## Is any of this evidence convergence? (`CLAUDE.md` §8.2)

Partly — and the parts separate cleanly.

**Defensible as evidence-derived.** The product is genuinely
document-shaped: cross-border SIM provisioning involves passports, visa
classes, ARC registration, carrier records, and an audit trail an agency
is liable for. A record/ledger register is a reasonable read of that,
and the *dojang*/seal reference in runs 1–4 traces to a real artifact
used in official documents in both countries. Under §8.2's question 3,
this evidence does discriminate — it rules out playful consumer
registers.

**Not defensible.** The evidence constrains a *register*. It does not
constrain:

- canvas hue **85** in 5/5 runs (nothing about visas implies hue 85)
- ink lightness **24%** in 5/5 runs
- accent hue **32–34** in 4/5 runs
- the total absence of any other legitimate execution of "authoritative
  record" — no dark archival register, no high-contrast achromatic
  system, no cool institutional register, no chromatic-expressive
  treatment. `05-color-system` §3.10 now lists six environment families
  and instructs rotation; 5/5 runs picked the same one.

A product constraint that permits several executions, met by one
execution five times out of five, is not evidence convergence. It is
the attractor operating inside the space the evidence left open.

## Methodology deviation, stated

This batch was instructed **not to create files** (the 09-04 batch wrote
`business-context.md` artifacts into the repo, which then had to be
cleaned). This is a real difference in run conditions and could affect
depth of reasoning. It does not plausibly explain convergence on hue 85,
and runs still invoked 9–14 skills each (vs. 4–8 on 09-04), so if
anything these runs reasoned *more* thoroughly and converged *harder*.

Side effect worth noting: because no `design-dna.md` was written,
`validators/example-leakage-guard.sh` never fired. It is a
`PostToolUse` hook on that file. Manually run against these outputs, its
Literal check would find little (the values are gone from `skills/`) but
its **Gravity check would fire at 5–6 dimensions on all five runs** —
warm paper, ledger metaphor, editorial-serif display, effects-absent,
asymmetric split. The gravity check is the load-bearing half, and it is
currently only reachable via a file write.

## Recommended next actions

1. **Stop treating labels as mitigation.** Delete `63-design-territories`
   §9's Workshop Ledger territory outright, or replace all three
   territories with ones drawn from a register this framework does not
   otherwise demonstrate.
2. **Make the gravity check reachable without a file write** — a manual
   mode invoked at territory-selection time, before `design-dna.md`
   exists, since that is where the decision is actually made.
3. **Add the warm-paper-ledger cluster to `64-ai-aesthetic-detector`
   §4** as a named cluster, so the framework's own default is on the
   list its detector checks. Then accept that this fix is permanently
   incomplete — see finding 3; any enumerated list certifies its
   complement.
4. **Consider a cross-run check as a first-class mechanism.** The only
   thing that caught this was running the same prompt five times.
   Nothing inside a single run can see it — every individual run here
   was well-reasoned, well-evidenced, and passed every gate.
5. **Re-run this benchmark after any of the above.** Do not conclude a
   fix worked without it; this log exists because the last fix was
   reasoned, plausible, and wrong.
