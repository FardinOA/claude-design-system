# Skill 45 — Art Director: §3 Background Decision Stack, sourced recipes

Cut verbatim from `SKILL.md` §3, The Background Decision Stack. The four layers and the richness-decreases-with-density rule stay in `SKILL.md`; which layers a section uses is Decision Tree 6.3's call, made before reading this.

## 3. Mental Models — The Background Decision Stack

### Item 3, Motion element (continues after "beyond "it looks alive."")

   alive." **A sourced, concrete implementation of "a beam"** — a
   rotated (diagonal) grid built from a parametric, CSS-custom-
   property-driven dashed-and-faded line, with small traveling
   gradient-spark accents aligned to the rotation angle — is
   documented at `patterns/backgrounds/rotated-grid-traveling-beam.md`
   (from `39-website-case-study`'s Aceternity "Startup Landing Page
   Template" study): the grid rotation keeps the base "structured/
   technical" convention (this section's item 2) legible while
   varying its execution, and the beam elements are, per that study's
   source-level reconstruction, very likely JS-driven (a `ref`
   imperatively updating `transform`) rather than CSS-keyframe-driven
   — the right default whenever continuous motion shouldn't trigger a
   React re-render every frame. Use this as the concrete recipe for
   "a beam" on a technical/developer-facing register; it is one
   implementation of this layer, not the only one — an ambient
   gradient blob or a particle field remain equally valid choices for
   other registers per Decision Tree 6.3. **A sourced, concrete
   implementation of "an ambient gradient blob"** — 2-3 overlapping
   SVG shapes, each with its own independently-tuned Gaussian blur
   radius (soft/wide, medium, tight/bright), composited with an
   *additive* blend mode (`mix-blend-mode: plus-lighter`) rather than
   normal layering, in warm or otherwise register-appropriate adjacent
   hues — is documented at `patterns/backgrounds/layered-additive-
   blend-glow.md` (from `39-website-case-study`'s Aceternity
   "Productized Agency Template" study). The additive blend is the
   detail that makes this read as a genuine glowing light source
   rather than a flat blurred shape — a single blurred gradient blob
   with normal blending doesn't produce the same light-falloff effect.
   Confirmed, alongside the beam and Reveal-layer contributions above,
   across three independent products from the same vendor, each
   investing in a different Background Decision Stack layer/technique
   matched to its own register (technical grid, process-explainer
   texture, organic glow) — real-world confirmation that these layers
   are genuinely separable, register-driven choices, not a package
   deal or a single "correct" technique.

### Item 4, Reveal layer (continues after "smeared across every section as ambient wallpaper.")

   smeared across every section as ambient wallpaper. **A sourced,
   concrete implementation for a process-explainer context
   specifically** — a low-opacity, canvas-rendered pixelated texture
   (`image-rendering: pixelated`, masked-fade at one edge) behind an
   auto-advancing multi-step tab sequence, paired with a progress-bar
   pacing indicator — is documented at `patterns/backgrounds/
   pixelated-canvas-reveal.md` (from `39-website-case-study`'s
   Aceternity "Nodus Agent Template" study). This variant substitutes
   an abstract generated texture for literal product imagery, which
   only works because the section's actual job is explaining a
   *sequence*, not proving the product's literal appearance — for a
   feature-highlight or proof moment where legitimacy itself is the
   point, real product imagery still does more credibility work than
   an abstract texture can (see that pattern's own False Friend entry).
