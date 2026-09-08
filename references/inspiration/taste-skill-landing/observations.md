# Observations: Taste Skill

## Layout
Finding: The page is structured around distribution and social proof
rather than around the product's mechanism: "Sponsored by" (Gold/Bronze
tiers) → "Works with every agent" → "Current skills" → "What is new in
v2" → "Projects built with Taste Skill" → "Support Taste Skill".
Evidence: h2/h3 extraction in document order.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: A named contributor wall ships 16 GitHub handles as links
(`@dnakov`, `@AkramReshad`, `@ajmalaksar25`, …) with a "Join the wall"
CTA.
Evidence: anchor text extraction. Confidence: HIGH.

Finding: Sponsors are listed with a one-line description each rather than
as a logo grid — "Novamira / Full WordPress access for AI agents",
"interfaces.dev / A design engineering magazine by Jakub Krehel", "React
Bits / Animated React components for creative interfaces", "animations.dev
/ Animation course by Emil Kowalski", "IMG.LY / Creative editing SDKs",
"Sent.dm / Messaging API".
Evidence: anchor text extraction. Confidence: HIGH.

## Typography
Finding: Three families, declared in one `:root` block —
`--font-sans: "Manrope", -apple-system, BlinkMacSystemFont, "Segoe UI",
sans-serif`; `--font-display: "Playfair Display", Georgia, "Times New
Roman", serif`; `--font-mono: "IBM Plex Mono", "SF Mono", "Fira Code",
"JetBrains Mono", monospace`.
Evidence: the `:root{…}` declaration read verbatim.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: The supported-agent list is numbered with two-digit markers —
`01Codex`, `02Claude Code`, `03Cursor`, `04OpenCode`, `05Gemini CLI`,
`06AI Studio`, `07v0`, `08Lovable`.
Evidence: anchor text extraction. Confidence: HIGH.

## Color
Finding: The complete hand-authored token set is one line:
`--bg: #0e1011`, `--text: #c8c8cd`, `--heading: #e0e0e4`,
`--muted: #ffffff0a`, `--border: #ffffff14`, `--radius: 12px`,
`--hero-bg: #f4efe6`, `--accent: #ff6b00`.
Evidence: the `:root` block read verbatim.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: The hero has its own ground, warm cream `#f4efe6`, against a
near-black page ground `#0e1011` — the page inverts below the hero.
Evidence: `--hero-bg` and `--bg` being separate tokens; `#f5f4f2` appears
31 times and `#0a0a0a` 90 times in the compiled CSS.
Evidence type: DOM-source evidence. Confidence: HIGH for the tokens;
INFERRED for the inversion point.

Finding: One accent (`#ff6b00`, 61 uses) with one darker companion
(`#cc5400`, 12 uses). Two gold values (`#8a651f`, `#d8bd7a`) appear,
consistent with the "Gold Sponsors" tier label.
Evidence: colour frequency extraction. Confidence: HIGH.

Finding: Tailwind's default `neutral`, `emerald` and `amber` ramps ship
alongside the hand-authored tokens, each duplicated in `lab()` under an
`@supports (color: lab(0% 0 0))` block.
Evidence: `--color-neutral-50…950`, `--color-emerald-*`,
`--color-amber-200`, each with a hex and a `lab()` value.
Evidence type: DOM-source evidence. Confidence: HIGH.

## Geometry
Finding: A single radius token for the whole system — `--radius: 12px`.
Evidence: the `:root` block. Confidence: HIGH.

## Surface
Finding: Layering is thin — `backdrop-filter` 6 uses, `mix-blend-mode` 1,
`will-change` 32. Surfaces are carried by `--muted: #ffffff0a` and
`--border: #ffffff14`, i.e. two low-alpha whites over the dark ground.
Evidence: fingerprint counts and the token values. Confidence: HIGH.

## Imagery
Finding: No product screenshots, no illustration, no photography found
in the document — the page's visual content is type, sponsor names,
handles and code-install text.
Evidence: image extraction returned no content imagery.
Evidence type: DOM-source evidence. Confidence: MEDIUM (Next.js image
components may render client-side).

## Motion
Finding: `prefers-reduced-motion` appears 4 times; `will-change` 32
times; 7 `translate3d`. No animation library fingerprint (no GSAP, no
Lenis, no Framer Motion string) was found in the fetched files.
Evidence: fingerprint counts. Confidence: MEDIUM.

## Hierarchy
Finding: The `<h1>` is the product name alone ("Taste Skill"); the
positioning lives in the `<title>` and meta description ("The Anti-Slop
Frontend Framework for AI Agents" / "gives your AI coding agent good
taste… stop Cursor, Claude Code, Codex & more from generating generic,
boring frontends. Install in one command").
Evidence: h1, title and description extraction. Confidence: HIGH.

Finding: The primary CTA is "Install in one command" beside "GitHub" —
distribution first, documentation second (Docs / Changelog / Blog / Guide
in the nav).
Evidence: anchor text extraction. Confidence: HIGH.

Finding: A version-migration notice ships as a banner — "v2
(experimental) just shipped" → "See what is new in v2" — and each skill
in the list states its install name and its deprecation status inline
("taste-skill-v1 / Legacy / preserved for projects depending on its exact
behavior… Use only if v2 breaks something specific").
Evidence: anchor text extraction. Confidence: HIGH.

Finding: **Cluster exposure.** Measured against `CLAUDE.md` §4's named
generic clusters, this page's token set matches two of them
simultaneously: Cluster 5 (warm cream canvas + high-contrast serif
display) in the hero — `--hero-bg: #f4efe6` with Playfair Display — and
Cluster 6 (near-black + a single vermilion/orange accent doing every job)
in the body — `--bg: #0e1011` with `--accent: #ff6b00` at 61 uses. The
`01`/`02`/`03` agent markers are Cluster 8 chrome.
Evidence: the token block, the colour frequencies, and the numbered
anchor text, all quoted above.
Evidence type: DOM-source evidence + comparison against a written
framework list. Confidence: HIGH for the values; the cluster mapping is
an analytical judgement, not an observation.
