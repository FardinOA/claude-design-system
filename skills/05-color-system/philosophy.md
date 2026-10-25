# Skill 05 — Color System — §2 Philosophy

## 2. Philosophy

**Color is the fastest, least conscious signal a UI sends.** Before a user
reads anything, color has already told them "this is safe / this is
urgent / this is disabled / this is the button to press." Because it's
processed pre-cognitively, inconsistency in color usage is felt as
distrust before it's ever consciously diagnosed.

**Conceive the environment before picking the accent.** The question
that starts a palette is never "what's the brand color?" It's "what
visual color environment should this product inhabit?" — what the
canvas feels like, how light or dark it sits, whether it's warm or
cool, how surfaces separate from each other. An accent chosen before
that environment exists has nothing real to contrast against; it's
just a hex value looking for a home. See §3.

**A palette should be generated, not picked.** Individually eyeballed hex
values almost never form a perceptually even ramp — steps look uneven,
some too close together, some too far apart. Generating the ramp
mathematically — in a perceptually uniform space (OKLCH preferred; HSL
where tooling doesn't support OKLCH) with systematic lightness/chroma
steps — produces evenness that eyeballing can't reliably achieve.

**Reason in lightness + chroma + hue, not hue + shade.** HSL's
"saturation" and "lightness" don't track how a color actually looks —
the same S/L pair produces wildly different perceived brightness across
hues. OKLCH's lightness (L) and chroma (C) are perceptually uniform,
which means a palette's *relationships* — this step is lighter than
that one, this accent has more chroma than that neutral — hold true by
eye, not just by number. This is why §3 asks for a lightness
relationship, a chroma hierarchy, and a hue relationship as three
separate, explicit decisions, rather than "pick a hue, then generate
shades."

**Saturation/chroma is a volume knob.** High saturation reads as urgent,
energetic, youthful. Low saturation (more muted, more gray-mixed) reads
as premium, calm, professional. This is one of the most direct levers
for hitting the emotional register from `design-philosophy` §3 — and it
should be a deliberate choice about the *whole palette's* chroma
ceiling, not inconsistent hue by hue.

**State colors need to work for people who can't rely on hue.** Roughly
1 in 12 men have some form of color vision deficiency. Success/warning/
danger must be distinguishable by more than hue alone — see
`accessibility-specialist`'s non-color-indicator rule, which this skill's
state-color choices must support (sufficient lightness/chroma
difference, plus icon/shape backup, never color alone).

**Dark mode is a lightness inversion with taste, not a filter.** A naive
"invert everything" dark mode produces harsh, over-saturated colors that
vibrate against black. A correct dark mode reduces chroma slightly and
raises the base surface off pure black (`gray-950`, not `#000`) to avoid
smearing/eye strain, while keeping brand hue recognizable.
