---
schema: 1
id: parth-sharma-portfolio
source_type: url
source: https://parthh.in/
captured: 2026-09-08
tier: bundled
product_category: [portfolio, personal-site, developer-tools]
screen_type: [landing-page, about, blog]
platform: [desktop, responsive]
characteristics: [dark, light, dense, maximal, layered, decorative]
components: [hero, navbar, footer, card-grid, cta, badge, code-block, logo-wall]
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

# Parth Sharma — developer / freelancer / founder portfolio

The most complete two-theme authoring discipline in this batch — every colour, shadow *strength*, cursor asset, icon file and even the existence of an effect is declared as a light/dark pair — wrapped around a patterned "guardrail" that turns ultrawide page margin into a designed surface. Its typography is the counter-example: eight-plus families on one page.

## Strengths
- **Guardrail system**: `--guardrail-width: clamp(36px, 4.4vw, 72px)`, `--guardrail-offset: max(0px, calc((100vw - 1780px) / 2))`, `--guardrail-border`, `--guardrail-pattern` (`#d4d4d8` / `#27272a`) — the space outside the content column is bordered and patterned rather than empty.
- Every semantic token declared twice as a pair (`--background`, `--foreground`, `--surface`, `--surface-muted`, `--border`, `--border-strong`, `--muted-foreground`), so an unpaired token is a visible omission.
- The accent ramp changes hue between themes: `--chili-400/500` = `#ef4444`/`#cd1c18` in one, `#fb7185`/`#f43f5e` in the other — matched to the ground, not held constant.
- Shadow *strength* re-derived per theme: `0 12px 28px -24px #00000038` vs `0 24px 80px -48px #000000e6`.
- Effects that exist in only one theme, tokenised as `none` in the other (`--skill-text-shadow`, `--skill-flower-overlay`).
- Every technology icon shipped as a light/dark SVG pair (React, AWS, Clerk, Express, GitHub, MongoDB, Motion, Pnpm, Prisma, Sanity, Vercel).
- Theme toggle as a View Transitions circular reveal (`circle-expand`, `theme-circle-expand`, 21 `view-transition` refs) with a matching custom cursor swap (`/cursor.svg` ↔ `/cursor-dark.svg`).
- Nav items carry descriptions — "Uses → My gear & software", "Guestbook → Sign my wall", "Links → Socials & Profiles".
- Derived tokens composed with `color-mix(in srgb, …)`; marquee `--duration: 30s` / `--gap: 1rem` tokenised.

## Limitations
- **Eight-plus type families on one page** (Cabinet Grotesk, Clash Display, Nyght Serif, Outfit, Fjalla One, Agile, Helvetica, plus three script faces) with no readable role assignment. This is the reference's largest weakness.
- 25 distinct border radii with no scale (`1.12rem`, `1.15rem`, `1.35rem`, `13px`, `22px`, `44px`).
- No `prefers-reduced-motion` handling found in the three fetched stylesheets, alongside GSAP, Lenis, three continuous loops and view transitions. Probable gap; not confirmed across unfetched chunks.
- ALL-CAPS one-word section headings (`VENTURE`, `SHOWCASE`) — `CLAUDE.md` §4 Cluster 8 chrome.
- Section composition lives in unnamed Tailwind utility strings.

## Best used for
- Two-theme systems: pair authoring, per-theme accent hue, per-theme elevation, one-theme-only effects.
- Ultrawide layout — what to do with space outside a max content width.
- Theme-toggle motion via View Transitions.
- Nav IA where labels are conventions rather than descriptions.

## Unsuitable for
- Typographic guidance of any kind.
- A radius or spacing scale.
- A reduced-motion reference.

## Dimension notes
**layout** — Guardrail rail around a 1780px max content column; sections composed from Tailwind utility strings with only `projects-section` and `skills` named.
**typography** — 18 `@font-face` declarations across eight-plus families. Section headings as single ALL-CAPS words.
**color** — Paired light/dark declarations throughout; `--chili-*` accent named rather than numbered and hue-shifted per theme; `color-mix()` for derived surfaces; GitHub's contribution greens adopted verbatim as a five-step ramp per theme; illustration fills (`--circuit-fill`, `--circuit-stop`, `--bracket-stop`) tokenised separately from UI colour.
**geometry** — 25 distinct radii, no scale.
**surface** — `backdrop-filter` ×24 across eight blur radii (`blur(3px)`–`blur(64px)`); a `liquid-glass-bend` component; per-theme shadow strength.
**imagery** — Light/dark SVG pairs for every technology icon.
**motion** — GSAP + Lenis; 14 keyframes including `marquee`, `gradient-x`, `gradient-shift`, `shimmer`, `runeai-rainbow`; hover gated on `(pointer:fine)`/`(pointer:coarse)`; View Transitions theme reveal; theme-swapped custom cursor.
**hierarchy** — One-word `<h1>` ("Parth"); a single repeated CTA ("Book a Call"); nav descriptions per item.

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
- Extracted patterns: `patterns/layout/patterned-page-guardrail.md`, `patterns/tokens/paired-theme-token-authoring.md`, `patterns/motion/view-transition-theme-reveal.md`
