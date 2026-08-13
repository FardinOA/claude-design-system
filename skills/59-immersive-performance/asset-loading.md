# Asset Loading

Immersive experiences carry more and heavier assets than typical
UI work — video, 3D models, HDRIs, high-resolution imagery. This file
governs how those load without blocking the experience's initial
usability.

## Strategy

- **Lazy loading** — don't request immersive-specific assets until the
  surface that needs them is about to enter the viewport or the route
  that uses them is about to render. A hero's WebGL scene assets
  shouldn't compete with above-the-fold critical-path resources.
- **Progressive loading** — show a lightweight placeholder immediately
  (a poster image, a low-resolution preview, a skeleton composition)
  and swap to the full asset once it's ready, rather than blocking
  render on a complete load. This is the same pattern
  `58-webgl-3d`'s `fallback-strategy.md` requires for its
  poster-frame fallback, generalized to any heavy asset, not just
  WebGL scenes.
- **Preloading for anticipated needs** — if the Experience Map
  (`57-immersive-experience`'s `experience-architecture.md`) makes
  clear a heavy asset will be needed soon (the next section's video),
  begin loading it during a lower-priority moment rather than waiting
  until the visitor scrolls there.

## Format and weight discipline

- Serve modern, compressed formats (AVIF/WebP for images, compressed
  video codecs, Draco/Meshopt-compressed models per `58-webgl-3d`'s
  `asset-optimization.md`) as the default, with fallback only where a
  target browser genuinely requires it.
- Size assets to their actual maximum on-screen footprint across the
  device range, not to a single desktop-oriented resolution served
  everywhere.

## Loading-state design

A loading state for a heavy immersive asset is itself part of the
experience, not a gap to minimize into invisibility — see
`16-empty-states`'s general discipline, applied here specifically:
state what the loading indicator communicates (progress, or at least
that something substantial is coming) rather than a generic spinner
with no relationship to what's loading.

## Rule

No immersive asset should block the surface's core content (text,
primary CTA, the actual message) from being usable — the asset
enhances an already-functional page, per `graceful-degradation.md`'s
no-JS-tier principle applied to slow-loading-JS as a practical case.
