# Skill 05 — Color System — §8 Anti-patterns

## 8. Anti-patterns

- **Accent-first thinking.** Picking the brand/accent hue before the
  neutral environment (§3.2) is established, then reverse-fitting a
  canvas and surfaces around it — inverts the required order and
  usually produces an environment that only makes sense because the
  accent was already fixed.
- **Eyeballed ramps.** Picking 11 shades of blue by feel, resulting in
  visible unevenness — some steps nearly identical, others a big jump.
- **Hue-only state signaling.** A form field that turns red on error with
  no icon, no text change, nothing but the border color — invisible to
  colorblind users and easy to miss even for users with typical vision.
- **Accent color everywhere.** Every button, every link, every active
  state, every icon in full-chroma accent color — no concentration,
  no hierarchy, reads as loud rather than confident.
- **Mechanically inverted dark mode.** Light-mode hex values run through
  an automatic invert filter — produces muddy, harsh, or washed-out
  results instead of a deliberately tuned dark palette.
- **Near-adjacent state hues.** Warning and danger colors close enough in
  hue/lightness that they're hard to tell apart even for users with
  typical color vision, let alone reduced vision.
- **Pure black dark-mode surfaces.** `#000000` backgrounds that cause
  harsh contrast smearing and eye strain against light text — nearly
  every production dark mode uses a near-black (`gray-950`) instead.
- **Category-association palette.** Choosing navy because "navy =
  enterprise" or purple because "purple = AI," with no Stage 1–4
  process (§3.2–§3.6) behind it and no check against the Palette
  Relationship Test (§6.4) — passes a glance, fails as soon as the hue
  is swapped for another and nothing about the design actually
  changes.
- **Directions that are recolors.** Generating "3 distinct directions"
  that are actually one canvas/tonal/temperature structure with three
  different accent hues swapped in (§3.5, §6.6) — satisfies the letter
  of "generate multiple directions" while producing no real
  alternative to evaluate.
- **Hallucinated no-context identity.** Answering a bare "give me a
  color palette" with a confident, fully-realized industry identity
  (fintech navy, AI-startup violet, luxury gold) instead of either
  asking for context or handing back the explicit versatile baseline
  (§3.10) — the confidence is unearned when no product context was
  ever given.
- **Undocumented atmospheric effect.** A gradient or glow shipped with
  no recorded purpose, color stops, intensity range, or interaction
  behavior (§7) — impossible for anyone downstream to tell whether it's
  intentional or evaluate it for coherence, and impossible to maintain
  consistently across the product.
- **Default fashionable gradient.** Reaching for `blue → purple` or
  `purple → pink` because it's a common, attractive pairing, without
  checking it against the selected direction's actual hue relationship
  (§3.14) — the atmospheric-effects version of the category-association
  anti-pattern above.
- **Penalizing a technique for being common.** Rejecting a dark surface,
  gradient, or glow because it's frequently used elsewhere, rather than
  checking whether *this* instance is executed with a defined role and
  real color relationships (`64-ai-aesthetic-detector` §4.1) — a
  common technique executed well is not the failure this skill exists
  to catch.
