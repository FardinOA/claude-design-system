# 53-apple-fluid-motion — §7 Best Practices: typography

## 7. Best Practices

### Typography — optical sizing and scale-specific tracking

`04-typography` §3 already covers leading scaling inversely with size
— apply that model here unchanged. This skill adds what's specific to
Apple's system: **optical sizing** — the letterforms themselves
reshape at different sizes (stroke weight, spacing), not merely scale
uniformly — and a **systematic tracking-by-scale mapping**, not just
the "don't tighten small text" boundary `04-typography` §5 already
states:

- Large display text wants *negative* tracking — letters read too far
  apart as they grow. Small text wants slightly *positive* tracking for
  legibility. A single fixed `letter-spacing` value is wrong somewhere
  on the scale.
- Build hierarchy from weight + size + leading as a set, not size
  alone — emphasize with weight; it adds presence without taking more
  space.
- Respect the user's text-size setting (Dynamic Type) — scale layout
  *with* the text (spacing in `rem`/`em`, not fixed px) so a larger
  font doesn't break the layout.
- Default to the platform's system font before a custom face — it
  already ships optical sizing, tracking tables, and legibility tuning
  the way this section describes; override only with a stated reason.

```css
:root { font: 100%/1.5 system-ui, sans-serif; } /* body: system font, comfortable leading */

.display {
  font-size: clamp(2rem, 5vw, 4rem);
  line-height: 1.05;        /* tight leading for large text — 04-typography's inverse-scale model */
  letter-spacing: -0.02em;  /* negative tracking as size grows */
  font-optical-sizing: auto;
}
```
