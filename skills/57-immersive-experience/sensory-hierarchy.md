# Sensory Hierarchy

Coordinates which channel — typography, color, imagery, motion, depth,
texture, light, blur, sound — dominates per section, so multiple
channels don't compete for the same attention `attention-management.md`
already governs within a single moment.

## One dominant channel per section

Naming the dominant channel is a compositional decision, the same
category as `cinematic-composition.md`'s primary-focus assignment,
applied to *which kind of signal* carries the section rather than
*which element*.

```text
Hero:
  Typography + motion

Product reveal:
  3D + spatial movement

Explanation:
  Typography + diagrams

Conversion:
  Typography + clarity

Footer:
  Minimal motion
```

This is an illustrative pattern, not a mandatory template — the actual
dominant channel per section traces to that section's row in the
Experience Map (`experience-architecture.md`), specifically its
emotional_state and visual_state fields.

## Why this matters

Each channel governed elsewhere in this plugin
(`04-typography`, `05-color-system`, `45-art-director`'s imagery
work, `19-motion-principles`, `spatial-composition.md`'s depth,
`58-webgl-3d`) can individually be executed well and still produce an
overloaded section if several are pushed to maximum simultaneously —
bold typography *and* a saturated palette *and* heavy motion *and*
strong depth staging, all in the same section, each individually
correct per its own skill's rules, collectively too much.

## Preventing sensory overload

- Pick the one or two channels that actually carry this section's
  communicative job; let the others recede to a supporting or ambient
  role (per `attention-management.md`'s hierarchy).
- When a section's dominant channel is motion, keep color and
  typography comparatively restrained during the moving sequence —
  let them assert themselves in static moments instead.
- When a section's dominant channel is typography (a message-heavy
  moment), keep motion minimal — competing for attention against a
  headline the visitor needs to actually read.

## Sound

Sound is never a default channel — see `SKILL.md`'s parent scope and
this plugin's general rule: only in play if the user explicitly
requests it, and even then governed by opt-in/mute/accessibility
requirements (`60-immersive-accessibility`) before it's treated as an
available channel at all.

## Rule

Before styling a section, state which one or two channels dominate and
which recede — the same discipline `cinematic-composition.md` requires
of primary/secondary/background, applied across sensory channels
rather than visual elements.
