# Graceful Degradation

Every immersive experience defines explicit tiers rather than a single
"the experience" that either works or breaks. This is the
whole-experience version of `58-webgl-3d`'s Graceful Degradation Path
(§3), generalized beyond WebGL specifically to every Level 2+
experience.

## The tiers

- **Desktop experience** — the full, highest-budget version, per
  `wow-budget.md`'s allocation.
- **Tablet experience** — not "desktop but smaller" — reconsider
  interaction model (hover-dependent effects need a touch equivalent)
  and information density independently.
- **Mobile experience** — see the parent skill's collaboration with
  `59-immersive-performance`'s `mobile-performance.md`; mobile gets a
  deliberately redesigned experience where the desktop version's
  techniques don't translate, not a shrunk copy.
- **Reduced-motion experience** — see below; this is a designed
  alternative, not "animation off."
- **Low-power experience** — reduced particle counts, simplified
  shaders, disabled postprocessing, per `59-immersive-performance`'s
  `adaptive-quality.md` — the content and structure remain intact,
  only the effect intensity scales down.
- **No-JavaScript experience** (where appropriate) — for content that
  has genuine value independent of the interactive layer (a marketing
  page's core message, a product's key claim), the no-JS fallback
  should still communicate that core content, even if none of the
  interactive/animated layer is present.

## Reduced motion is a redesign, not a disable switch

Per the parent skill's Hard Rules — do not simply turn off all
animation for `prefers-reduced-motion`. Replace large movement with:

- Opacity changes
- Color/state changes
- Small-scale transitions
- Static compositions that still communicate the section's point

The reduced-motion tier should be reviewed as its own designed
experience, not treated as an accessibility afterthought bolted onto
the "real" version — see `60-immersive-accessibility`'s
`reduced-motion.md` for the accessibility-specific requirements this
tier must also satisfy.

## The experience must degrade intentionally

Every tier is a designed decision, not an emergent side effect of
what happens to still work when a technique is unavailable. A scene
that "degrades" by silently failing to render, or a section that
breaks its layout when a JS-dependent effect doesn't load, is not
graceful degradation — it's an untested failure mode. Test each tier
explicitly (per `58-webgl-3d`'s `fallback-strategy.md` for the
WebGL-specific case, and `62-immersive-visual-qa`'s viewport/state
matrix generally) rather than assuming it works because it wasn't
specifically broken.

## Rule

State the tier list and what changes at each tier before
implementation, the same way `wow-budget.md` requires stating the
per-section budget — an experience with only one designed tier (full
desktop) and untested behavior everywhere else is not actually
finished, regardless of how polished that one tier is.
