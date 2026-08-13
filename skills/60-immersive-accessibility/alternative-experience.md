# Alternative Experience

Every immersive surface needs a complete alternative path that
delivers the same core content and available actions — not a lesser,
apologetic fallback, but a genuinely complete alternative built for a
different mode of access.

## What "complete" means

A visitor using the alternative path (reduced motion, keyboard-only,
screen reader, or a device that fails `58-webgl-3d`'s WebGL-support
check) should be able to:

- Understand everything the immersive version communicates — the
  product's value, key claims, how it works.
- Take every action available in the immersive version — reach the
  primary CTA, use a configurator's options, navigate to every
  section.
- Do this without needing to first experience or understand the
  immersive version's visual logic.

## Relationship to other tiers

This overlaps with `57-immersive-experience`'s `graceful-degradation.md`
(desktop/mobile/reduced-motion/low-power/no-JS tiers) and
`58-webgl-3d`'s `fallback-strategy.md` (the WebGL degradation ladder)
— this file's specific job is naming the *accessibility* requirement
those tiers must satisfy: it's not enough for a tier to render
something; it has to render the complete content and action set,
verified against this checklist specifically, not just visually
inspected for "looks reasonable."

## Verification

For each alternative path, walk it independently as if it were the
only version of the product — every claim in the immersive version
should have a corresponding, findable equivalent in the alternative
path. A gap here (a claim, a feature, a piece of trust-building
content that exists only in the immersive version) is a content parity
failure, not just a visual downgrade.

## Rule

Before shipping, explicitly confirm: does the alternative-path visitor
have access to everything the immersive-path visitor has access to?
If the honest answer is "mostly" or "the important parts," identify
exactly what's missing and treat it as a blocking gap, not an
acceptable tradeoff — per this plugin's priority hierarchy
(`CLAUDE.md` §3), accessibility ranks above aesthetic quality and
spectacle, which is what an incomplete alternative path silently
trades away.
