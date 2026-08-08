# Reference

**Product/site:** "Portfolio Live Demo" at `https://nicolaipalmkvist.
com/portfolio-live-demo/` — confirmed, via cross-checked structural
content, to be **Nicolai Palmkvist's real personal/professional
portfolio** (his own name, bio, contact details, agency positioning,
and YouTube-channel statistics all appear directly), served from a
URL slug that also identifies it as the live-demo preview for the
"Portfolio" template sold in his Template Club (studied separately in
this library as `nicolai-palmkvist-template-club/`). This page is
functionally dual-purpose: Nicolai's actual portfolio, and the
product demo a prospective template buyer would view. This resolves
the ambiguity flagged in the sibling study — this is the personal-
portfolio-register reference likely intended by the original request.

**Provided:** 2026-08-08, studied live via this session's available
tools.

**Scope requested:** the same color/typography/background-foreground-
ratio focus as the sibling Template Club study, applied to this page,
with an explicit comparison between the two expected to be valuable
given they're the same designer's work in two different registers
(commerce marketplace vs. personal portfolio).

## Observation Capability

- URL / source: `https://nicolaipalmkvist.com/portfolio-live-demo/`.
  Fetched successfully via direct `curl` with full browser-like
  headers (no bot-check interception this time, unlike the first
  attempt on the sibling study's homepage) and independently
  cross-confirmed via `WebFetch`, which returned content fully
  consistent with the `curl` fetch, including specific, real personal/
  professional details (name, phone number pattern, bio, stats).
- Tool(s) available this session: raw `curl`+`grep`/`python` text and
  CSS extraction, identical method to this library's prior studies,
  including the sibling Template Club study's methodology.
- Screenshots obtainable: **No.**
- DOM / page source inspectable: **Yes**, with the same strong
  evidence source as the sibling study: this page is also Elementor-
  built, and its exact colors/typography are captured in Elementor's
  generated per-page CSS. This page references three such files: the
  site-wide Kit (`post-7`, shared with and already fully extracted in
  the sibling study), a shared template component (`post-3156`,
  likewise already extracted), and — the page-specific file this study
  relies on most — `post-10811`, fetched directly (~78KB).
- Live interaction possible (click / hover / drag / type): **No.**
- Scrolling performable: **No.**
- Animation observable in motion: **No** — not the focus of this
  study.
- Responsive / breakpoint states observable: **No** — standard
  Elementor breakpoint structure assumed consistent with the sibling
  study, not independently re-verified.
- Network / performance data available: **No.**
- Authenticated / gated areas reachable: N/A.

**Methodology note, identical to the sibling study:** this session
counted CSS *rules* using each color as a `background-color` versus
a (text) `color` property across the three relevant stylesheets
(`post-7`, `post-3156`, `post-10811`) — a rule-frequency proxy, not a
measurement of rendered pixel area. See the sibling study's
`reference.md` for the full methodology statement, which applies
identically here.

**Classification of every finding in `analysis.md`:** OBSERVED (raw
CSS values counted and read directly via `curl`+`python`) /
SOURCE-DERIVED / INFERRED / `Unknown`, identical scheme to this
library's prior studies. Bio/project copy is paraphrased, not quoted
at length; specific personal contact details (phone number, email)
recovered during research are deliberately not reproduced in
`analysis.md` even in short form, since they identify a real private
individual's contact information rather than serving this study's
design-analysis purpose.
