# Experience Architecture

A page, at Immersion Level 2 and above, is a sequence of experiential
states — not a stack of independently designed sections. This file
governs planning that sequence before implementation.

## The default state sequence

A reasonable starting skeleton — adapt or cut stages per
`11-landing-page-design`'s Scope Challenge discipline, never treated as
a mandatory checklist of sections to fill:

```text
INTRODUCE → ESTABLISH → ORIENT → REVEAL → DEMONSTRATE →
TRANSFORM → DEEPEN → CONVERT → RESOLVE
```

This is a sequence of *states the visitor moves through*, not a list
of page sections — a single section can span multiple states, and a
short page may compress several states into one moment.

## The Experience Map

For every major section, define, before implementation:

```yaml
section:
  name: Hero
  business_goal: establish_value
  user_goal: understand_product
  emotional_state: curiosity
  interaction: scroll
  visual_state: spatial_reveal
  transition: camera_push
```

- **business_goal** — traces to `business-context.md`; if this is
  blank or vague, stop and fill it in before continuing to the other
  fields — everything else is downstream of this one.
- **user_goal** — what the visitor is actually trying to do or
  understand at this point, independent of the business's goal for
  them.
- **emotional_state** — the intended feeling per
  `01-design-philosophy` §2's register work, applied per-section
  rather than once for the whole page.
- **interaction** — how the visitor moves through this section
  (scroll, click, hover, drag, passive).
- **visual_state** — what's actually on screen, in enough detail to
  brief `45-art-director`/`58-webgl-3d` against.
- **transition** — how this section connects to the next
  (`transition-design.md`).
- **exit_condition** — what signals this section is "done" for the
  visitor (scrolled past, action taken, timer, none).

## Why this is required, not optional, at Level 2+

Without an explicit map, a page built section-by-section tends to
converge on identical treatment for every section (the "beautiful
section → whitespace → next text" failure `22-scroll-storytelling`
already names for Level 3) — the map forces the business-goal and
emotional-state columns to actually vary across sections, which is
what produces real pacing (`wow-budget.md`) instead of a flat
sequence of equally-weighted moments.

## Relationship to the Scroll Storyboard

At Level 3+, `22-scroll-storytelling` §7.1's Scroll Storyboard is the
more granular, beat-by-beat (10-20% scroll interval) version of this
same discipline applied specifically to a scroll sequence. The
Experience Map is the whole-page, section-level plan; the Scroll
Storyboard is what a single Experience Map row expands into once that
section is scroll-driven. Build the Experience Map first, then hand
scroll-driven sections to the Storyboard process.
