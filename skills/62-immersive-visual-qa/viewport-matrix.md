# Viewport Matrix

The specific viewport/device set every immersive surface is tested
against — extends `/aesthetic-gate` §22's desktop (1440/1280) and
mobile (390/375) baseline with the additional points immersive work
specifically needs verified.

## The matrix

```text
Desktop large   (1440px+)  — the primary "full experience" viewport
Desktop small   (1280px)   — verify composition doesn't assume
                              maximum available width
Tablet          (768-1024px) — per 57-immersive-experience's
                              graceful-degradation.md, its own
                              designed tier, not "desktop, narrower"
Mobile          (375-414px) — per mobile-performance.md's constraints,
                              its own designed experience
Reduced motion  (any viewport, prefers-reduced-motion set)
Low-end device simulated (throttled CPU/GPU, per adaptive-quality.md)
```

## Why tablet gets its own row

Tablet is the viewport most often skipped entirely (tested as
"desktop, slightly narrower" or "mobile, slightly wider") despite
having its own real interaction model (touch, but often
landscape-oriented, often used at closer range than a phone) — verify
it as its own designed tier, per `59-immersive-performance`'s
`mobile-performance.md` distinction applied to tablet specifically.

## What to check per viewport

- Composition and hierarchy hold (`cinematic-composition.md`'s
  primary/secondary/background assignment still reads correctly).
- Scroll-driven pacing still makes sense — a Storyboard tuned for
  desktop's viewport height can pace very differently on a shorter
  mobile viewport.
- Touch-specific interaction affordances exist where the viewport
  implies touch (tablet, mobile) — see `interaction-testing.md`.
- The reduced-motion and low-end tiers are each verified at least once
  across this matrix, not treated as a single global toggle checked
  only on desktop.

## Rule

An immersive surface tested only at one desktop resolution has not
been verified for the majority of its real matrix — sign-off requires
walking the full matrix above, not a representative sample of one.
