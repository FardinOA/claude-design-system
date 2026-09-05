# Attribution

The frame-conditioning method, the camera-architecture distinction,
the scroll-scrub runtime behaviors (blob seeking, seek coalescing,
poster-until-paint, first-gesture priming, height-only-resize gating),
and the portrait-chain-over-crop position in this skill were adapted
from:

**lets-scroll** v0.8.0 — an agent skill (`SKILL.md` + references) by
cyw <cyw@cywang.me>. Licensed **MIT**.

## What was adapted, and how

| From the source | In this skill | Changed |
|---|---|---|
| Seam/frame-conditioning method | `seam-law.md` | Generalized; verification criteria and acceptance list added |
| Camera architectures A/B + locked variant | `camera-architectures.md` | Renamed by what they are, re-derived from register rather than from an art-direction default |
| Production pipeline stages | `scene-chain-pipeline.md` | Backend calls replaced with a `generate_clip` seam; provider-specific commands removed |
| Prompt structure | `generation-contract.md` | Rebuilt as four blocks derived from `design-dna.md`; the source's default art direction and worked examples removed entirely |
| Scrub engine behaviors | `scrub-runtime.md` | Specified as required behavior with the load-bearing mechanics written out; no code vendored |
| Native portrait chain vs. centre crop | `portrait-chain.md` | Kept as-is in substance |
| Background knockout utility | — | Not imported; a per-asset image operation, not a method |

## What was deliberately not adopted

Recorded because these are decisions, not oversights:

- **Named services, models, and prices.** The source is built around
  specific generation platforms and their current per-clip costs. That
  is exactly the kind of detail that expires, so it was replaced by
  the capability contract in `provider-capabilities.md`: what a
  backend must be able to *do*, verified by probe, with no vendor in
  the method.
- **The default art direction.** The source ships a house look and a
  menu of alternates. In this framework the world comes from
  `design-dna.md` with evidence behind it (`63-design-territories`
  §5.2), and a production skill supplying its own visual default is
  the substitution `CLAUDE.md` §8 exists to prevent.
- **The worked example throughout.** A single named example product
  runs through the source's prompts and configuration. Per `CLAUDE.md`
  §8.1, instruction examples must not become the default candidate
  pool, so the concrete instance was removed rather than renamed.
- **The vanilla runtime file.** ~450 lines mixing playback logic,
  page chrome, and injected CSS. The behaviors are the value and they
  are documented; the coupling is not, and this repository ships
  skills rather than runtimes.
- **The interview flow.** This framework already routes intake through
  `65-experience-strategist`, `22-scroll-storytelling`, and
  `63-design-territories`. A second, parallel requirements interview
  inside a production skill would compete with those.

The MIT license permits use and modification provided the copyright
and permission notice are retained. They are retained here; no source
code from the project is redistributed in this skill.
