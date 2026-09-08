---
schema: 1
id: sreenidhi-designer-portfolio
source_type: url
source: https://www.sreedesigns.com/
captured: 2026-09-08
tier: bundled
product_category: [portfolio, personal-site, design-tool]
screen_type: [landing-page, about]
platform: [desktop, responsive]
characteristics: [light, editorial, typography-led, layered, structured, restrained]
components: [hero, navbar, footer, card, testimonial, gallery, cta, list]
dim_layout: neutral
dim_typography: neutral
dim_color: neutral
dim_geometry: neutral
dim_surface: neutral
dim_imagery: neutral
dim_motion: neutral
dim_hierarchy: neutral
confidence: source-derived
---

# Sreenidhi — Designer portfolio

A designer portfolio whose colour tokens are all named after optical materials (`--chrome-edge`, `--glass-sky`, `--bloom-mid`, `--line-bright`), stored as bare RGB triplets so every translucent form composes at the point of use — and whose reduced-motion handling makes a different decision per effect.

## Strengths
- Material-named token vocabulary: `chrome-*` (ink/edge/contour/deep/rim/shadow), `glass-*` (clear/sky, each with a `-strong`), `bloom-*` (soft/mid/deep), `line-*` (bright/edge). The names encode optical behaviour, so later additions are constrained by the model.
- Colours stored as channel triplets (`--navy-rgb: 27, 76, 120`), solid derived (`--navy: rgb(var(--navy-rgb))`), translucent composed at use (`--navy-ghost: rgba(var(--navy-rgb), .133)`).
- Alpha promoted to tokens where it is a design decision: `rgba(255,255,255,var(--chrome-rim, .4))`, `rgba(8,16,50,var(--chrome-shadow, .05))`.
- Three families, strictly role-separated: serif (Meraki) owns every `--display-*` size, sans (Geist) owns intro/UI, mono (Geist Mono) owns exactly eight small chrome selectors.
- Reduced motion decided per effect — `.burst-layer{display:none}` in one block, `.glass-line:after{animation:none;opacity:0}` in another — plus an explicit `scroll-behavior:auto` reset for the Lenis hijack.
- `Work` / `Craft` / `Play` as three equal registers, with Play items labelled by technique ("Interactive Shader", "Needlework Animation", "Generative Globe").
- Writing indexed by its argument, not its title ("Modeling what the streak freeze actually does to the retention loop").
- Ten distinct easing curves spanning overshoot, power and hard-accelerate.

## Limitations
- The display face ships as a **trial file** (`/fonts/merakitrial-regular.otf`, `.otf` not `.woff2`) — a licensing exposure, and the site's most characteristic typographic decision is not directly adoptable.
- Chrome-tell exposure: monospace on nav plus-signs, pagination and arrows signals nothing data-like, and `↳ Let's Talk` / `See all →` / `↗` append arrow glyphs to link text — both on `CLAUDE.md` §4's Cluster 8 list. Not part of what transfers.
- Single blue-navy hue band throughout — the token *method* transfers, the palette does not.
- Irregular radius scale (`3/4/6/8/10/29/36px`) is unteachable to another implementer.
- Nothing observed rendered; `bloom`, `burst`, `burstFinale`, `glass-sweep` are `Unknown` in appearance.

## Best used for
- Deciding how to name colour tokens, and how to store colours needing many opacities.
- Enforcing role separation in a two- or three-family type system.
- Writing a per-effect reduced-motion policy.
- Portfolio IA that must give unpaid experiments real evidential weight.

## Unsuitable for
- Copying the palette, the radius scale, or the display-typeface decision.
- Evidence about how the glass/bloom/burst effects look.
- The arrow-glyph and small-mono chrome.

## Dimension notes
**layout** — Eight named sections (`A-hero`, `work`, `craft`, `play`, `tools`, `testimonials`, `trifecta`, `A-bigfoot`) under three h2s: Work / Craft / Play. Two-tier class naming: `A-`-prefixed page composition vs. unprefixed reusable components (`testimonial-card__pagination`, `preview-card__url`). Hero intro grid-placed as `grid-column: 1 / 3`.
**typography** — `--serif` (Meraki, trial) on all `--display-*`; `--sans` (Geist, 4 weights from Google Fonts) on intro/UI; `--mono` (Geist Mono, 2 weights) on eight small chrome selectors only. Display carries `letter-spacing:-.03em`/`-.04em` and `line-height:1`/`.9`/`.6`; UI text has its own `--lh-ui`. H1 is a two-clause aphorism: "Attention is currency. I make things that earn it."
**color** — One blue-navy band in seven steps (`--navy-rgb: 27,76,120` → `--chrome-edge-rgb: 140,198,247`) plus white, black and `#030712`. All tokens material-named, all stored as RGB triplets, alpha itself tokenised.
**geometry** — Component-measured radii (`3/4/6/8/10/29/36px`, `50%`, `0`), not a doubling scale.
**surface** — Explicitly optical: `glass-sweep`, `bloom`, `burst`, `burstFinale` keyframes, `.glass-line:after`, `backdrop-filter` ×10. Appearance `Unknown`.
**imagery** — Text-first work list; six clients each with a three-word descriptor ("Mobile invoicing", "Wardrobe redesign", "AI imagery ops").
**motion** — Lenis smooth scroll with an `html{scroll-behavior:auto}` reduced-motion reset; per-effect reduced-motion blocks; ten easing curves; seven keyframes of which two are continuous loops (`marquee`, `tools-scroll`).
**hierarchy** — Nav CTA is `↳ Let's Talk` in text rather than button chrome. Work/Craft/Play carry equal weight. Blog entries indexed by argument.

## Preference constraints
- LIKES: none recorded (bundled seed)
- DISLIKES: none
- USE-ONLY: none
- IGNORE: none

## Provenance
- Observations: `observations.md`
- Implications: `implications.md`
- Full case study: not run
- Screenshots: none obtainable this session
- Extracted patterns: `patterns/tokens/material-named-color-vocabulary.md`, `patterns/tokens/rgb-triplet-alpha-composition.md`, `patterns/motion/reduced-motion-decision-model.md`
