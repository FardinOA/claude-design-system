# Immersive Navigation

The user must never feel trapped inside an animation. This file
governs navigation specifically for Level 2+ experiences, where the
standard nav patterns `03-layout-system` already covers get
complicated by scroll-driven sections, pinned scenes, or spatial
metaphors.

## Navigation models

- **Persistent navigation** — a nav bar/menu remains reachable
  throughout the experience, even during a pinned or scroll-hijacked
  sequence (`scroll-experience.md`). This is the default; departing
  from it needs a specific reason.
- **Contextual navigation** — navigation options change based on
  where the visitor is in the sequence (e.g. a "skip to results"
  option appearing only during a long demonstration sequence).
- **Section progress** — a visible indicator of where the visitor is
  within a scroll-driven sequence (a progress bar, a dot indicator) —
  particularly important for pinned or horizontal sequences, where
  normal scrollbar position no longer intuitively communicates
  progress.
- **Spatial navigation** — for Level 4+ experiences using a spatial
  metaphor, navigation that matches that metaphor (moving "through" a
  space) rather than a standard list-of-links menu that would break
  the metaphor.
- **Anchor navigation** — direct jump-to-section links, which must
  remain functional even inside a scroll-driven or pinned experience —
  a visitor arriving via a direct link/anchor should land correctly,
  not be forced to replay the whole sequence from the start.

## Escape routes

Any section that deviates from normal scroll behavior (pinned scenes,
scroll hijacking, horizontal sequences, per `scroll-experience.md`)
needs an explicit way out — a visible skip control, a clear indication
of how much longer the sequence lasts, or a keyboard escape. A visitor
who wants to leave a sequence early must be able to, always.

## Mobile navigation

Per `SKILL.md`'s general degradation principle and
`59-immersive-performance`'s mobile tier — navigation patterns that
work with a mouse (hover-revealed menus, cursor-following elements)
need a touch-appropriate equivalent, not a broken or missing one.

## Keyboard navigation

Every navigation control remains keyboard-operable — see
`60-immersive-accessibility`'s `keyboard-navigation.md` for the
specific requirements; this file's job is only to flag that
immersive-specific navigation patterns (spatial nav, section progress
indicators, skip controls) are in scope for that requirement, not
exempt from it because they're novel UI.

## Reduced-motion navigation

Per `graceful-degradation.md`, a visitor with `prefers-reduced-motion`
set still needs full navigation capability — a nav pattern that
depends on the very motion being reduced (e.g. a menu that only
reveals via a scroll-triggered animation) needs a static equivalent.

## Rule

Before shipping any navigation pattern outside the standard patterns
`03-layout-system` covers, state explicitly how a visitor exits or
reorients if they feel lost — "the experience is immersive" is never
sufficient justification for the visitor losing their way.
