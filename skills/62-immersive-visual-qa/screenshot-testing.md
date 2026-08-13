# Screenshot Testing

Capturing evidence at key scroll and interaction states, not just page
load — the specific practice `SKILL.md`'s "Evidence, Not Inference"
model requires.

## What to capture

- **Every Experience Map state** (`57-immersive-experience`'s
  `experience-architecture.md`) — one screenshot per major section
  state, not just the hero.
- **Every Scroll Storyboard beat** (`22-scroll-storytelling` §7.1) for
  any scroll-driven section — at minimum the interval points the
  Storyboard itself defines (every 10-20% of scroll distance).
- **Before/during/after an interaction** (`interaction-testing.md`) —
  a hover or click's Trigger, Response, and Settle states
  (`interaction-choreography.md`), not just the resting state.
- **Each viewport in the matrix** (`viewport-matrix.md`) — the same
  states, captured per viewport, since layout and pacing can diverge
  significantly between desktop and mobile.
- **Each degraded tier** — reduced-motion, and at minimum one
  low-end-device-simulated state (`59-immersive-performance`'s
  `adaptive-quality.md` tiers).

## What screenshots are evidence for

- The Scroll Frame Test (`22-scroll-storytelling` §7.7) — comparing
  captured frames to verify meaningfully different states, not
  reconstructed from memory or inferred from the code.
- Visual hierarchy verification (`08-visual-hierarchy`'s squint test)
  at each captured state.
- Contrast verification under motion/blur (`60-immersive-accessibility`'s
  `contrast.md`) — captured at the specific runtime state where
  contrast is at its riskiest, not just a static mockup.

## Rule

A claim like "the hero reveals correctly on scroll" needs a screenshot
(or equivalent recorded evidence) at the relevant scroll position to
back it — not a description of what the code is expected to do.
