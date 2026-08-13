# Scroll Experience

`22-scroll-storytelling` already owns scroll choreography completely —
the Scroll Storyboard, Narrative Payload, Boredom Test, Section
Purpose Density, and Scroll Frame Test. This file does not duplicate
any of that. It defines how this skill (the orchestration layer)
collaborates with it and with the motion-implementation skills, so
Level 3+ work has one clear chain of authority instead of two
overlapping ones.

## Division of responsibility

- **This skill** decides *whether* a project reaches Level 3 (§6.1's
  Decision Tree) and supplies the Experience Map
  (`experience-architecture.md`) each scroll-driven section expands
  from.
- **`22-scroll-storytelling`** owns everything about *how* the scroll
  sequence itself is built once Level 3 is confirmed — its Scroll
  Storyboard is mandatory and runs before implementation, exactly as
  that skill already requires.
- **`21-gsap` / `20-framer-motion` / `50-motion-craft` /
  `51-motion-implementation` / `52-motion-vocabulary`** implement the
  values and code the Storyboard specifies — duration, easing, spring
  physics, the actual build sequence.
- **`53-apple-fluid-motion`** governs any gesture-driven element inside
  a scroll experience (a draggable panel, a swipeable card stack) —
  scroll itself is not a gesture in this skill's sense, but embedded
  gesture-driven components within a scroll experience still route
  here.

## What this file adds on top of `22-scroll-storytelling`

- **Scroll velocity** — pacing should account for how fast a visitor
  is likely to be scrolling at a given point (a section immediately
  after a long, dense one is often scrolled through faster) — the
  Storyboard's per-interval beats (`22-scroll-storytelling` §7.1)
  should be checked against realistic scroll speed, not just an ideal
  slow read.
- **Pinned scenes** — a section that pins in place while its content
  transforms (rather than continuing to scroll past) is a specific,
  higher-commitment technique — justify it against §6.2's gate the
  same as any other technique, since pinning removes the visitor's
  normal scroll control for its duration.
- **Horizontal sequences** — a scroll-triggered horizontal-scrolling
  section is a significant deviation from expected scroll behavior;
  it needs its own escape route and orientation cue (see
  `immersive-navigation.md`) so visitors don't feel stuck.
- **Section continuity** — how one Storyboard-driven section hands off
  to the next (`transition-design.md`) — `22-scroll-storytelling`
  scopes each section's internal beats; this skill scopes the seams
  between sections.

## Rule: never hijack scroll without justification

Prefer native scrolling. Scroll hijacking (intercepting and
overriding the browser's native scroll behavior wholesale — forcing
scroll speed, snapping unexpectedly, trapping scroll within a
sub-region) is justified only when the narrative genuinely requires
precise control a visitor's variable scroll speed would break (a
pinned transformation sequence, for instance) — and even then, it
needs an escape route (`immersive-navigation.md`). Applied by default
"to make scrolling feel more controlled" is the anti-pattern version —
see `references/anti-patterns.md`'s Immersive Experience category.
