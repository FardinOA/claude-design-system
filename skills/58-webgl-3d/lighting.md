# Lighting

Lighting sets mood via color temperature and contrast the same way
`45-art-director`'s Depth & Materiality sets it in 2D — decide the
mood first, then pick the lighting rig that produces it.

## The three-point baseline

- **Key light** — the primary, brightest source; direction sets the
  scene's dominant shadow direction and read.
- **Fill light** — softer, opposite the key, reduces harsh shadow
  contrast. Skip it deliberately for a moodier, higher-contrast look;
  include it deliberately for a cleaner product-shot look — either is
  valid, neither is a default.
- **Rim light** — separates the subject from the background, usually
  the detail that makes a 3D object read as "lit" rather than "flat
  and pasted onto a background."

## Ambient vs. directional

- **Ambient/hemisphere light** — fills in shadow detail without a
  specific direction. Cheap, but overusing it flattens the scene —
  the same flattening effect as removing contrast from a 2D
  composition.
- **Directional/point/spot lights** — the actual mood-setting tools.
  Color temperature (warm vs. cool) traces to the product's register
  (`01-design-philosophy` §3) the same way a color palette does.

## HDRI / environment lighting

An HDRI environment map gives materials realistic reflections cheaply
— usually the highest-value single addition for making PBR materials
(`materials.md`) read as real rather than flat-shaded. Pick (or
author) an HDRI that matches the scene's mood, not a generic default
studio environment applied because a tutorial used it.

## Shadow quality vs. performance

Real-time shadow maps are one of the most expensive parts of a WebGL
scene. Decisions, in order of cost:

1. No shadows (fine for many product/abstract scenes).
2. Baked shadows (static scenes only — cheapest real option).
3. Low-resolution real-time shadow maps, cast by the key light only.
4. Full real-time shadows from multiple sources — reserve for a scene
   that's already earned the highest tier of the parent skill's GPU
   budget (Attention Budget §6.2: is this genuinely the page's
   highest-stakes moment?).

## Rule

Never add a second or third real-time shadow-casting light without
checking the frame-budget cost first — this is one of the most common
places an otherwise-reasonable scene quietly drops below 60fps on
mid-tier hardware.
