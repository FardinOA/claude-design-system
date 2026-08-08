# Reference

**Product/site:** "Corn Revolution" (page title: "Pioneer – Corn.
Revolutionized.") — a WebGL brand-campaign experience for Pioneer
(a Corteva seed brand), studied at
`https://cornrevolution.resn.global/`. Built by Resn, a real,
award-winning creative/WebGL studio. A real, live client campaign
site, not a template or agency's own self-promotional piece.

**Provided:** 2026-08-08, studied live via this session's available
tools.

**Scope requested:** storytelling, text hover effects, and color —
see below for exactly what this session's evidence could and could
not confirm on each.

## Observation Capability — the most severely constrained study in
## this library to date

- URL / source: `https://cornrevolution.resn.global/`, plus its
  webpack-bundled JavaScript (`loader`, `main`, `vendors~main` chunks,
  fetched directly, totalling roughly 1.9MB combined).
- Tool(s) available this session: raw `curl`+`grep`/`python` string-
  fingerprint extraction, identical method to this library's prior
  studies.
- Screenshots obtainable: **No.**
- **DOM / page source inspectable: effectively No.** This is the key
  finding that shapes this entire study: the initial HTML response is
  ~15KB and contains **zero** page content — no hero copy, no section
  markup, no CSS file reference at all. The page's real content only
  exists inside a webpack-bundled JavaScript application
  (`<div data-ui="root" class="root"></div>`, empty), loaded
  conditionally by an inline script that explicitly gates on WebGL
  support:
  ```js
  function detectGL() {
    return !!(window.WebGLRenderingContext &&
      (canvas.getContext('webgl') || canvas.getContext('experimental-webgl')));
  }
  if (notSupported()) {
    // show a static "this experience does not work on this browser" message
  } else {
    // inject loader.<hash>.js, which loads the real application
  }
  ```
  Unlike this library's Lusion study (a full DOM-rendered site with
  WebGL as an enhancement layer), this site has **no non-WebGL
  fallback content at all** — only an explicit unsupported-browser
  message. There is nothing for this session's tools to render even
  in principle without executing WebGL.
- **What this session recovered anyway:** the compiled JavaScript
  bundles are not obfuscated beyond standard minification, and (a)
  contain confirmed Three.js/WebGL/GLSL shader fingerprints (the same
  method used successfully in the Lusion study), and (b) — unusually —
  contain the application's **entire compiled CSS, inlined as string
  literals** (a common `style-loader`/webpack pattern), which this
  session extracted and searched directly, and (c) contain readable,
  short UI-copy string literals (button labels, section prompts,
  error messages) that were not obfuscated by minification. This let
  this session reconstruct real narrative structure and some visual/
  interaction detail despite the complete absence of conventional
  HTML/CSS.
- Live interaction possible (click / hover / drag / type): **No** —
  including confirmed interactive mechanics referenced directly in
  the bundle's UI strings (a draggable/spinnable 3D corn-kernel
  object, an interactive growing-condition selector).
- Scrolling performable: **No** — the bundle confirms a bespoke
  (non-third-party-library) scroll-snap section system via its own
  error-handling strings, not observable in motion.
- **Text hover effect specifically (requested scope):** this session's
  CSS-string search found only **two** `:hover` rules in the entire
  main JS bundle, both simple opacity toggles on a conventional DOM
  navigation menu — neither involves color, and neither is on body/
  headline text. Separately, `Raycast`/`raycast` (13 occurrences) and
  `setColor` (10 occurrences) were both confirmed present in the
  bundle — the standard Three.js pattern for detecting which 3D
  object a cursor is over and changing that object's material color
  in response. **This session's honest conclusion: whatever text/
  element hover-color effect exists on this site is very likely
  implemented via WebGL raycasting + material color changes, not CSS
  `:hover`** — a STRONG INFERENCE from real, confirmed code patterns,
  not a guess, but explicitly not a confirmation of the effect's exact
  colors, timing, or visual feel, none of which could be determined
  this session.
- **Color specifically (requested scope):** real hex color values
  were found directly embedded in the JS bundle (see `analysis.md`
  §13) — genuine, OBSERVED brand-color evidence, even without a
  conventional CSS file to read them from.
- **Storytelling specifically (requested scope):** the strongest area
  of this study — short UI-copy strings recovered from the bundle
  gave this session a genuine, structurally confirmed narrative
  sequence (see `analysis.md` §6, §10, §13), even though the visual
  execution of that sequence is `Unknown`.
- Responsive / breakpoint states observable: **No** — `mobile`/
  `tablet` class-name references were found in the extracted CSS
  strings (structural evidence only).
- Network / performance data available: **No.**
- Authenticated / gated areas reachable: N/A.

**Classification of every finding in `analysis.md`:** OBSERVED (raw
JS-bundle strings, embedded CSS text, and code patterns read directly)
/ SOURCE-DERIVED / INFERRED / `Unknown`, identical scheme to this
library's prior studies. Given the near-total absence of conventional
HTML/CSS, expect a higher proportion of structural/narrative findings
relative to visual-craft findings than any other study in this
library. UI-copy strings quoted below are short (button labels,
section prompts); longer technical/marketing copy is paraphrased, not
reproduced at length.
