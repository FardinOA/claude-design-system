# Attribution

The defect classes in this skill — measure collapse in headings, dead
cells left by grid auto-placement, unreadable interactive labels,
horizontal overflow leaked by transforms, unresponsive media, enumerated
chrome labels, collapsed section rhythm, and unlabeled placeholder
assets — were adapted from a supplied prompt document titled
**`gpt-taste`** ("Elite UX/UI & Advanced GSAP Motion Engineer"),
contributed by the repository owner, in two revisions.

The source's value is its defect list. It is an unusually good
enumeration of the specific, recurring ways generated markup breaks —
and those are all *build-layer* failures, which is why they survive here
as a verification skill rather than as design guidance.

## What was adapted, and how

| From the source | In this skill | Changed |
|---|---|---|
| "The 2-Line Iron Rule" / heading wrap ban | `detection-procedures.md` §1 | Rewritten as arithmetic (measure ÷ size × advance-ratio) checked against the heading's stated role, instead of a fixed line-count law with a prescribed container class |
| "The Gapless Bento Grid" | `detection-procedures.md` §2 | Rewritten as area-conservation arithmetic with the necessary-not-sufficient caveat stated; dense packing demoted from a mandatory class to a diagnosed remedy with its reading-order cost recorded |
| "Button Contrast" / invisible label check | `detection-procedures.md` §3 | Generalized to every surface a label renders on; thresholds delegated to `30-accessibility-specialist` rather than restated |
| "Horizontal Scroll Bug" | `detection-procedures.md` §4 | Inverted: the source's fix (clip at the page root) is named here as the anti-pattern, and the procedure isolates the offending element first |
| "Hover Physics" | `detection-procedures.md` §5 | Reduced to gap detection; the values, durations and easing were removed and the finding is routed to `23-microinteractions` / `51-motion-implementation` |
| "The Meta-Label Ban" | `detection-procedures.md` §6 | Rewritten as a removal test with two documented legitimate survivors, instead of a ban list of specific strings |
| "Spacing Rule" / cinematic chapters | `detection-procedures.md` §7 | Rewritten as a ratio check against `06-spacing-system`'s roles; the source's fixed padding values removed |
| Placeholder imagery guidance | `detection-procedures.md` §8 | Kept only the labeling requirement; the prescribed image source and filter treatments were dropped |
| "Label Sweep and Button Check" pre-flight | `SKILL.md` §10 | Kept as a checklist; the surrounding pre-flight plan was not adopted (below) |

## What was deliberately not adopted

Recorded because these are decisions, not oversights. Each of them
conflicts with a standing rule in `CLAUDE.md`, and adopting it would
have made this skill contradict the framework it ships in.

- **The Python-driven randomization protocol.** The source's central
  mechanism: derive a seed from the prompt's character count and use it
  to select a hero architecture, a typeface, component architectures and
  motion paradigms. `CLAUDE.md` §8.3 forbids exactly this — "injecting
  variance to clear a check is the same failure as copying an example to
  satisfy a rule; in both cases the decision was made by something other
  than the product." Diversity is not the goal here, derivation is. A
  layout chosen by a seed is as unbound from the product as one copied
  from a template, and it additionally makes the choice unreviewable:
  there is no evidence to contest.
- **The typeface whitelist** (four named families, with one specific
  family banned by name). `04-typography` §5A owns typeface selection and
  requires a stated structural-anatomy reason resolved against a
  catalog. A four-family menu is a pre-decided answer arriving before any
  product evidence, and `CLAUDE.md` §8.1 additionally forbids naming
  font families as answers inside instruction files.
- **The hero architecture menu, with one option marked "Highly
  Preferred."** `11-landing-page-design` §3 owns hero composition and
  treats every piece of hero anatomy as a per-product decision.
  `CLAUDE.md` §8.1's position rule is explicit that the first-listed
  option in a multi-option demonstration is the one that gets
  reproduced — marking one "preferred" guarantees it. The source's own
  worked example demonstrates this precisely: it selects that same
  option.
- **The AIDA section framework as a mandatory page structure.**
  `65-experience-strategist` derives a journey and a section-job map from
  *this* product's audience and goal, and `CLAUDE.md` §0.1 routes every
  marketing-facing surface through it. A fixed four-stage funnel applied
  to every page is the category-generic journey that skill's §9 critique
  layer exists to reject.
- **The mandatory component arsenal** (inline typography images,
  horizontal accordions, infinite marquee, testimonial carousel).
  Requiring three of a fixed menu per build is a structural default with
  no product evidence behind it — `63-design-territories` §5's
  structural/compositional default rule.
- **The mandatory motion library and mandatory paradigm count.**
  `51-motion-implementation`'s build sequence asks whether a thing should
  animate at all and picks the cheapest tool that does the job;
  `19-motion-principles` requires every animation to answer a "why."
  "Static interfaces are strictly forbidden" and "select two paradigms"
  invert both.
- **The prescribed placeholder image service, seeds, and CSS filter
  treatments.** `45-art-director` decides imagery direction from
  `design-dna.md`; `48-asset-management` owns sourcing and licensing. A
  specific service and a specific set of filters is a house look.
- **The fixed spacing, sizing, and duration values** (section padding,
  container classes, hover scale, transition duration, clamp bounds).
  `CLAUDE.md` §2 requires values to come from tokens, and §8.1 forbids
  reusing one exact number across a skill as a canonical value. Where a
  number genuinely aids comprehension here it appears once, inside a
  block marked `ILLUSTRATIVE ONLY — DO NOT REUSE AS A DEFAULT`, and the
  same procedure is shown reaching a different conclusion on different
  evidence.
- **The `<design_plan>` pre-flight block.** A second requirements
  interview that duplicates and competes with `/experience-design`,
  `63-design-territories`, and the templates in `templates/`. The parts
  of it that are genuinely verification — the label sweep and the
  contrast check — were kept as checklist items.
- **The framing itself.** The source positions this material as an
  aesthetic standard ("award-level", "distinctive", "cinematic"). This
  framework treats those as outcome descriptors that are never a
  direction to work toward (`CLAUDE.md` §2, first non-negotiable), and
  the material is far more defensible as what it actually is: a list of
  build defects with measurements attached.
