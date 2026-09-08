# Design Implications: Quick14 — web design studio

| Dimension | Observation | Transferable principle (Level 3) | When this would NOT transfer |
|---|---|---|---|
| hierarchy | `<h1>` = outcome + multiplier + deadline ("double conversions in just 14 days"), subhead repeats the mechanism | For a productized service, the headline's job is to state the *deliverable and its bound*, not the positioning; the subhead then owes the mechanism that makes the bound credible | Products whose value is not reducible to a bounded deliverable (platforms, tools, anything usage-priced) — a false bound is worse than none |
| hierarchy | Testimonials placed singly *between* sections, each attributed to a named CEO with company, before the testimonials section itself | Distributing proof at the seams — right after each claim — answers the objection where it arises; one testimonial block answers them all in a place the reader has already decided to skip | Thin proof: distributing three testimonials across a page makes the shortage more visible than grouping them |
| hierarchy | Two pricing tiers, no "Most Popular" pill, differentiated by a plain-language "who this is for" line | The recommended-tier badge is not required to steer a two-tier choice; a sentence naming the buyer situation does the same work without the template chrome | Three-plus tiers where the middle genuinely needs anchoring, and the badge is doing real work rather than convention |
| hierarchy | Turnaround stated *inside* each pricing tier ("2-3 days" / "12-14 days (Per page 2-3 days)") alongside the add-on price | When speed is the product, time belongs in the price table as a line item next to the money — not in a separate "process" section where it can't be compared | Services with variable delivery time; publishing a number you can't hold is a commitment, not a design choice |
| hierarchy | Step 1 = "Book a 15-minute call… No BS, no sales pitch" | Name the objection to the first step inside the first step; the friction being removed is *fear of the sales call*, not lack of information | B2B enterprise flows where a discovery call is expected and the disclaimer reads as unserious |
| hierarchy | Thin portfolio explained: "While new projects are loading… check out some of our non-NDA projects" | A visible gap is better addressed than padded — an explanation converts "they have little work" into "they have work under NDA" at no cost | When the explanation isn't true; and when the gap is large enough that naming it draws more attention than it deflects |
| hierarchy | The nav CTA is a keyboard shortcut — "Press B to Book a Call" | A keyboard shortcut as the primary CTA is a register signal: it tells a technical audience the site was built rather than assembled, and does it in the nav's own space | Non-technical audiences; touch-primary traffic, where the shortcut is invisible and the label reads as broken. Requires a visible click affordance regardless |
| color | Four near-identical warm creams (`#FFF5EE`, `#FCEBDF`, `#FFF4EB`, `#FFEADC`), each used equally | Adjacent sections can be separated by grounds that differ by only a few percent of warmth — the reader registers a boundary without registering a colour change; contrast is spent on content, not on section dividers | Systems needing dark mode or high-contrast support, where four near-identical grounds collapse into one; and anywhere the boundary must be obvious (interactive regions, form steps) |
| color | The one saturated colour (`#FF6800`) appears only inside SVG ornaments and the logo, never as a text or surface colour | An accent can be reserved entirely for marks and ornament, leaving the type system monochrome on a warm ground — the accent then reads as a brand signature rather than as emphasis | Products where the accent must carry state or interactivity (links, focus, validation) — reserving it for decoration leaves those roles unassigned |
| imagery | Work items labelled "client type / name / scope" | Leading with the *buyer's own category* rather than the client's name lets a visitor find themselves in the list before they recognise any brand | Portfolios whose client names are the proof (recognisable enterprise logos) — leading with "Startup" there discards the asset |

## Strengths
- **A complete, legible offer IA**: hero (bounded promise) → logos →
  who it's for (three named buyer types with bespoke marks) → three-step
  process → work → two-tier pricing with turnaround → reviews →
  objection FAQ → CTA. Every section answers a purchase question.
- **Proof distributed at the seams** rather than pooled in one block.
- **Pricing without template chrome** — no "Most Popular" pill, tiers
  differentiated by buyer situation and turnaround.
- **Objections pre-empted at the point of friction** ("No BS, no sales
  pitch"; "What if I don't like my designs?").
- **A four-cream ground sequence** that separates sections without
  spending contrast.
- **The accent reserved for ornament and mark only.**

## Limitations
- **"4 Spots left" is an unverifiable scarcity claim** placed above the
  `<h1>`. `44-product-psychology` treats fabricated urgency as a rule
  violation, not a tactic — a scarcity claim is only usable when the
  number is real, visibly derived, and falsifiable. Nothing on the page
  ties it to anything. **Do not transfer this element.** It is recorded
  here because it is part of what the page does, not because it works.
- **Struck-price anchoring** (`$3000+` beside `$4800+`) carries the same
  burden: an anchor that was never a real price is a fabricated
  reference point. Transferable only where the higher figure is a
  genuine list price.
- **Visual system largely unobservable.** Webflow's stylesheet was not
  fetched: type, spacing, radii and the rendered use of the four creams
  are all `Unknown`. This is an offer/copy reference, not a visual one.
- **Webflow's three default breakpoints only** (991/767/479px) — no
  evidence of a considered responsive strategy.
- **No `prefers-reduced-motion` handling visible** alongside GSAP, a
  running marquee, and Webflow interactions.
- **"Press B to Book a Call" could not be tested**, and no fallback
  affordance for touch users was observable.

## Best used for
- Productized-service and agency landing pages: offer sequencing,
  pricing-tier anatomy without template chrome, objection-led FAQ.
- Deciding where testimonials go.
- Section separation via near-identical grounds.
- Reserving an accent for ornament while the type stays monochrome.

## Unsuitable for
- Any visual-system reference (type, spacing, geometry all unobserved).
- The scarcity counter and the struck-price anchor — both fail
  `44-product-psychology`'s real-vs-fabricated-urgency test as presented.
- A responsive-design reference.
