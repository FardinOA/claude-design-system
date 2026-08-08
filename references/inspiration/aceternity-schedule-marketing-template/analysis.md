# Design Reference Study — Aceternity "Schedule Marketing Template"

## Reference

A purchasable Next.js/Tailwind UI template ("Schedule Marketing
Template") sold by Aceternity UI, studied both at its sales/listing
page and at its live rendered demo (reskinned as a fictional
scheduling product, "Shape AI"). See `reference.md` for full
Observation Capability detail and — importantly — the framing note
that **this is a template, not a real company's marketing site**; the
"Shape AI" branding is placeholder demo content, and several pieces of
metadata (page `<title>`, meta description) were left over from a
differently-named template ("Startup Landing"), confirming this
specific deployment was reskinned without a full content audit.

---

## 1. Executive Summary

This reference teaches something different from a real-product case
study like this library's Huly study: it's most valuable not as an
example of good marketing copy or positioning (its copy is
deliberately, extensively self-satirizing — "Uptime guaranteed lol,"
a pricing section that states outright it's built to steer buyers
toward the middle tier, a testimonial section that admits its
testimonials come from people who "don't use it") but as a **component
and layout showcase**: a features section built as a bento grid of
genuinely varied, visually rich widget cards (a wallet/payment card, a
chat/DM card, a world-map/analytics card, a team-task card) rather than
uniform icon-title-description tiles, and a hero paired with a
lightweight, believable "product-in-use" widget (a mini calendar/
meeting-list card) instead of a full app screenshot. The single most
useful thing this study surfaces, though, is close to accidental: the
template's own joke copy functions as an unusually candid, self-
naming index of common SaaS-marketing anti-patterns — decoy pricing,
fake testimonials, feature-bloat, and AI-washing are all named outright
by the template's own placeholder text, which makes this reference as
useful for *what to avoid, stated in the vendor's own words* as for
what to reuse.

---

## 2. Observation Capability

Summarized from `reference.md`: `WebFetch` + raw `curl`/`grep` only, no
screenshots, no rendering, no interaction. One methodological wrinkle
specific to this study: the Aceternity sales-listing page streams its
content as Next.js RSC payloads rather than plain HTML, and had to be
recovered via direct payload-string extraction rather than a normal
`WebFetch` pass (see `reference.md`); the live template page, by
contrast, returned plain server-rendered HTML text directly. Every
finding below is OBSERVED (raw HTML/CSS/copy read directly) /
SOURCE-DERIVED (vendor-stated metadata, `WebFetch` pass) / INFERRED /
`Unknown`.

---

## 3. Product & Business Context

```text
Product (real): a purchasable UI template, sold by Aceternity UI to
  developers, via Lemon Squeezy checkout (`aceternity.lemonsqueezy.
  com`) — confirmed OBSERVED from the sales-listing page.
Product (simulated, within the template's demo content): "Shape AI," a
  fictional call-scheduling/booking SaaS — NOT a real company; treated
  throughout this study as placeholder demo content, not as evidence
  of real product positioning.
Category (real product being sold): dev-tooling / UI component-and-
  template marketplace.
Category (simulated demo content): B2B SaaS / scheduling & booking
  software (the category the template is dressed up to represent).
Primary audience (real): developers/agencies buying a template to
  reskin for their own product.
Primary conversion (real): purchase via Lemon Squeezy checkout, from
  the `ui.aceternity.com` listing page.
Business model: one-time template purchase (not the simulated
  product's own business model, which is fictional and not
  meaningfully analyzable).
Evidence: OBSERVED (Lemon Squeezy checkout link, template-marketplace
  framing on the listing page). Confidence: HIGH.
```

This dual-layer framing — a real template product wrapped around a
fictional demo product — is carried through every section below;
where a finding is about the *template as a template*, it's marked
Real; where it's about the *simulated scheduling-product content*,
it's marked Simulated, and simulated-layer findings are explicitly
lower-weight for business/positioning lessons (there is no real
business to learn positioning strategy from) and higher-weight for
component/layout/copy-pattern lessons (which transfer regardless of
the underlying content being fictional).

---

## 4. Product DNA

```text
Product category: Real — dev tooling / UI template marketplace.
  Simulated — B2B SaaS / scheduling.
Audience: Real — developers/agencies. Simulated — N/A (fictional).
Business model: Real — one-time template purchase.
Primary conversion goal: Real — template purchase. Simulated —
  "Get Started" → /login (demo-only, non-functional in this study's
  scope).
Emotional register: playful, self-aware, developer-humor-forward — the
  register is consistent whether read as "template vendor's voice" or
  "in-universe demo copy," which is itself notable (see §8).
Brand personality: confident and unpolished-on-purpose — the template
  doesn't try to hide that it's a demo; it leans into the joke instead.
Trust strategy (real product): implicit — "look how good this template
  looks and works" is the entire pitch; no explicit trust signals
  (reviews, usage counts) were found on the listing page in the
  content this session could recover.
Differentiation strategy (real product): visual/component richness —
  "bento grid... microinteractions," per the listing page's own
  description — the differentiation claim is craft quality, not price
  or a unique feature.
Information density: Simulated content is dense and varied (multiple
  unrelated widget types in one bento grid) — see §14.
Content strategy: Simulated copy uses comedy/self-awareness as its
  primary device, not persuasion.
Visual personality: light-mode-only (no `dark:` Tailwind variant usage
  found anywhere in source — OBSERVED, HIGH confidence), rounded/pill-
  heavy (`rounded-full` appears 88 times in source), soft large drop
  shadows on floating card elements.
Motion personality: SOURCE-DERIVED only — the listing page's own copy
  states the template is "built with... motion for react" and is
  "tastefully filled with microinteractions"; no independent runtime
  fingerprint (e.g. `data-framer-*` attributes) was found to confirm
  this directly from the live template's markup. Confidence: MEDIUM
  (vendor-stated, not independently verified).
Interaction personality: `Unknown` — no interaction observable this
  session.
Conversion strategy: Real — single template-purchase CTA path via
  Lemon Squeezy. Simulated — "Get Started"/"Signup"/"Login," generic
  SaaS conversion chrome with no functional backend in this study's
  scope.
Evidence: mixed OBSERVED/SOURCE-DERIVED. Confidence: HIGH on structure
  and copy; MEDIUM on motion/interaction (vendor-claimed, unverified).
```

**What makes this feel like *this* template rather than a generic
one?** Not the simulated product's positioning (there isn't a real one
to speak of) — it's the **candor of the placeholder content**. Most
template demo copy plays it straight ("Lorem ipsum," or generic
"Feature One / Feature Two" filler). This template's demo copy instead
jokes directly about the SaaS-marketing tropes it's demonstrating —
which is a genuinely distinctive choice for a *template's* brand voice
specifically, even though it would never survive into a real shipped
product (see the Non-Copying Rule, §37).

---

## 5. Category Context

```text
Primary category: dev tooling — UI component/template marketplace.
Secondary category (simulated): B2B SaaS / scheduling & booking
  software (the category being role-played).
```

**Category conventions followed (real):** single-page template
listing with a live preview link, purchase-via-third-party-checkout
(Lemon Squeezy) — standard for the indie/solo-developer template-
marketplace category (Framer/Webflow/Gumroad-style template sellers
follow the same shape).

**Category deviations (real):** unusually candid, joke-forward demo
copy instead of straight-faced placeholder content — most template
marketplaces (ThemeForest, Framer Marketplace) use neutral, generic
filler copy that doesn't call attention to itself.

**Category conventions followed (simulated scheduling-SaaS layer):**
calendar/meeting-widget hero visual, feature bento grid, trust-logo
strip, stats/social-proof band, tiered pricing, testimonials, FAQ,
footer — this is a textbook SaaS-marketing-page skeleton, matching
category convention closely (unlike Huly, which deviated structurally
via its competitor-mapped section design).

**Differentiation opportunities for another product in this
category:** the transferable mechanism here isn't about scheduling-SaaS
positioning (there's no real positioning to learn from a fictional
product) — it's about **template/starter-kit hygiene**: when reskinning
a generic template for a real brand, every layer of content (page
title, meta description, footer nav labels, FAQ copy) needs auditing,
not just the hero and pricing numbers — this template's own leftover
"Startup Landing" title/description is a live example of exactly the
gap a real launch needs to close (§28, §29).

---

## 6. Experience Map

```text
Entry → nav is a standard 6-item SaaS nav (Home, Product, Pricing,
  Blog, Login, Signup) — no scope-establishing signal beyond convention.
First impression → hero pairs a two-line, mixed-weight headline
  ("Effortless Call Scheduling" / "That Makes your Life Easier") with
  a schedule/calendar widget card showing two mock meetings with
  avatars — the product-in-use visual sits beside the claim rather
  than below it.
Primary argument → a "Trusted by Industry Leaders" logo strip
  (Aceternity UI, Gamity, Host it, Asteroid Kit — all Aceternity's own
  other products/templates, not real third-party logos — OBSERVED),
  followed by a stats band, then the bento-grid features section.
Proof → the stats band ("19.4% cheaper than competitors," "94.32%
  uptime guaranteed lol") is proof-shaped but content-empty — every
  number is either a joke or unsourced; this is placeholder-proof, not
  real proof, and should be read as a structural example only (§28).
Objection handling → none identifiable — no section maps to a specific
  visitor objection the way Huly's GitHub-sync section did.
Product understanding → the bento-grid features section functions as
  the product-understanding beat, though its cards show unrelated
  widget types (payment, chat, team-task, analytics) rather than
  scheduling-specific functionality — see §10, §14.
Conversion → pricing section (Hobby/Promise/Pro tiers), testimonials,
  FAQ, footer, in that order.
Post-click experience → `Unknown` (the real "Get Started"/"Signup"
  links were not followed; likely non-functional demo links).
```
Evidence: OBSERVED (raw HTML text extraction). Confidence: HIGH on
structure/copy/order.

## 7. Experience Arc

The page follows the closest thing to the *textbook* default arc in
this library so far — Arrival → Orientation (hero) → Curiosity (widget
preview) → Understanding (bento features) → Proof (stats/logos,
albeit content-empty) → Desire (pricing) → Confidence (testimonials) →
Action (FAQ/footer) — a clean match to the Arrival→...→Action default,
unlike Huly's breadth-first deviation. This makes it a useful *contrast
reference*: where Huly deliberately traded a distinct "Desire" beat for
proof-of-breadth, this template's structure keeps every beat separate
and conventional — a genuinely different, also-valid structural choice,
appropriate when a product's story is naturally linear rather than a
multi-tool consolidation claim (see the Contradictions/Comparison
section, §30).

---

## 8. Emotional Register

```text
serious ↔ playful: strongly playful — nearly every content block
  contains a joke or self-aware aside.
quiet ↔ loud: quiet visually (light, white-dominant, restrained accent
  use per source), loud in comedic voice — an interesting register
  split similar in shape to Huly's "quiet visuals, loud claims" split,
  but here the loudness is comedic rather than positioning-aggressive.
premium ↔ accessible: accessible/casual — no premium visual signaling
  (no dark luxury palette, no editorial typography claims verifiable).
warm ↔ clinical: warm-via-humor rather than warm-via-empathy.
editorial ↔ functional: functional, short section copy throughout.
traditional ↔ experimental: traditional structure (§7), experimental
  only in tone/voice.
minimal ↔ expressive: visually restrained (per source evidence),
  content-expressive (jokes, varied widget types).
trustworthy ↔ energetic: deliberately undercuts its own trustworthiness
  for comedic effect ("uptime guaranteed lol") — appropriate for a
  template demo, actively dangerous if shipped as real copy (§37).
crafted ↔ technical: reads as crafted in comedic voice, not technical.
```
Evidence: OBSERVED (raw copy). Confidence: HIGH — this axis is read
directly from text, not inferred from unseen visuals.

---

## 9. Information Architecture

```text
Nav → Home / Product / Pricing / Blog / Login / Signup
   ↓
Hero (claim + widget visual)
   ↓
Trust logo strip
   ↓
Stats band
   ↓
Bento-grid features (multiple unrelated widget-style cards)
   ↓
Pricing (3 tiers: Hobby / Promise / Pro)
   ↓
Testimonials ("People Love Us")
   ↓
FAQ (partially mismatched/leftover content — see §28)
   ↓
Footer (Pages / Socials / Legal)
```
This is a conventional, unremarked SaaS marketing sequence — its value
as a study subject is structural/component-level (§10, §14), not
narrative-sequencing innovation the way Huly's was.

## 10. Section-by-Section Design Anatomy

```text
1. Navigation — Purpose: standard wayfinding. Role: navigation. Content:
   Home/Product/Pricing/Blog/Login/Signup. Evidence: OBSERVED.

2. Hero — Purpose: state the core claim, pair it with a believable
   product-in-use visual. Content: "Effortless Call Scheduling / That
   Makes your Life Easier" + body copy + "Get Started" CTA + a schedule/
   calendar widget card (2 mock meetings, avatar stacks, "on Gmeet"
   platform tag, "Marketing" category tag, a live-clock-style "9:41"
   header echoing iOS status-bar mockup conventions). Role: orientation,
   demonstration. Evidence: OBSERVED.

3. Trust logo strip — Purpose: borrow credibility via a familiar SaaS
   convention. Content: 4 logos, all of which are Aceternity's own
   other products (Aceternity UI, Gamity, Host it, Asteroid Kit), not
   independent third parties. Role: trust (structurally), though the
   actual logos undercut the convention's real purpose once
   recognized — see §28. Evidence: OBSERVED.

4. Stats band — Purpose: proof-shaped reassurance. Content: 4 stats,
   each either a joke ("uptime guaranteed lol") or unsourced/
   unverifiable. Role: proof (structurally present, content-empty).
   Evidence: OBSERVED.

5. Bento-grid features — Purpose: demonstrate visual/component range.
   Content: a 5-column, fixed-row-height (`auto-rows-[25rem]`) CSS
   grid containing at least: a world-map/analytics-style card
   ("Connect with people all over the world"), a "Superb Analytics"
   dashboard-style card, a wallet/payment card ("$12,000 Total
   Balance," a masked card number, Visa/PayPal/Apple Pay chips), a
   chat/DM-style card ("Select a conversation to start messaging"),
   and a team-task/kanban-style card ("Invite team members," "Research
   / High / 10 comments / 3 files"). None of these are actually
   scheduling-specific. Role: component showcase, not coherent feature
   communication — see §14, §28. Evidence: OBSERVED.

6. Pricing — Purpose: conversion. Content: Hobby (free) / Promise
   ($299) / Pro ($199) tiers — note the Promise tier is priced *higher*
   than Pro in the extracted text order, which is either a genuine
   layout/naming inversion in the source or an artifact of this
   session's text-extraction order — flagged, not resolved, `Unknown`
   which. Copy states outright: "we are going to make the middle one
   much more attractive than the rest of the pricing tiers so you buy
   what we want you to buy." Role: conversion (and, unusually,
   explicit self-critique of the conversion mechanism itself).
   Evidence: OBSERVED.

7. Testimonials ("People Love Us") — Purpose: social proof. Content:
   copy admits testimonials come from people who "don't use it."
   Role: trust (structurally), content-empty/self-undercutting.
   Evidence: OBSERVED.

8. FAQ — Purpose: objection handling. Content: intro copy is literal
   "Lorem ipsum dolor sit amet..." placeholder text left unfinished;
   one visible Q&A pair ("What is the purpose of this website?" →
   "Record interviews. Centralise feedback automatically.") doesn't
   match the scheduling product at all — almost certainly leftover
   content from a different Aceternity template (a user-research/
   feedback tool). Role: objection handling, structurally present,
   content mismatched. Evidence: OBSERVED — this is a genuine
   reskinning-hygiene failure, not intentional satire like the rest of
   the page's jokes (the joke sections are self-aware and coherent;
   this one reads as an accidental leftover). See §28.

9. Footer — Purpose: utility close. Content: "Pages" column lists "All
   Products / Studio / Clients" — again mismatched to a scheduling
   product, consistent with the FAQ mismatch, reinforcing this is
   boilerplate-not-fully-reskinned rather than an isolated slip.
   Socials (Facebook/Instagram/Twitter/LinkedIn), Legal (Privacy/ToS/
   Cookie Policy), "© shape.ai". Role: navigation, trust (legal links).
   Evidence: OBSERVED.
```

## 11. Transition Intelligence

Single-page template with a conventional stacked-section structure;
no evidence of the kind of continuous-background section-bridging
technique found in the Frosty Delight study, nor of a deliberately
sequenced narrative transition like Huly's. Section boundaries appear
to be standard, independent stacked blocks — `Unknown` whether any
scroll-reveal treatment softens these boundaries live, not verified
this session. Nothing here rises to a distinct, promotable transition
pattern.

---

## 12. Storytelling & Narrative Arc

Structurally conventional (§7). The one genuinely notable narrative
device is **the demo content narrating its own mechanisms out loud** —
the pricing section explaining its own anchoring tactic, the
testimonials section admitting its proof is hollow. This isn't a
narrative technique a real product would use (§37), but it is a
legitimate, useful device specifically for *template/component demo*
content aimed at a developer audience who will appreciate the
meta-commentary while evaluating the template's actual visual/
component quality independent of its placeholder copy.

## 13. Visual Design & Design System Extraction

```text
## Typography
`Unknown` — no font-family evidence recoverable beyond a Next.js
  `next/font` loaded class (`inter_5972bc34-module__OU16Qa__className`)
  — STRONG INFERENCE that the typeface is Inter, given the class name
  literally contains "inter" (Confidence: MEDIUM-HIGH — a class name
  is a strong signal but not a rendered confirmation).

## Color
Light-mode-only — zero `dark:` Tailwind variant classes found anywhere
  in source (OBSERVED, HIGH confidence). Background usage:
  `bg-white` (29 occurrences, dominant), grayscale utility classes
  (`bg-gray-700/900/800/400/200/50`), `bg-black` used sparingly (5
  occurrences). No systematic brand-hue naming (like Huly's `blue`/
  `orange`) was found — colors appear to be drawn from Tailwind's
  default gray/black/white palette rather than a custom brand ramp.

## Shape
`rounded-full` used extremely heavily (88 occurrences — avatars, pills,
  icon buttons), `rounded-xl` (22), `rounded-lg` (8), `rounded-2xl`
  (4) — a pill/circle-heavy shape language. Multiple large, soft,
  bespoke arbitrary-value shadows confirmed in source, including one
  very large soft glow (`shadow-[0_0_200px_80px_rgba(...)]`, likely a
  decorative background glow) and several dramatic floating-card drop
  shadows (`shadow-[0px_123px_35px_...]`, `shadow-[0px_44px_12px_...]`)
  — consistent with a "floating card" visual language, not a flat one.

## Spacing
`Unknown` beyond confirming Tailwind's systematic spacing-scale
  utilities are in use throughout (no rendered rhythm assessment
  possible).

## Components
Bento-grid card system (5-col, `auto-rows-[25rem]` fixed-height grid);
  schedule/meeting-list widget card; stats-band tiles; pricing cards
  (3 tiers); logo-strip tiles; testimonial cards; FAQ accordion
  (structure inferred from section presence, interaction unconfirmed).

## Motion
See Motion Intelligence (§16).
```

## 14. Components

- **Bento-grid feature card system** — purpose: showcase visual/
  component range via genuinely varied widget types (payment, chat,
  map/analytics, task-management) inside a fixed-row-height grid,
  rather than uniform feature tiles. This is the single most
  transferable *component-level* asset in this study (§26).
- **Schedule widget hero card** — purpose: give the hero a believable
  product-in-use preview without a full app screenshot; built from a
  mock meeting list with avatar stacks and a platform tag ("on
  Gmeet"). Lighter-weight to build and maintain than a real product
  screenshot, at the cost of being less literally truthful about the
  actual product UI (a real implementation would need this to reflect
  the real app, not stay a mockup indefinitely).
- **Pricing card set** — 3 tiers, one visually emphasized — a standard
  pattern; see §28/§30 for its connection to the existing cross-cutting
  "template pricing table" anti-pattern entry.
- **Trust-logo strip** — populated here entirely with the vendor's own
  other products rather than independent third parties — a hollow
  instance of a normally-legitimate component (§28).

## 15. Responsive & Mobile Intelligence

```text
Desktop: base Tailwind classes throughout, confirming a shared base
  layer.
Tablet/Mobile: `md:`/`lg:`/`sm:` responsive-prefixed classes confirmed
  present (e.g. `grid-cols-1 md:grid-cols-2`, `grid-cols-2 sm:grid-
  cols-4`), confirming genuine column-count changes at breakpoints —
  stronger evidence of real reflow (not just resizing) than a site with
  no responsive-prefixed grid-column changes would offer. Actual
  rendered behavior not verified this session.
```

## 16. Motion Intelligence

```text
IMPLEMENTED MOTION: `Unknown` specifics — the listing page's own
  vendor copy claims "motion for react" (Framer Motion's current
  package name) is used and that the template is "tastefully filled
  with microinteractions," but no independent runtime fingerprint
  (e.g. `data-framer-*` attributes, inline animated style props) was
  found in the live template's raw HTML to confirm this directly.
  Evidence type: vendor-stated metadata (SOURCE-DERIVED, self-
  reported). Confidence: MEDIUM — plausible and typical for an
  Aceternity template (their component library is built on Framer
  Motion), but not independently confirmed from this specific
  deployment's markup.
OBSERVED MOTION: none — no live rendering available this session.
INFERRED MOTION: none confidently inferable beyond the vendor claim
  above.
UNKNOWN MOTION: all specific timing/easing/trigger detail.
```
No claim in this study describes how any animation on this template
actually looks, feels, or times — this is the one area where this
study has meaningfully less direct evidence than the Huly study, which
was able to confirm specific implemented-motion details (transition
classes, keyframe names) directly in raw markup; this template's
motion, if any, appears to be applied via JS at runtime rather than
via static utility classes visible in the initial HTML.

## 17. Product UI as Marketing

Not meaningfully applicable in the way it was for Huly — there is no
real product UI being marketed here. The template's bento-grid
component showcase (§10.5, §14) functions as the closest analogue: it
markets the *template's* visual/component range by displaying varied
widget mockups, not a real product's actual interface. The transferable
lesson is about template/component-library marketing specifically —
showing breadth of visual capability through varied card content — not
about product-UI-as-marketing for a real SaaS product.

## 18. Accessibility

`Unknown` across the board — no rendering available, no `alt` text
content captured in this session's extraction, no semantic-structure
assessment possible. No compliance claim of any kind is made.

## 19. Performance & Engineering Inference

```text
Framework: Next.js (confirmed via `_next/static/chunks`) — HIGH
  CONFIDENCE, OBSERVED.
Styling: Tailwind CSS, extensive utility + arbitrary-value classes —
  HIGH CONFIDENCE, OBSERVED.
Typography: `next/font` loading pattern, likely Inter — MEDIUM-HIGH
  CONFIDENCE.
Motion library: vendor-claimed Framer Motion/"motion for react" — 
  MEDIUM CONFIDENCE (self-reported, not independently fingerprinted).
Metadata hygiene: confirmed leftover/mismatched `<title>` and meta
  description from a different template ("Startup Landing") — HIGH
  CONFIDENCE, OBSERVED — a genuine, concrete engineering/process
  finding, not a subjective critique.
```

## 20. Psychology

The distinctive psychological mechanism here isn't one engineered on
the visitor by the page — it's the page **naming the mechanisms
usually engineered on visitors, out loud**: the pricing section
naming decoy-tier anchoring, the testimonial section naming fake-
proof-sourcing, the stats band naming meaningless-metric padding. Read
as a demo/portfolio artifact for developer buyers, this functions as a
wink of shared awareness ("we know how this genre works, and so do
you") rather than persuasion aimed at a real visitor. This is a
legitimate register choice for a *template's own marketing*, aimed at
a technically literate buyer audience — and a completely different
audience/context than the *simulated* Shape AI product would actually
have if it were real (§37).

## 21. Conversion Strategy

```text
Real product (template): single path — "Buy" via Lemon Squeezy, from
  the listing page. No graduated/staged CTA sequence observed.
Simulated product (Shape AI): conventional "Get Started"/"Signup"
  CTAs, non-functional in this study's scope, offering no genuine
  conversion-psychology lesson since the underlying flow doesn't exist.
```
No removal test or objection-mapping exercise is meaningful here — the
simulated product's CTAs have no real objection to answer, and the
real product's single-CTA path is too simple to yield a conversion-
strategy lesson beyond "a template listing page needs exactly one
clear purchase path," which is a low-value, near-trivial finding
stated for completeness rather than depth.

## 22. Distinctive vs. Generic, and Category-Convention Classification

- **Bento-grid component showcase with unrelated widget types** —
  product-specific decision, specific to template/component-library
  marketing (showing range, not coherent feature communication).
- **Self-satirizing placeholder copy** — brand-specific/experimental
  decision, genuinely novel as a *template vendor's* voice; would be
  brand-*inappropriate*, not brand-specific, if it were a real
  product's actual copy.
- **Light-mode-only design** — a category deviation worth noting only
  because Aceternity's own component-library brand (and its listing-
  page site) supports dark mode while this specific template product
  doesn't — an internal inconsistency, not a considered choice this
  study has evidence for either way.
- **Standard SaaS section sequence** (§7, §9) — category convention,
  followed closely and without deviation.
- **Trust-logo strip populated with the vendor's own products** —
  product-specific (and, per §28, a hollow instance of an otherwise
  legitimate convention).

## 23. Design DNA

```text
Emotional Register: playful, self-aware, developer-humor-forward
Visual Grammar: light, pill/rounded-heavy, floating-card shadows
Information Architecture: conventional linear SaaS sequence
Hierarchy Strategy: `Unknown` (not rendered)
Typography Strategy: likely Inter (STRONG INFERENCE); scale/hierarchy
  `Unknown`
Color Strategy: light-mode-only, grayscale-dominant, no confirmed
  custom brand-hue ramp
Layout Strategy: bento grid (5-col, fixed-row-height) as the signature
  structural device
Motion Strategy: vendor-claimed, unconfirmed from this session
Interaction Strategy: `Unknown`
Narrative Strategy: conventional Arrival→...→Action arc, undercut
  intentionally by self-aware placeholder copy
Conversion Strategy: single-path, low-complexity (real product); inert
  (simulated product)
Craft Allocation: component/layout variety appears to be where the
  actual craft investment sits (per available evidence); copy craft is
  intentionally jokey rather than persuasive
Product-Specific Signature: candor — the template says the quiet part
  (of SaaS-marketing convention) out loud, in its own placeholder copy
```
**Cross-check against Product DNA (§4):** consistent — no
disagreement flagged, since both analyses independently converge on
"candor/self-awareness" as the actual signature, distinct from the
simulated product's (nonexistent) real positioning.

---

## 24. Design Problems & Decisions

```text
## Design Problem
Problem: a template vendor needs to demonstrate a component library's
  visual/interaction range within one demo page, without the content
  needing to be a real, coherent product.
Who experiences it: template buyers evaluating visual/component
  quality before purchase.
Why it matters: buyers need to see breadth (does this library handle
  payment UIs? chat UIs? dashboards?) more than they need to believe a
  fictional product's specific value proposition.
Constraint: a single scheduling-product page doesn't naturally need a
  payment card, a chat widget, or a kanban task card — including them
  requires either forcing incoherent content into the page, or
  accepting the incoherence as an acceptable tradeoff for range
  demonstration.
Evidence: STRONG INFERENCE (the bento grid's actual card content is
  observed and demonstrably unrelated to scheduling; the underlying
  motive is inferred, not stated).
Confidence: MEDIUM-HIGH.

## Design Decision
Decision: accept narrative incoherence in exchange for visual/
  component range — fill the bento grid with varied, unrelated widget
  types rather than scheduling-specific feature cards.
Alternative considered: `Unknown` — never fabricated.
Why this decision fits: a template's buyer is evaluating the library,
  not the fictional product — range matters more than a coherent
  feature story for this specific audience.
Tradeoff: if this exact page structure/content were shipped as a real
  product's marketing (not just a template demo), the incoherence
  would actively confuse a real visitor evaluating scheduling software
  — this decision is correct *for a template demo* and wrong *for a
  real launch*, which is exactly why the Non-Copying Rule (§37) matters
  here more than in most studies.
Evidence: STRONG INFERENCE. Confidence: MEDIUM-HIGH.
```

## 25. Principles (Level 3)

1. **A component/template showcase optimizes for demonstrating range,
   not narrative coherence** — the audience (developers evaluating a
   library) needs breadth-of-capability evidence, not a believable
   product story; this is a fundamentally different design problem
   than marketing a real product, even when the surface format
   (a SaaS landing page) looks identical.
2. **Placeholder/demo copy that names its own genre's clichés can
   function as a legitimate, audience-appropriate brand voice for a
   developer-facing template product** — but the same copy would be a
   trust-destroying liability if shipped as a real product's actual
   marketing (§37) — the technique's appropriateness is entirely
   audience-and-context-bound.
3. **Reskinning a generic template for a specific brand requires
   auditing every layer of copy, not just the hero/pricing** — this
   template's own leftover page title, meta description, FAQ content,
   and footer nav labels (all mismatched to "Shape AI"/scheduling)
   demonstrate exactly the failure mode a real reskin needs to avoid.
4. **A lightweight, mock-data product-preview widget in the hero can
   substitute for a full app screenshot** — cheaper to build/maintain,
   at the cost of being less literally truthful; appropriate for early-
   stage or template contexts, less appropriate once a real,
   presentable product UI exists to show instead (contrast with Huly's
   `patterns/conversion/live-product-cta.md`, which argues for showing
   the real thing when possible).

---

## 26. Pattern Library

Two patterns cleared the promotion gate (Decision Tree 6.6) — a third
candidate (self-aware placeholder copy) was deliberately *not*
promoted, since its only legitimate use case (template-vendor demo
voice) is narrow enough, and its misuse risk (shipped as real product
copy) high enough, that documenting it as a Design Anti-Pattern /
Non-Copying note (§28, §37) serves future sessions better than
presenting it as a reusable "pattern."

**1. Component-Showcase Bento Grid** (`patterns/layout/`) — build a
features section as a bento grid of genuinely varied, visually
distinct widget cards to demonstrate component/visual range, for
template, component-library, or portfolio marketing specifically —
explicitly not for a real product's actual feature communication,
where card content needs to stay coherent with what the product does.

**2. Widget-Style Product Preview in Hero** (`patterns/hero/`) — pair
a hero claim with a lightweight, mock-data product-preview card
(rather than a full app screenshot) when a real, presentable product
UI doesn't yet exist or isn't ready to show — with an explicit
sunset condition: replace it with the real UI once one exists (see the
companion False Friend entry, §27, and the cross-reference to
`patterns/conversion/live-product-cta.md` from the Huly study).

## 27. False Friends

```text
## False Friend
Pattern: Widget-Style Product Preview in Hero (mock data, not real UI).
Why it looks reusable: cheap to build, visually convincing at a
  glance, commonly used in template/demo contexts.
Hidden dependency: it depends on the visitor not needing (or not being
  able to check) whether the widget reflects the real product — true
  for a template buyer evaluating visual style, false for a real
  product's actual prospective customer.
Why blindly copying it fails: a real, launched product using a
  permanently-mocked hero widget instead of its actual UI risks the
  same credibility gap Huly's live-product-CTA pattern was built to
  avoid (`patterns/conversion/live-product-cta.md`) — visitors
  eventually notice when a "preview" never matches the real app.
Avoid when: a real, presentable product UI already exists — show that
  instead, per the Huly study's live-product-CTA reasoning.
```

## 28. Design Anti-Patterns

```text
## Design Anti-Pattern
What happens: the pricing section's own copy states it's designed to
  make the middle tier "much more attractive... so you buy what we
  want you to buy."
Why it hurts: decoy/anchor pricing, when a real visitor notices the
  manipulation (as this copy makes impossible not to), damages trust
  at the exact moment a purchase decision is being made.
Where appropriate/not: emphasizing a recommended tier via scale,
  color, or a benefit-forward line is a legitimate, common pattern
  (per this plugin's own `references/anti-patterns.md` "template
  pricing table" entry) — the anti-pattern is the *manipulative intent*
  being real and, here, admitted outright, not the visual emphasis
  itself.
Evidence: OBSERVED (pricing section copy). Confidence: HIGH.
Better alternative: emphasize a recommended tier because it genuinely
  fits the most common buyer, stated honestly, not because it's
  engineered to override buyer judgment.
```

```text
## Design Anti-Pattern
What happens: trust-logo strip, stats band, and testimonials section
  all present proof-shaped content (logos, percentages, quotes) that
  is either self-referential (the "trusted by" logos are the vendor's
  own other products), joke/unsourced (the stats), or explicitly
  hollow (testimonials from people who "don't use it").
Why it hurts: on a real product, this exact structural pattern
  populated with real-feeling-but-empty content is indistinguishable,
  at a glance, from genuine social proof — which is precisely how real
  sites end up shipping fabricated trust signals, a violation this
  plugin's own `references/anti-patterns.md` already flags under
  "Fabricated urgency"/trust-and-persuasion anti-patterns generally.
Where appropriate/not: entirely appropriate as a joke in a template
  demo aimed at developers; entirely inappropriate the moment any of
  this structure ships with real (but padded, unsourced, or
  self-referential) content.
Evidence: OBSERVED. Confidence: HIGH.
Better alternative: real usage numbers, real named customers with
  permission, or omit the section entirely rather than fill the slot
  with something that merely looks like proof.
```

```text
## Design Anti-Pattern
What happens: the page `<title>`, meta description, FAQ intro/one Q&A
  pair, and a footer nav column ("All Products / Studio / Clients")
  all contain content left over from a different, more generic
  template ("Startup Landing"), not updated for the "Shape AI"/
  scheduling reskin.
Why it hurts: on a real launch, unaudited leftover metadata and copy
  directly damages SEO (a mismatched title/description) and can
  visibly confuse real visitors (an FAQ answer about "interviews" and
  "feedback" on a scheduling product's page).
Where appropriate/not: this is a genuine hygiene gap, not a
  demonstrated technique — there's no context where it's the "right"
  choice; it's flagged here as a realistic failure mode anyone
  reskinning a template needs to actively check for, not as a pattern
  with legitimate uses.
Evidence: OBSERVED (title/meta-description text, FAQ content, footer
  nav labels, all directly inconsistent with the scheduling-product
  framing). Confidence: HIGH.
Better alternative: a full content/metadata audit pass — every string
  visible to a user or a search engine — as a required step before
  treating a reskinned template as launch-ready.
```

## 29. Failure Modes

- **Component-Showcase Bento Grid**, used on a real product's actual
  marketing site (not a template demo), risks the same incoherence
  this study flags in §24 — a features section whose cards don't
  relate to what the product does confuses rather than informs a real
  buyer.
- **Widget-Style Product Preview in Hero**, left in place after a real
  product UI becomes presentable, risks the credibility gap named in
  §27's False Friend entry.

## 30. Contradictions Found / Pattern Comparison-Synthesis

No direct contradiction against existing `patterns/` entries. One
useful **comparison**, not a contradiction: this template's hero uses
a **mock-data widget preview**, while the Huly study's
`patterns/conversion/live-product-cta.md` argues for linking directly
to a **real, live product instance** instead. These aren't in tension
— they're two different tools for two different maturity stages
(no presentable real UI yet, vs. a real UI that's ready to be shown),
and the Aceternity study's False Friend entry (§27) explicitly states
the sunset condition connecting them: use the mock widget only until a
real UI exists, then switch to Huly's pattern. This is exactly the
kind of relationship worth recording once a second, related reference
exists (`39-website-case-study` §3, Three-or-More-References model —
noted here at two references as an early, non-mandatory synthesis
note, not a full synthesis entry, since the model calls for three).
One additional connection worth flagging for the shared cross-cutting
index: this study's decoy-pricing anti-pattern (§28) is closely related
to, but more specific than, the existing `references/anti-patterns.md`
"template pricing table" entry — not yet proposed for promotion there
per that document's own recurrence bar (this is the first time this
plugin's research has directly observed a vendor *admitting* the
manipulation in its own copy), but flagged here as a strong future
candidate if a third study surfaces the same admission pattern.

## 31. Decision Rules

- IF building a template/component-library demo for a developer
  audience, THEN visual/component range in a showcase section can
  reasonably outweigh narrative coherence — this does not hold for a
  real product's actual marketing site.
- IF a hero needs a product-in-use visual but no presentable real UI
  exists yet, THEN a lightweight mock-data widget is an acceptable
  interim choice, with an explicit plan to replace it with the real UI
  once available.
- IF reskinning a generic template for a specific brand, THEN audit
  every layer of copy and metadata (title, meta description, footer
  nav, FAQ) before launch, not just the hero and pricing numbers.
- IF a pricing page emphasizes one tier, THEN the emphasis should be
  justifiable honestly (it fits the most common buyer) rather than
  engineered purely to override buyer judgment.

## 32. Design Decision Graph

```text
PRODUCT NEED: demonstrate a UI component library's visual/interaction
  range to a developer buyer
     ↓
USER NEED: quickly assess whether the library can build a variety of
  real-world UI types (payments, chat, dashboards, task boards, not
  just scheduling)
     ↓
DESIGN CONSTRAINT: a single-page scheduling-product demo doesn't
  naturally need most of these UI types
     ↓
DESIGN DECISION: build the features section as a bento grid of varied,
  unrelated widget cards, accepting narrative incoherence
     ↓
VISUAL/INTERACTION IMPLEMENTATION: 5-column, fixed-row-height bento
  grid; payment/chat/map/task widget cards; self-aware joke copy
  throughout to lampshade the incoherence rather than hide it
     ↓
EXPECTED USER EFFECT: template buyer sees library range at a glance,
  without needing the demo product to be believable
     ↓
OBSERVED RESULT: `Unknown` — no purchase/conversion data available
     ↓
TRANSFERABILITY: ★★★☆☆ — context dependent; reusable specifically for
  template/component/portfolio showcases, not for real-product feature
  communication (§29)
```

---

## 33. Reuse Matrix

```text
| Pattern | Category | Register | Reuse | Avoid | Confidence |
|---|---|---|---|---|---|
| Component-Showcase Bento Grid | Dev tooling / template / portfolio marketing | Any | High (in-category) | Real-product feature sections needing coherence | HIGH |
| Widget-Style Product Preview in Hero | Early-stage / pre-launch SaaS, templates | Any | Medium (interim use only) | Products with a presentable real UI already | MEDIUM |
```

## 34. Context-Suitability Matrix

```text
                              Best | Good | Neutral | Avoid
Component-Showcase Bento Grid: template/component-library marketing,
  design-tool portfolios — Best
                              general multi-feature SaaS (if cards stay
  coherent to the actual product) — Neutral
                              single-capability products, real products
  needing coherent feature proof — Avoid
Widget-Style Hero Preview:   pre-launch/early-access products with no
  presentable UI yet — Best
                              products with a real, ready-to-show UI —
  Avoid (use `patterns/conversion/live-product-cta.md` instead)
```

## 35. Similar Product Retrieval Tags

```text
ui-template, component-library, dev-tooling, bento-grid,
next-js-template, tailwind-template, saas-landing-template,
placeholder-content, light-mode-only, template-marketing
```

---

## 36. Category Transfer Rules

```text
### Project Management SaaS / Productivity SaaS / Collaboration SaaS
Useful: component-showcase bento-grid *structure* (5-col, fixed-row-
  height grid) as a layout device, refilled with genuinely coherent
  feature cards for the real product.
Should not transfer: the unrelated widget content itself, the
  self-aware joke copy, the mock-data hero widget once a real UI
  exists.

### Developer SaaS
Useful: the bento-grid layout technique transfers natively (developer
  audiences are also this template's own target buyer). The
  self-aware comedic voice is the one register element that could,
  cautiously, translate to a developer-facing real product IF the
  team deliberately wants that voice — with the explicit caveat that
  it must be applied to true statements, not admissions of
  manipulation.

### B2B SaaS (general) / Consumer SaaS
Useful: metadata/reskin-hygiene lesson (§28, §37) — universally
  applicable regardless of category, since it's a process failure
  mode, not a design technique.
Should not transfer: hollow trust-logo strips, unsourced stats bands,
  fake testimonials — regardless of category, these are anti-patterns,
  not conventions to emulate, template-demo or not.
```

---

## 37. What Should NOT Be Learned, and What Must Not Be Copied

**Superficial/wrong lessons someone might draw, corrected:**

- Wrong: "Self-aware, joke-forward copy is a good SaaS marketing
  voice." → Corrected: it's a legitimate *template-vendor demo* voice
  for a developer audience specifically; on a real product it would
  actively destroy the trust its adjacent sections (proof, testimonials,
  pricing) depend on.
- Wrong: "A trust-logo strip or testimonials section is good to include
  regardless of whether the content is real." → Corrected: the
  structural slot is legitimate; filling it with self-referential
  logos or admittedly-hollow testimonials is the anti-pattern, not the
  section type itself.
- Wrong: "Bento grids with varied widget cards are a good features
  section for any SaaS." → Corrected: only when the cards stay
  coherent with what the actual product does — here, they deliberately
  don't, because the goal is showing library range, not communicating
  real features.

**The Non-Copying Rule, applied to this study:** nothing here should be
read as license to copy this template's exact joke copy, its exact
"Shape AI" branding, its specific bento-grid widget content
(the payment/chat/task cards are demonstrating the library, not a real
product's real features), or its pricing-tier names/numbers. What's
reusable is the *reasoning*: a bento-grid structure can showcase visual
range for template/portfolio contexts specifically; a mock-data hero
widget is a legitimate interim technique with an explicit expiration
condition; and — the most broadly useful takeaway — every layer of a
reskinned template's copy and metadata needs auditing, a lesson proven
by this template's own unaudited leftovers, not by anything it did
intentionally well.

## 38. Weaknesses & Critique

Read as a template-marketing artifact, the biggest actual flaw isn't
the joke copy (which is coherent and clearly intentional) — it's the
**inconsistency between the intentional jokes and the unintentional
leftovers**: the pricing/stats/testimonials sections are self-aware and
clearly deliberate, while the FAQ content and footer "Pages" column
read as genuinely mismatched leftovers from a different template,
undermining the very craft-and-attention-to-detail impression the rest
of the page's confident comedic voice is trying to project. For a
product whose entire pitch (per the sales-listing description) is
being "modern, minimal, and clean" and "tastefully filled with
microinteractions," unaudited leftover metadata is a real, specific
credibility gap — the same category of flaw (a mismatch between a
confident claim and what the evidence actually shows) this library's
Huly study also flagged, in a different form (§4's cross-check note).

## 39. Final Design Intelligence Summary

```text
P0 — foundational
1. Audit every layer of a reskinned template's copy/metadata (title,
   meta description, FAQ, footer nav), not just the hero and pricing.
2. Match a features section's content to what the product actually
   does — a bento grid's visual variety doesn't excuse narrative
   incoherence once it's shipped as a real product's marketing.
3. Never let a trust-signal structural slot (logos, stats, testimonials)
   ship with self-referential, unsourced, or hollow content, template
   demo or not.

P1 — highly reusable
4. A component-showcase bento grid is a legitimate, effective device
   specifically for template/component-library/portfolio marketing.
5. A lightweight mock-data hero widget is an acceptable interim
   product-preview technique, with an explicit plan to replace it once
   a real, presentable UI exists.
6. Justify a pricing tier's visual emphasis honestly (it fits the
   typical buyer), never purely as an anchoring/steering mechanism.

P2 — situational
7. A self-aware, comedic brand voice can work for a developer-facing
   template/tool demo specifically — narrow fit, high misapplication
   risk elsewhere.

P3 — this-instance-specific, do not generalize
8. The "Shape AI" branding, the specific joke copy, the specific bento-
   grid widget content, the specific pricing numbers/tier names.
```

**The 5 patterns worth remembering:** component-showcase bento grid;
mock-data hero widget (with its expiration condition); honest tier-
emphasis justification; full-metadata reskin auditing; keeping trust-
signal slots empty rather than hollow when real proof isn't available.

**The 5 patterns that should never become defaults:** self-aware joke
copy on a real product; hollow/self-referential trust logos;
unsourced "proof" stats; admitted-manipulative pricing anchoring;
leaving a widget-preview hero permanently mocked once a real UI exists.

**The 5 strongest UX lessons:** template/portfolio showcases and real-
product marketing solve different design problems even when they share
a page format; a structural slot (logos/stats/testimonials) isn't
proof by itself — the content inside it is what does or doesn't earn
trust; interim/mock content needs an explicit sunset condition, not an
indefinite lifespan; full-page metadata hygiene is part of design
quality, not a separate SEO afterthought; visual/component range and
narrative coherence are two different, sometimes competing, goals a
team has to consciously choose between.

**The 5 strongest visual lessons:** a pill/rounded-heavy shape language
(88 `rounded-full` instances) paired with soft, large floating-card
shadows reads as a coherent, deliberate visual system even without
rendering access to confirm the felt effect; light-mode-only is a
legitimate, simpler choice when dark-mode support isn't warranted;
Tailwind's default gray/black/white scale, used disciplined, doesn't
need a custom brand ramp to look systematic; a fixed-row-height bento
grid (`auto-rows-[25rem]`) is a clean structural device for uneven
card content; large soft background glows are a confirmed, deliberate
decorative technique in this specific template.

**The 5 strongest motion lessons:** (genuinely limited by this
session's evidence — motion here is vendor-claimed, not confirmed) —
a template vendor's own "microinteractions" marketing claim is not
independently verifiable from static source and shouldn't be repeated
as fact; the honest lesson is that motion claims need runtime
verification, not metadata trust — which is itself the most useful
motion-adjacent lesson this specific study can honestly offer.

**The 5 strongest storytelling lessons:** a demo/template page can use
self-aware commentary as its actual narrative device, legitimately, for
the right audience; naming a manipulation openly (as the pricing
section does) is more honest than performing it silently — but that
honesty is a joke-context privilege, not something a real product's
copy can borrow; a conventional Arrival→...→Action structure is a
valid, safe default when a product's story is genuinely linear
(contrast with Huly's deliberate deviation); leftover, mismatched copy
breaks narrative trust even when surrounding sections are polished;
narrative coherence is a resource that has to be spent deliberately,
not assumed to come free with a good page structure.

**The 5 biggest implementation risks (for a team borrowing these
patterns):** shipping a component-showcase bento grid's incoherent
content unchanged into a real product's marketing; leaving a mock-data
hero widget in place long after a real UI is ready to show; copying
the joke copy's tone into real customer-facing content; failing to
audit metadata/FAQ/footer content when reskinning any template (this
one included); treating a vendor's own motion/interaction claims as
verified fact without runtime confirmation.

**Categories where this reference is most useful:** dev tooling /
template and component-library marketing; any team building a
portfolio or component showcase; teams reskinning a third-party
template for a real launch (as a cautionary/process reference).

**Categories where this reference should NOT influence the design:**
real B2B SaaS positioning/copy strategy (there is no real positioning
here to learn from); trust/social-proof strategy for any real product
(the opposite of what's shown here is correct); any regulated,
formal, or enterprise-procurement-buyer context (the comedic register
has zero fit).

## 40. Scores

```text
Originality: 6/10 — the self-aware comedic demo-copy voice is
  genuinely distinctive for a template-marketing context; the
  underlying page structure and bento-grid technique are well-executed
  but not novel within the template-marketplace category.
Storytelling: 5/10 — coherent, conventional structure, undercut by
  the FAQ/footer content mismatches (§28, §38) that break the
  otherwise-deliberate voice.
Hierarchy: `Unknown` — not assessable without rendering.
Typography: `Unknown` — not assessable without rendering.
Motion: `Unknown` — vendor-claimed only, not independently verified;
  scoring it would fabricate confidence this study doesn't have.
Responsive Craft: `Unknown` — partial evidence only (confirmed
  breakpoint-based column-count changes), not enough to score the
  whole system.
Accessibility: `Unknown` — insufficient evidence to score.
Performance: `Unknown` — no measurement taken.
Conversion: `Unknown` — the real product's conversion path is trivial
  (single purchase CTA) and the simulated product's is non-functional;
  neither yields a meaningful score.
Overall: 5.5/10 on the evidence actually available — a well-built
  component/layout showcase whose greatest value to this design system
  is instructional (component-showcase technique, and a real,
  concrete example of what unaudited template-reskin hygiene looks
  like) rather than aspirational.
```

---

## 41. Design Intelligence Record

```text
## Design Intelligence Record

Source: Aceternity "Schedule Marketing Template," https://ui.
  aceternity.com/template-preview/schedule-marketing-template +
  https://schedule-template-aceternity.vercel.app/, studied 2026-08-08

Category: Primary — dev tooling / UI component-and-template
  marketplace. Secondary (simulated content layer) — B2B SaaS /
  scheduling & booking software.

Product DNA summary: A UI template whose real signature is candor —
  its placeholder demo copy names the SaaS-marketing clichés it's
  demonstrating (decoy pricing, hollow testimonials, padded stats)
  instead of playing them straight — a legitimate voice for a
  developer-facing template product, and a direct liability if
  mistaken for real product-marketing guidance.

Category conventions followed: standard template-marketplace listing
  + live-preview structure; (simulated layer) textbook SaaS-marketing
  page sequence (hero → trust → features → pricing → testimonials →
  FAQ → footer).

Category deviations: self-aware comedic placeholder copy naming its
  own genre's manipulative tropes outright; light-mode-only in a
  component-library brand that otherwise supports dark mode.

Differentiation opportunities: apply the bento-grid component-
  showcase structure to any template/portfolio marketing needing to
  demonstrate visual range — never apply its specific (incoherent,
  scheduling-irrelevant) card content to a real product.

Reuse Matrix: see §33 above (2 rows).

Retrieval tags: ui-template, component-library, dev-tooling,
  bento-grid, next-js-template, tailwind-template,
  saas-landing-template, placeholder-content, light-mode-only,
  template-marketing

Patterns promoted to patterns/:
  patterns/layout/component-showcase-bento-grid.md (HIGH)
  patterns/hero/widget-style-product-preview.md (MEDIUM)

False friends: widget-style mock-data hero preview (requires no
  presentable real UI to exist yet — sunset once one does; see the
  Huly study's `patterns/conversion/live-product-cta.md` for the
  pattern to graduate to).

Anti-patterns to avoid: admitted/engineered decoy pricing; hollow or
  self-referential trust signals (logos/stats/testimonials); unaudited
  leftover template metadata and copy after a reskin.

What NOT to copy: the exact joke copy, the "Shape AI" branding, the
  specific unrelated bento-grid widget content, the specific pricing
  numbers/tier names.

Future Reference guidance: when a future request involves building a
  component/template showcase, a portfolio site, or any project that
  starts from a reskinned third-party template — consider the
  component-showcase-bento-grid pattern and, especially, the reskin-
  hygiene lesson this study's own leftover metadata makes concrete;
  never consider this an example of real-product positioning or trust
  strategy to emulate.
```
