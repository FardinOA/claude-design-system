# 53-apple-fluid-motion — §7 Best Practices: materials and depth

## 7. Best Practices

### Materials and depth

Translucent materials act as a floating functional layer that brings
structure without stealing focus — a deliberate depth-treatment choice
(`45-art-director` §3's Depth & Materiality model), specified here at
implementation depth:

```css
.toolbar {
  background: rgba(255, 255, 255, 0.6);
  backdrop-filter: blur(20px) saturate(180%);
  border-top: 1px solid rgba(255, 255, 255, 0.4); /* bright top edge = light catching the material */
}
```

- Build nav/toolbars/sheets as translucent layers with content
  scrolling underneath — not opaque bars that consume a fixed strip.
- Material weight encodes hierarchy: darker/heavier materials separate
  structural regions (sidebars); lighter materials draw attention to
  interactive elements (buttons). Never stack a light translucent
  surface on another.
- Bigger surfaces read as thicker: stronger blur + a deeper shadow than
  small chips; consider context-aware shadow (heavier over busy/text
  content, lighter over plain backgrounds).
- Dim to focus, separate to keep flow: a modal task pairs the surface
  with a dimming scrim and pushes the background back; a parallel,
  non-blocking panel uses translucency and offset *without* a scrim.
  For stacked sheets, progressively dim and push back each parent
  layer.
- Vibrancy keeps text legible over changing backgrounds — don't use
  flat gray text on a translucent surface; use higher contrast,
  slightly heavier weight, a small letter-spacing bump, and put actual
  color on a solid layer, not the translucent foreground.
- Fade a small blur/gradient mask where floating chrome overlaps
  content, instead of a hard 1px divider under a sticky header.
- Materialize, don't just fade: animate blur radius and scale together
  on enter/exit so the surface reads as a real material arriving.
