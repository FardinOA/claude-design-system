# Materials

Materials support art direction — they exist to serve the register
`45-art-director` already established, not to demonstrate technical
range.

## Physically based materials (PBR)

`MeshStandardMaterial`/`MeshPhysicalMaterial` are the default for
anything meant to read as a real object:

- **Roughness** — matte (high) to mirror-glossy (low). This is a
  register decision as much as color is: a rough, matte finish reads
  differently than a glossy one on the same geometry.
- **Metalness** — 0 (dielectric: plastic, fabric, skin) or 1 (metal).
  Values between are rarely physically meaningful — pick one or the
  other deliberately, don't leave it at a default midpoint.
- **Normal maps** — add surface detail without added geometry. Use for
  texture (brushed metal, fabric weave) rather than as a substitute
  for actual modeled detail on a hero object under close inspection.
- **Emissive** — for self-lit elements (screens, glowing edges,
  indicator lights). Pair with `postprocessing.md`'s bloom sparingly —
  emissive-without-bloom already reads as "lit," bloom on top of every
  emissive surface reads as noisy, not premium.
- **Transparency / transmission** — `transmission` (physically-based
  glass/refraction) is far more expensive than simple `opacity`-based
  transparency; reserve it for a hero moment where real refraction is
  the point (a product's glass casing, a liquid), not applied
  generally for a "glassy" look CSS/SVG already delivers cheaper (see
  `45-art-director`'s glassmorphism guidance for the non-3D version).

## Texture optimization

- Compress and correctly size textures — a 4K texture on an object
  that renders at 200px on screen is wasted GPU memory and bandwidth;
  see `asset-optimization.md`.
- Reuse materials across instances of the same object rather than
  creating a new material per instance — see `particles.md` and
  `asset-optimization.md`'s instancing guidance.

## Rule

Never leave roughness/metalness at library defaults without checking
them against the scene's lighting and register — default PBR values
are a starting point for iteration, not a finished decision.
