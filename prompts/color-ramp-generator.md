# Prompt: Generate a Color Ramp from a Brand Hue

A single-shot prompt for generating one 9-11 step HSL ramp, per
`05-color-system`'s "generate, don't eyeball" rule and
`02-design-tokens` §5.1's ramp structure. Use this when adding a new
brand or accent hue to the token set — not for tweaking an existing
ramp by feel.

---

**Prompt to use:**

> Generate an 11-step HSL ramp (50 → 950, matching `design-tokens`
> §5.1's convention) for the hue [describe the hue, e.g. "a confident
> blue for a fintech product's primary brand color"]:
>
> 1. **Choose the base color first** (the 500 step) — it should work
>    well as a button background: not too dark, not too washed out. Test
>    it mentally as a "Get Started" button.
> 2. **Find the edges**: pick the darkest (900) shade for text use and
>    the lightest (50) shade for tinted backgrounds.
> 3. **Fill the gaps systematically**: 700 and 300 as the midpoints of
>    the remaining gaps, then 800/600/400/200 the same way — not
>    eyeballed individually.
> 4. **Compensate for the lightness/saturation relationship**: as
>    lightness moves away from 50%, increase saturation slightly so
>    light and dark steps don't look washed out (`refactoring-ui.md`,
>    "Don't let lightness kill your saturation").
> 5. **State the register fit**: does this hue and its saturation
>    ceiling match the product's emotional register (`design-philosophy`
>    §3)? A loud/playful register tolerates higher saturation across
>    more of the ramp; a quiet/premium one should cap saturation lower.
>
> Output as a table: step (50-950), HSL value, and one-line intended
> usage per step (e.g. "500 — primary buttons, active nav").
