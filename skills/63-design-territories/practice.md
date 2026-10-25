# Skill 63 — Design Territories: practice (§7 Best Practices, §8 Anti-patterns)

## 7. Best Practices

- Do the axis-stance pass (§3) for every territory *before* writing
  full prose for any of them — deciding all ten stances first prevents
  a territory from drifting back toward the default mid-write.
- Write the honest "why it does NOT fit" field (§6.2, field 15) before
  the "why it fits" field — it's easier to be honest about the
  weaknesses first, before getting attached to a direction.
- Before locking in a territory's expressive/material choices, briefly
  test at least one alternative within the same territory — a different
  tonal relationship, a different accent concentration, a lighter
  field instead of dark, a gradient-based atmosphere instead of flat
  color, a more image-led composition — and state why the original
  choice still wins. This is exploration, not a requirement to change
  the answer: a dark canvas with a concentrated gold accent can survive
  this test and still be exactly right — the point is that it was
  actually tested against an alternative, not that the model's first
  obvious solution was accepted uninspected.
- When stuck generating a genuinely different third territory, pick
  two axes the first two territories agree on and deliberately flip
  both — that guarantees at least one structurally different option
  exists to score against.
- Pull 1-2 territory-relevant candidates from `patterns/` and
  `references/inspiration/` per `design-philosophy`'s Design Precedent
  Review, but keep territories as *original combinations of principles*,
  not reskins of a single reference — see `design-philosophy` §3's
  Originality Through Transformation.
- Keep `design-territories.md` even after selection — the rejected
  territories are the evidence `64-ai-aesthetic-detector` uses later to
  check that the shipped result didn't quietly regress into the
  generic option that lost fairly.
- Re-run the Anti-Bias Check (§6.3) out loud, not silently — state the
  answer explicitly in the selection memo, even when the answer is
  "no bias found."

## 8. Anti-patterns

- **Fake diversity.** Three territories that are the same dark
  interface wearing a different accent hue — see Decision Tree 6.1's
  worked failure example.
- **The strawman territory.** Two throwaway one-paragraph options next
  to one fully-developed favorite — no real choice happened, only a
  formality.
- **Adjective-only territories.** "Modern," "clean," "bold" standing in
  for the 15-field treatment (§6.2) — not enough to score, not enough
  to build from.
- **Winning by elimination instead of merit.** Selecting a territory
  because the other two were obviously bad, rather than because it
  scored highest on the criteria that matter for this product (§6.3).
- **Genre inheritance disguised as reasoning.** "Fintech products use
  navy" stated as if it were a product-specific reason — it's an
  observation about a genre, not evidence about this audience.
- **Silent default advantage for dark mode** — or, just as much a
  failure, automatic penalty for it. Both directions must clear the
  Anti-Bias Check (§6.3) on stated criteria.
- **Skipping straight to `design-dna.md`** without `design-territories.md`
  existing first — the DNA without the rejected alternatives on record
  reads as confident but is actually unverifiable; nobody downstream
  can tell whether real divergence happened.
- **Treating the structural-defaults list (§5) as permission** to reach
  for those elements once one reason is stated, rather than as a
  genuine burden of proof scored per Decision Tree 6.2's spirit — a
  token one-line justification ("this feels techy") is not a
  product-specific reason.
- **Flagging a gradient, glow, glass surface, dark theme, or saturated
  color for merely being present.** This is the inverse failure — §5.4
  exists specifically so an expressive technique is judged on defined
  role, consistency, controlled intensity, and coherent color
  relationships, never on whether it appears in the territory at all.
