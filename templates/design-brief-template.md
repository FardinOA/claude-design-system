# Design Brief Template

Fill this out **before** any layout, component, or copy work starts.
This is `01-design-philosophy` §10's pre-work checklist turned into an
actual document — the point is to force the register and stakes
decisions to happen once, deliberately, instead of getting improvised
screen-by-screen.

Keep the filled-out version with the project. Reference it in design
reviews — "this shadow is too loud for our register" is a real,
actionable critique only if the register was written down somewhere.

---

## 1. What is this, in one sentence

<!-- What the product/page/feature actually does, for whom. Not a tagline. -->

## 2. Emotional register

Per `01-design-philosophy` §3 — place this product on each axis. Don't
leave any axis unanswered; "somewhere in the middle" is a legitimate
answer but it should be a decision, not a default.

| Axis | Where this sits |
|---|---|
| Serious ↔ Playful | |
| Quiet ↔ Loud | |
| Premium ↔ Accessible | |
| Warm ↔ Clinical | |

## 3. Compared to the closest competitor

<!-- One sentence: what should this feel like next to the thing users would
otherwise compare it to? -->

## 4. Key moments, ranked

Per `01-design-philosophy` §3 (Craft is Distributed, Not Uniform) — list
this product's moments and rank them by attention × stakes. Craft budget
follows this ranking; don't spend evenly.

| Moment | Attention (how early/often seen) | Stakes | Craft budget |
|---|---|---|---|
| e.g. Hero, first 5 seconds | Highest | High | High — custom |
| e.g. Core loop / main dashboard | High, daily | High | High, but favor speed/consistency over novelty |
| e.g. Checkout / delete confirmation | Occasional | High | High craft on clarity, not novelty |
| e.g. Settings sub-page | Rare | Low | Systematic only — use the system correctly, don't custom-design |

## 5. Brand assets available

- [ ] Full brand system exists (logo, color, type) — use it
- [ ] Partial — logo/colors exist, no system yet
- [ ] Nothing yet — designing from scratch

If partial or nothing: which existing token in `02-design-tokens` §5 is
the closest starting point for the primary brand hue?

## 6. What would make this feel generic (and how we're avoiding it)

Per `01-design-philosophy` §8 — name the "template shape" this specific
product would default to if no deliberate decision were made (e.g.
"centered hero + 3 feature cards + testimonials" for a SaaS landing
page), and one sentence on what's different here and why.

## 7. Non-goals

<!-- What this explicitly is NOT trying to be/feel like. Keeps the register
from drifting mid-build. -->

---

**Once filled out**, this feeds directly into `02-design-tokens` (token
choices should trace back to §2 above) and `03-layout-system` (structure
decisions reference §2 and §6). Don't let downstream work introduce a
register that contradicts this document without updating it first.
