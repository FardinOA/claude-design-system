# Observations: Parth Sharma — developer / freelancer / founder portfolio

## Layout
Finding: The page margins are a **designed, patterned rail** rather than
empty gutter, driven by four tokens: `--guardrail-width: clamp(36px,
4.4vw, 72px)`, `--guardrail-page-max: 1780px`,
`--guardrail-offset: max(0px, calc((100vw - var(--guardrail-page-max)) /
2))`, plus `--guardrail-border` and `--guardrail-pattern` (`#d4d4d8`
light / `#27272a` dark).
Evidence: those five declarations in the compiled CSS.
Evidence type: DOM-source evidence. Confidence: HIGH for the token
system; INFERRED that it renders as a bordered patterned strip down each
side of a 1780px content column.

Finding: Section containers are utility-composed rather than named —
the only section classes found are Tailwind strings
(`relative w-full z-30 mt-12 md:mt-20 px-4 sm:px-6 lg:px-8`,
`relative w-full z-30 py-16 md:py-24`) alongside two ids,
`projects-section` and `skills`.
Evidence: section attribute extraction.
Evidence type: DOM-source evidence. Confidence: HIGH.

## Typography
Finding: **Eight display/text families ship on one page** — Cabinet
Grotesk (4 weights), Clash Display (variable), Nyght Serif (regular,
italic, bold-italic, medium-italic), Outfit (variable + SemiBold), Fjalla
One, Agile, Helvetica (regular + bold), plus two script faces (Autography,
Snell Roundhand Black Script, Elicit Script 2) and Geist Mono.
Evidence: 18 `@font-face src` declarations naming those files.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: Section headings are set as single ALL-CAPS words — `VENTURE`,
`SHOWCASE` — with the third and fourth h2s running a label into a phrase
(`MY SKILLSETThe Magic Behind`, `The Voices Behind`).
Evidence: h2 extraction. Confidence: HIGH.

## Color
Finding: Every semantic token is declared **twice**, once per theme, as
a matched pair rather than as an override: `--background: #fafafa` /
`#0a0a0a`; `--foreground: #171717` / `#ededed`; `--surface: #fff` /
`#111113`; `--surface-muted: #f4f4f5` / `#18181b`; `--border: #0a0a0a14` /
`#ffffff14`; `--border-strong: #0a0a0a29` / `#ffffff24`;
`--muted-foreground: #52525b` / `#a1a1aa`.
Evidence: those paired declarations. Confidence: HIGH.

Finding: The accent ramp is named, not numbered — `--chili-400` /
`--chili-500`, and it **changes hue between themes**: `#ef4444`/`#cd1c18`
in one theme, `#fb7185`/`#f43f5e` in the other.
Evidence: the four `--chili-*` declarations.
Evidence type: DOM-source evidence. Confidence: HIGH for the values;
INFERRED which pair belongs to which theme.

Finding: Colours are composed with `color-mix()` in the derived tokens —
`--code-frame-bg: color-mix(in srgb, var(--foreground) 7%, var(--surface))`,
`--code-header-bg: color-mix(in srgb, var(--surface-muted) 35%,
var(--surface))`.
Evidence: those declarations. Confidence: HIGH.

Finding: The GitHub contribution-graph greens ship as their own
five-step token ramp per theme (`--github-level-0` … `--github-level-4`:
`#ebedf0/#9be9a8/#40c463/#30a14e/#39d353` and
`#161b22/#0e4429/#006d32/#26a641/#216e39`) — an external product's
palette adopted verbatim as a data-vis scale.
Evidence: those ten declarations. Confidence: HIGH.

Finding: Illustration/graphic fills are tokenised separately from UI
colour — `--circuit-fill`, `--circuit-stop`, `--bracket-stop` each have a
light and dark value.
Evidence: those six declarations. Confidence: HIGH.

## Geometry
Finding: 25 distinct `border-radius` values ship, including
`1.12rem`, `1.15rem`, `1.35rem`, `13px`, `22px`, `44px` — no coherent
scale.
Evidence: the extracted radius set. Confidence: HIGH.

## Surface
Finding: `backdrop-filter` is used 24 times with eight distinct blur
radii (`blur(3px)` through `blur(64px)`), and one component is literally
named `liquid-glass-bend`.
Evidence: the `--tw-backdrop-blur` value set; the class string
`24px"><div class="liquid-glass-bend abso…`.
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: Shadows are theme-specific in *strength*, not just colour —
`--code-frame-shadow: 0 1px 2px #0000000f, 0 12px 28px -24px #00000038`
in one theme versus `0 1px 2px #0000007a, 0 24px 80px -48px #000000e6` in
the other: the dark theme's shadow is longer, more spread and far more
opaque.
Evidence: both declarations. Confidence: HIGH.

Finding: Some effects **exist in only one theme** — `--skill-text-shadow:
0px 4px 8px #ffffff0d, 0px 8px 30px #ffffff40` in dark, `none` in light;
`--skill-flower-overlay: linear-gradient(to bottom, transparent 0%,
#000000b3 20%, bl…)` in dark, `none` in light.
Evidence: both pairs of declarations. Confidence: HIGH.

## Imagery
Finding: Every technology icon ships as a **light/dark pair** —
`/icons/React_light.svg` + `/icons/React_dark.svg`, and the same for AWS,
Clerk, Express.js, GitHub, MongoDB, Motion, Pnpm, Prisma, Sanity, Vercel.
Evidence: the paired icon URL list. Confidence: HIGH.

## Motion
Finding: The theme toggle is a **View Transitions circular reveal** —
`@keyframes circle-expand` and `@keyframes theme-circle-expand` alongside
21 `view-transition` references.
Evidence: those keyframe names and the fingerprint count.
Evidence type: DOM-source evidence. Confidence: HIGH that the mechanism
ships; `Unknown` how it looks.

Finding: The cursor is a custom SVG that swaps with the theme —
`--app-cursor: url(/cursor.svg) 6 5, auto` and
`--app-cursor: url(/cursor-dark.svg) 6 5, auto`.
Evidence: both declarations. Confidence: HIGH.

Finding: GSAP (16 refs) and Lenis (11 refs) both ship. 14 keyframes
including three continuous loops (`marquee`, `gradient-x`,
`gradient-shift`), a `shimmer`, and a product-specific `runeai-rainbow`.
Evidence: fingerprint counts and keyframe extraction. Confidence: HIGH.

Finding: Marquee speed is tokenised as `--duration: 30s` and gap as
`--gap: 1rem`, consumed via arbitrary Tailwind values
(`[gap:var(--gap)]`, `[mask-image:linear-gradient(…)]`).
Evidence: those declarations. Confidence: HIGH.

Finding: Hover behaviour is gated on pointer type — `@media
(pointer:coarse)` and `@media (pointer:fine)` both present. No
`prefers-reduced-motion` query was found in the fetched stylesheets.
Evidence: the media query set; absence of the reduced-motion string.
Evidence type: DOM-source evidence. Confidence: HIGH for presence;
MEDIUM for the absence (three of many chunks were fetched).

## Hierarchy
Finding: The nav carries a **description per item**, not just a label —
`Links → "Socials & Profiles"`, `Uses → "My gear & software"`,
`Guestbook → "Sign my wall"`, with the primary items (Home, About, Work,
Blogs) duplicated as label+label.
Evidence: anchor text extraction (`LinksSocials &amp; Profiles`,
`UsesMy gear &amp; software`, `GuestbookSign my wall`).
Evidence type: DOM-source evidence. Confidence: HIGH.

Finding: The single CTA is `Book a Call`, repeated in nav and body; the
`<h1>` is one word ("Parth").
Evidence: anchor text and h1 extraction. Confidence: HIGH.
