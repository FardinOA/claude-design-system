# Design Implications: Minh Pham

| Dimension | Observation | Transferable principle (Level 3) | When this would NOT transfer |
|---|---|---|---|
| hierarchy | Every social link labelled by its contents, not its platform ("Serious me", "Mostly dog stories", "The Jurassic Park") | A link list is an opportunity to tell the reader what they'll find; the platform name is already visible in the URL and the icon, so the label is free to carry information the reader doesn't have | Professional contexts where the gloss undercuts the destination (a careers page, a compliance disclosure), and any list long enough that six glosses become noise |
| hierarchy | Every capability description undercuts the capability ("I use fancy motion that makes my design more interesting that it actually is") | Self-deprecation *about the skill being sold* is a high-risk, high-signal register move: it works only when the work visible on the same page is undeniable, because the copy is spending credibility the work has to have already earned | Any product or practice whose competence is still being established, anything with an enterprise procurement path, and any surface where a reader may not see the work before reading the copy. This is the single most context-dependent finding in this library |
| typography | Two `<h1>`s in one document: "making good shit since 2009" / "Hiding bad shit since 2009" | A headline can be a pair whose second half reframes the first; the joke is structural rather than decorative, and the reader is rewarded for staying | Headlines carrying a real value proposition, where a second version dilutes rather than deepens; and any case where only one is seen by search engines and social previews |
| hierarchy | Six enterprise client names as headings with no descriptions | When the client names alone are the strongest available evidence, adding case-study prose subtracts from them; the restraint is the argument | Practices whose contribution to famous work was small — the bare name then overclaims |
| hierarchy | Employment history with `NOW` as the current-year marker | Using a word rather than a year for "current" makes a timeline that never goes stale and reads at a glance | Formal CV contexts where an actual date is expected |
| layout | A percentage-counter preloader (`Start / 00 / %`) | A preloader is only defensible when it is covering a real, measurable load — and when it is, showing the actual percentage is more honest than an indeterminate spinner | Fast-loading pages, where the preloader manufactures the wait it then narrates. `57-immersive-experience` §6.2 requires a stated reason for it |

## Strengths
- **The link-gloss device.** Six social links, each labelled by what it
  actually contains. Cheap, transferable, and it makes a footer readable.
- **A voice that is genuinely a differentiator**, not a tone applied to
  generic copy — the jokes are specific to the actual capabilities being
  described.
- **Client names carrying the work claim** with no supporting prose.
- **`NOW` as the timeline's current marker.**

## Limitations
- **The visual system is entirely unobservable.** No stylesheet, no
  `font-family`, three colour values, zero media queries and zero
  keyframes in the document; everything is injected by the JS bundle.
  This entry is a **voice and copy reference only** — do not cite it for
  layout, type, colour, geometry or motion.
- **The self-deprecating register is the most context-dependent finding
  in this library.** It works here because a decade of Ford/UFC/NFL work
  sits on the same page. Transplanted onto a practice still establishing
  competence, the identical copy reads as a disclaimer.
- **No JS, no page.** With CSS and content dependent on the bundle,
  there is no meaningful no-JS or slow-connection path visible.
- **Full contact details published in plain text** (phone number, and an
  email behind Cloudflare's obfuscation only).
- Duplicate `<h1>` in one document has SEO and social-preview
  consequences that were not evaluated.

## Best used for
- Copywriting and voice: link glosses, capability descriptions, timeline
  markers, headline pairs.
- Deciding when client names should stand alone.
- A worked example of register risk — read alongside its Limitations.

## Unsuitable for
- Any visual, layout, typographic, colour or motion reference.
- Practices whose competence is not already evidenced on the same page.
- Enterprise or regulated contexts.
