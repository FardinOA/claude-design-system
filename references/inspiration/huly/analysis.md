# Design Reference Study — Huly

## Reference

Huly — open-source "Everything App for your teams," an all-in-one
replacement for Linear, Jira, Slack, and Notion, by Huly Labs. Studied
at `https://huly.io/` and `https://huly.io/pricing`. See `reference.md`
for full Observation Capability detail — in short: no screenshot or
live-browser capability was available this session; every finding
below is either read directly from raw HTML/CSS via `curl`+`grep`
(treated as this study's OBSERVED tier, since no renderer was
available), derived from a `WebFetch` markdown-conversion pass
(SOURCE-DERIVED), or explicitly marked INFERRED / `Unknown`. No claim
below describes live motion, scroll choreography, hover feel, or
rendered responsive behavior as witnessed.

---

## 1. Executive Summary

Huly sells category consolidation, not a feature. Its entire marketing
site is built around one claim — "replace Linear, Jira, Slack, and
Notion with one open-source app" — and every section exists to make
that claim survive scrutiny: six discrete capability sections (Team
Planner, Project Management, Virtual Office, Chat, Documents, Inbox)
each get their own proof beat rather than being listed once and
dropped, GitHub sync is demonstrated as a specific, credible technical
capability (not just "integrations"), and the open-source/GitHub-star
angle substitutes for the enterprise trust signals a Notion or Linear
would show instead (logos, case studies, SOC2 badges — none observed
here). The real tension in the site, worth carrying into any future
consolidation-SaaS or developer-tool study, is that its most ambitious
promise — "Huly MetaBrain," an AI-powered second brain — is marked
"AI—TBD" on *every single pricing tier*: the most exciting section of
the homepage is currently unshippable roadmap copy, not a live
capability. A future product borrowing this site's playbook needs to
decide, deliberately, whether it can afford that same gap between
narrative ambition and current capability, or whether its own maturity
requires closing it before launch.

---

## 2. Observation Capability

Summarized here from `reference.md`: `WebFetch` (markdown conversion +
model summary) and raw-HTML `curl`+`grep` only. No screenshots, no
rendering, no interaction, no scrolling, no live animation, no
responsive-breakpoint observation, no performance measurement, no
authenticated/product-app access. Every finding below is tagged
OBSERVED (raw HTML/CSS read directly) / SOURCE-DERIVED (`WebFetch`
pass) / INFERRED / `Unknown`.

---

## 3. Product & Business Context

```text
Product: Huly — all-in-one team productivity platform
Category: B2B SaaS / productivity / project management / collaboration
Primary audience: technical/product teams already using (and paying
  for) some combination of Linear, Jira, Slack, Notion, evaluating
  consolidation to cut tool sprawl and cost
Secondary audience: open-source-first orgs and developers who value
  self-hosting and GitHub-native workflows specifically
Primary job-to-be-done: "stop paying for and context-switching between
  4+ separate SaaS tools"
Business model: open-source core (free/self-host) + paid cloud tiers
  billed on storage/bandwidth consumption, not per-seat (all tiers say
  "Unlimited users")
Primary conversion: "Start Free" → /login (self-serve, no sales gate
  observed on the marketing site)
Product maturity: core PM/collaboration features presented as live;
  the AI/"MetaBrain" layer explicitly marked not-yet-available
Competitive category: positions itself directly against 4 named
  incumbents rather than against an unnamed "old way"
Register: confident, open-source/developer-credible, mission-driven
  ("Join the Movement") — not polished-enterprise, not playful-consumer
Positioning: "Everything App for your teams" — consolidation, not a
  point solution
Major user objections (inferred): "does replacing 4 tools with 1
  actually work without losing depth in each," "is an open-source tool
  reliable/supported enough for a team's core workflow," "usage-based
  pricing — will this get expensive at scale"
What the site needs to convince the visitor of: that breadth
  (6 capability areas) doesn't come at the cost of depth in any one of
  them, and that "open source" here means credibility, not immaturity
Evidence: SOURCE-DERIVED (WebFetch structural pass, meta description,
  nav/footer content)
Confidence: HIGH
```

---

## 4. Product DNA

```text
Product category: B2B SaaS — productivity / project management /
  collaboration / developer tooling (multi-tag; see Category Context)
Audience: technical teams, PMs, and developers currently paying for
  Linear + Jira + Slack + Notion
Business model: open-source + usage-metered cloud tiers
Primary conversion goal: self-serve signup ("Start Free")
User intent: evaluate whether consolidation is credible, not just
  cheaper
Emotional register: confident, mission-driven, developer-credible
Brand personality: builder/open-source-community energy, not corporate
  enterprise polish — "Join the Movement," "Made with passion and
  Huly," gaming-loot-rarity pricing-tier names (Common/Rare/Epic/
  Legendary)
Trust strategy: technical credibility (bidirectional GitHub sync,
  "Star Us" CTA, GitHub link in primary nav) substituting for the
  enterprise trust signals (client logos, case studies, compliance
  badges) that were not observed anywhere on this site
Differentiation strategy: named-competitor substitution ("replacement
  of Linear, Jira, Slack, and Notion") + open-source credibility, not
  a unique-feature claim
Information density: high — six full capability sections plus GitHub
  sync plus MetaBrain plus documents, each with its own sub-features;
  the page is long and feature-dense, not a minimal single-message page
Content strategy: capability-by-capability proof, each section pairing
  a claim with a small feature-card cluster (typically 3–4 cards)
Visual personality: dark-theme-primary (`theme-color: #090a0c`,
  `body.bg-grey-1`), Tailwind-driven, utility-consistent — evidence
  points to restraint via system discipline, not a distinctive
  hand-crafted visual language (no unique illustration style,
  hand-lettering, or bespoke iconography was identified — SOURCE-
  DERIVED, LOW confidence on "no bespoke illustration" specifically,
  since actual imagery content wasn't visually inspected, only image
  *filenames* like `hero-illustration`, `billboard`, `collab`)
Motion personality: subtle, utilitarian CSS-transition motion
  (200–300ms opacity/color transitions throughout) plus at least two
  more deliberate techniques — a staggered background-position text-
  underline reveal, and a mobile-only infinite-marquee list — rather
  than a signature, brand-carrying motion language (see Motion
  Intelligence)
Interaction personality: at least one genuine custom interaction
  beyond click/hover is source-confirmed — `cursor-grab`/
  `cursor-grabbing` classes plus `draggable="false"` on pin-style
  images in the Virtual Office section, strongly suggesting draggable
  participant/avatar pins on a spatial office map
Conversion strategy: low-friction, repeated, non-escalating — "Start
  Free" and "See in Action" appear as the only real CTAs, repeated
  rather than varied by funnel stage
Evidence: mixed OBSERVED (raw HTML/CSS) + SOURCE-DERIVED (WebFetch)
Confidence: HIGH on structure/copy/pricing; MEDIUM on visual-personality
  and motion-personality specifics (no rendering available)
```

**What makes this feel like *Huly* rather than a generic productivity
SaaS?** Not the visual system — on the evidence available, the visual
system is disciplined but not distinctive (a standard dark-theme
Tailwind build). What's actually specific is the **positioning
aggression**: naming four real, well-known competitors by name in the
subheadline, pairing that with genuine open-source credibility (GitHub
link in primary nav, not buried in the footer; "Star Us" as a top-level
CTA sitting next to the actual conversion CTA), and pricing tiers named
like game-loot rarities instead of "Starter/Pro/Business." A generic
consolidation-SaaS would make the same feature claims in safer,
vaguer language ("replace your fragmented toolchain") and price with
conventional tier names. Huly's specific signature is *directness*
applied in two places most SaaS sites hedge: who it's replacing, and
how it names its own price tiers.

**Design DNA cross-check:** see §22 — the whole-site Design DNA
synthesis agrees with this Product DNA on positioning and brand
personality, but flags one disagreement worth carrying forward: the
*visual* execution reads as safely conventional (competent, unremarkable
dark SaaS default) while the *copy/positioning* reads as genuinely bold.
The confidence of the words is not matched by an equally bold visual
system — see Weaknesses (§30).

---

## 5. Category Context

```text
Primary category: B2B SaaS — productivity / project management
Secondary categories: collaboration software, developer tooling
  (GitHub-native workflows), knowledge management (Documents/
  MetaBrain), team communication (Chat/Virtual Office), open-source
  software
```

**Category conventions followed:** dark-theme-primary marketing site
(common in developer-facing B2B SaaS since ~2020), a persistent top nav
with Pricing/Resources/Community/Sign-in/Sign-up, a capability-by-
capability section structure, a closing CTA band before the footer,
usage-based cloud pricing with a free/self-host tier as the entry
point (a very common open-source-SaaS pricing convention — see
GitLab, Supabase, PostHog).

**Category deviations:** (1) naming four specific, named competitors
directly in the hero subheadline — most B2B SaaS avoid this and use
oblique language ("legacy tools," "fragmented toolchain"); (2) pricing
tier names borrowed from gaming loot-rarity language (Common/Rare/
Epic/Legendary) instead of the standard Starter/Pro/Business/
Enterprise ladder; (3) leading with breadth (six capability areas) as
the primary value proposition rather than leading with one sharp
wedge and expanding later — most successful category-consolidation
SaaS (Notion, ClickUp) actually launched narrow and broadened over
years; Huly's marketing presents full breadth as day-one identity.

**Differentiation opportunities for another product in this category
(mechanism, not surface):** a future project-management or all-in-one
SaaS doesn't need Huly's specific tier names or competitor list to
learn from this — the transferable mechanism is *naming the exact
substitution set explicitly and making the substitution technically
credible* (Huly does this concretely via the GitHub bidirectional-sync
section, which is a specific, verifiable capability, not a vague
"integrates with GitHub" bullet). A different product could apply the
same mechanism against a different tool stack it's realistically
replacing, backed by an equally concrete, demonstrable capability
section — not by copying "replace Linear, Jira, Slack, and Notion"
verbatim.

---

## 6. Experience Map

```text
Entry → nav establishes the "everything app" scope immediately (6+
  community/resource links, Pricing, Sign in/up) before any content is
  read — a visitor knows this is a full platform, not a single tool,
  from the nav alone.
First impression → headline names the category-consolidation claim
  directly; subheadline names the 4 competitors being replaced.
Primary argument → the six capability sections (Productivity, Virtual
  Office, GitHub Sync, MetaBrain, Documents), each pairing a claim with
  a small proof-cluster of 3–4 feature cards.
Proof → mostly technical/structural proof (bidirectional GitHub sync
  specifics, document version history, real-time collaboration
  claims) rather than social proof — no customer logos, testimonials,
  or case studies were found in the fetched structural content.
Objection handling → largely implicit: the GitHub-sync section
  functions as an objection-handling section for "will I lose my
  existing GitHub workflow," and the pricing page's free/open-source
  framing pre-empts "will this lock me in or get expensive."
Product understanding → the "Work Together. Like in the Office."
  section with a named example meeting is the closest thing to a
  concrete product-in-use demonstration.
Conversion → "Join the Movement" closing section, repeating "See in
  Action" and "Join our Slack" — notably not repeating "Start Free"
  as the final closing CTA; the emotional/community angle is
  positioned as the last word, not the transactional one.
Post-click experience → "See in Action" leads to a live, hosted
  instance of the product itself (`front.hc.engineering`) rather than
  a captive demo video or a gated sales form — a genuinely low-friction
  proof mechanism, though its actual content/state was not entered
  this session.
```
Evidence: SOURCE-DERIVED (WebFetch structural pass). Confidence: HIGH
on section order and content; the *emotional* framing per stage is
STRONG INFERENCE from copy tone, not measured.

## 7. Experience Arc

The default Arrival → Orientation → Curiosity → Understanding → Proof
→ Desire → Confidence → Action arc doesn't fit cleanly — Huly's actual
arc is closer to **Arrival → Category Claim → Repeated
Capability-Proof (×5) → Community/Mission → Action**, with "Desire" and
"Confidence" never really separated into their own beats the way a
single-product SaaS would build them. This is a direct consequence of
the site's structure: because the value proposition is *breadth*
itself, the page can't build desire around one capability without
undercutting the "everything app" claim — so it spends its narrative
budget proving breadth is real (repeated capability sections) rather
than building desire for any one of them. A future consolidation-SaaS
copying this structure should expect the same tradeoff: breadth-first
narratives sacrifice the kind of escalating desire a single-capability
product can build.

---

## 8. Emotional Register

```text
serious ↔ playful: mostly serious, with one playful spike (pricing
  tier names) — SOURCE-DERIVED (pricing page), HIGH confidence.
quiet ↔ loud: quiet in visual restraint (Tailwind-disciplined,
  no evidence of loud color/illustration), loud in positioning copy
  (naming 4 competitors outright). The mismatch between quiet visuals
  and loud claims is itself a register signature — see Product DNA.
premium ↔ accessible: accessible — free/open-source entry point,
  "Unlimited users" on every tier, no enterprise-sales gate observed.
warm ↔ clinical: closer to clinical/technical than warm — feature-card
  copy is functional and direct ("Two-way synchronization," "Advanced
  filtering") rather than emotionally warm.
editorial ↔ functional: functional — short, declarative section
  headlines and feature-card labels throughout, not long-form
  editorial copy.
traditional ↔ experimental: traditional page structure (standard
  capability-section marketing page), experimental only in the pricing
  tier naming.
minimal ↔ expressive: minimal in visual system (per DOM evidence),
  moderately expressive in copy/positioning.
trustworthy ↔ energetic: leans trustworthy via technical specificity
  (GitHub sync details) over energetic/hype language, except in the
  MetaBrain section ("Soon, Huly AI will turn it into a powerful
  asset") which is the one genuinely hype-forward beat on the page.
crafted ↔ technical: technical — feature-list-driven copy throughout,
  low use of narrative/story language outside the closing "Join the
  Movement" section.
```
Evidence: mixed OBSERVED/SOURCE-DERIVED. Confidence: MEDIUM-HIGH — copy
tone is directly readable; nothing here asserts a felt visual
impression that wasn't actually seen rendered.

---

## 9. Information Architecture

```text
Primary navigation → Pricing / Resources (Blog, Docs) / Community (6
  external platforms) / Download / Sign in / Sign up
     ↓
Homepage → 7 major content sections (Hero, Unmatched Productivity,
  Virtual Office, GitHub Sync, MetaBrain, Knowledge/Documents, Join the
  Movement) + footer
     ↓
User intent per section → establish scope (hero) → prove core-workflow
  depth (Productivity) → prove the "replace Slack" claim specifically
  (Virtual Office) → prove the "replace Jira" claim specifically
  (GitHub Sync) → prove the ambition/roadmap (MetaBrain) → prove the
  "replace Notion" claim specifically (Documents) → convert (Join the
  Movement)
     ↓
CTA → "Start Free" (pricing-gated) or "See in Action" (direct product
  access) — both repeated across the page rather than escalating
```

**The sequencing logic:** each of the four named competitors
(Linear/Jira/Slack/Notion) gets an implicit, dedicated proof section —
Productivity↔Linear, Virtual Office↔Slack, GitHub Sync↔Jira,
Documents↔Notion — even though the copy never states this mapping
explicitly. This is a deliberate structural answer to the hardest
objection a 4-way consolidation claim faces ("you can't replace 4
specialized tools with one generalist tool without losing depth
somewhere") — by giving each replaced tool its own section with
specific, non-generic proof, the page argues depth-per-area rather
than just breadth-overall. MetaBrain, which doesn't map to any of the
four named competitors, is positioned last among the capability
sections, right before the close — read as the "beyond what you asked
for" bonus, not a chip the whole pitch depends on. Evidence: STRONG
INFERENCE (the 1:1 mapping is not stated in the copy; the section
count and content strongly support it). Confidence: MEDIUM-HIGH.

## 10. Section-by-Section Design Anatomy

```text
1. Navigation
Purpose: establish full platform scope + provide low-friction entry
User question answered: "is this one tool or a suite, and can I try it
  fast?"
Content: Pricing, Resources, Community (6 links), Download, Sign in/up,
  Star Us, See in Action
Role: orientation, navigation, trust (open-source signaling via GitHub
  link placement)
Evidence: OBSERVED (raw nav markup). Confidence: HIGH.

2. Hero
Purpose: state the consolidation claim and name what's being replaced
User question answered: "what is this, and is it worth reading further?"
Content: "Everything App for your teams" + "...all-in-one replacement
  of Linear, Jira, Slack, and Notion"
Role: orientation, differentiation
Interaction/Motion: `Unknown` — not verifiable this session
Evidence: SOURCE-DERIVED. Confidence: HIGH on copy; `Unknown` on visual
  execution/motion.

3. Unmatched Productivity
Purpose: prove core task-management depth (implicit Linear parallel)
User question answered: "does the core PM workflow actually hold up?"
Content: keyboard shortcuts, team planner, notifications, time-blocking
Role: proof, education
Transition from previous: hero's abstract claim → first concrete
  capability; transition behavior could not be verified.

4. Work Together. Like in the Office. (Virtual Office)
Purpose: prove the real-time/communication claim (implicit Slack
  parallel), demonstrated via a named example meeting
Content: customizable virtual offices, audio/video, guest invites;
  drag-style pin interaction source-confirmed (`cursor-grab`,
  `draggable="false"` on pin images)
Role: demonstration, proof
Note: participant names shown (Craig Press, Makenna Bergson, Allison
  Septimus) read as demo/placeholder seed data, not verifiable
  customer proof — WEAK INFERENCE, treated as product-demo content,
  not social proof, in this study.

5. Sync with GitHub. Both Ways. (GitHub Sync)
Purpose: prove the Jira-replacement claim with a specific, credible
  technical capability
Content: two-way sync, private tasks, multi-repo, milestone migration,
  progress tracking, advanced filtering
Role: objection handling, proof, differentiation (this is the most
  technically specific section on the page)

6. Huly MetaBrain
Purpose: signal ambition/roadmap beyond the 4-tool replacement
User question answered: "where is this product going, not just what
  does it do today"
Content: 6-step interconnected workflow (create tasks → plan work →
  take notes → sync in real time → chat with team → manage projects),
  framed as building toward an AI-powered "second brain"
Role: differentiation, emotional reinforcement (ambition/vision)
Note: every pricing tier lists this feature area as "AI—TBD" — this
  section sells a *direction*, not a current capability. Evidence:
  OBSERVED (pricing page). Confidence: HIGH.

7. Knowledge at Your Fingertips (Documents)
Purpose: prove the Notion-replacement claim
Content: collaborative editing, real-time co-editing, tagging/linking/
  assigning, rich text/images/attachments/code blocks, version history
Role: proof, objection handling

8. Join the Movement
Purpose: convert, and reframe the ask from "buy a tool" to "join a
  community/mission"
Content: "Unlock the future of productivity... just getting started" +
  "See in Action" / "Join our Slack"
Role: conversion, emotional reinforcement, retention (Slack CTA
  targets community retention, not just signup)

9. Footer
Purpose: legal/utility close + reinforce open-source community breadth
Content: copyright, ToS/Privacy, 7 social/community links, "Made with
  passion and Huly"
Role: trust, navigation
```

## 11. Transition Intelligence

```text
Hero → Unmatched Productivity
visual/background continuity: `Unknown` (not rendered)
narrative transition: abstract category claim → first concrete,
  specific capability; a deliberate zoom-in, evidenced by copy
  structure alone
density transition: `Unknown`

Unmatched Productivity → Virtual Office
narrative transition: individual-task capability → team/real-time
  capability — a deliberate widening from "you" to "your team,"
  mirroring the Linear→Slack implicit mapping

Virtual Office → GitHub Sync
narrative transition: soft/human (meeting, people) → hard/technical
  (bidirectional sync, repos, milestones) — the sharpest register
  shift on the page, moving from a warmth-coded section to the most
  technical section

GitHub Sync → MetaBrain
narrative transition: current-capability proof → future-facing vision;
  this is where the page shifts from "here's what works today" to
  "here's where we're going," and it's not signposted visually in any
  way this session could confirm — worth flagging as a place where
  live transition treatment (if any exists) would matter a lot for
  whether this shift reads as intentional pacing or an abrupt tone
  change; `could not be verified this session`.

MetaBrain → Knowledge at Your Fingertips
narrative transition: vision back down to a concrete, current
  capability (Documents) — closes the "vision" excursion before the
  page's final competitor-replacement proof point

Knowledge at Your Fingertips → Join the Movement
narrative transition: last product-capability section → close;
  emotional/mission register replaces feature-proof register for the
  final beat
```
Every transition above is a *narrative*-level, copy-evidenced claim
only — no visual/background/spacing/motion transition could be
verified this session, and none of those axes are asserted above.

---

## 12. Storytelling & Narrative Arc

The page's actual narrative structure is **Category Claim → Depth
Proof (×4, mapped 1:1 to the 4 named competitors) → Ambition/Vision →
Community Close** — not a classic hook→problem→agitation→solution→
proof→CTA direct-response arc, and not the Arrival→...→Action default
either. It skips explicit problem-agitation almost entirely (there's no
"tool sprawl is costing you X" section) and substitutes *implicit*
problem framing: naming the four incumbents *is* the problem statement
— a reader who uses any of them immediately supplies their own
agitation (context-switching fatigue, subscription cost) without the
page having to state it. This is an efficient technique specifically
available to a consolidation-category product with well-known
incumbents; it doesn't transfer to a category without recognizable
household-name competitors to invoke. Evidence: STRONG INFERENCE.
Confidence: MEDIUM-HIGH.

---

## 13. Visual Design & Design System Extraction

Cite `04-typography`/`05-color-system`/`03-layout-system`/
`06-spacing-system` as the lenses; every value below is evidence-gated,
nothing filled in by convention.

```text
## Typography
Evidence: `Unknown` beyond font-loading class hints
  (`__variable_b38aaf` etc. — Next.js `next/font` variable-font
  loading is confirmed; the actual typeface family/name is not
  recoverable from class names alone). No hierarchy, scale, weight, or
  measure claims are made — none could be verified.

## Color
theme-color meta: `#090a0c` (near-black) — OBSERVED, HIGH confidence,
  confirms a dark-theme-primary site.
Background scale: Tailwind `grey-1`/`grey-2` (darkest, most-used base
  surfaces) through `grey-94`/`grey-98` (lightest, least-used — likely
  light accent cards/callouts within the dark page, not a light-mode
  toggle). Accent hues: `blue` and `orange` confirmed as named utility
  colors (used on the Virtual Office pin markers). No hex values for
  the grey ramp or accents are recoverable from class names alone —
  `Unknown`.
Contrast strategy: `Unknown` — cannot be assessed without rendering.

## Shape
Confirmed via literal arbitrary-value classes: `rounded-full` (nav
  toggle, pin markers), `rounded-[14px]` (a nav dropdown-style
  element), a drop shadow of `shadow-[0px_6px_25px_0px_#00000080]` on
  the pin markers' active/pressed state — a deliberately heavy,
  dramatic shadow for a press interaction, not a subtle one. Evidence:
  OBSERVED. Confidence: HIGH on these specific instances only — not
  generalized to "the site uses heavy shadows throughout."

## Spacing
`Unknown` — rhythm/density cannot be assessed without rendering;
  Tailwind spacing-scale utility classes are present throughout
  (`px-4.5`, `pb-7`, etc.) confirming a systematic scale is in use, not
  the specific rhythm it produces.

## Components
Nav (with hover-triggered dropdown, `group-hover/navitem`), mobile
  hamburger toggle (3-line → X via `rotate`/`translate` CSS, not a
  library), pricing cards (4 tiers + custom), feature cards (3–4 per
  capability section), draggable pin markers (Virtual Office). All
  OBSERVED from raw HTML/class structure.

## Motion
See Motion Intelligence (§16) — not restated here to avoid duplicating
  an unverified claim in two places.
```

## 14. Components

For each significant reusable component identified from source:

- **Feature-card cluster** (3–4 cards per capability section) —
  purpose: break a capability claim into scannable sub-proofs; variant:
  consistent icon+label+description pattern reused across all 5
  capability sections (OBSERVED, HIGH confidence on repetition).
- **Draggable pin marker** (Virtual Office) — purpose: represent a
  team member's presence/position in a spatial office view; states:
  resting, `cursor-grab`, `cursor-grabbing` (active drag), with a heavy
  drop-shadow lift on press — a deliberately tactile, game-like
  interaction choice for what's otherwise a productivity-tool section.
- **Pricing card** (4 named tiers + custom) — purpose: present
  usage-metered plans; notable non-standard naming (see Anti-Patterns/
  Category Deviations); all CTAs identical ("Start Free") regardless
  of tier, including the $399.99/mo tier — worth flagging as a
  potential missed differentiation opportunity for the top tier's CTA
  language.
- **Mobile marquee list** (`animate-infinityScroll`, `xs:`-only) —
  purpose: `Unknown` (content not captured in the structural fetch) —
  implementation confirmed, purpose inferred only as "likely a logo/
  tag ticker," WEAK INFERENCE.

---

## 15. Responsive & Mobile Intelligence

```text
Desktop: `Unknown` rendered layout — Tailwind base (no-prefix) classes
  observed throughout, establishing a desktop-first or shared base.
Tablet: `md:`/`lg:` responsive-prefixed utility classes confirmed
  present and applied to padding, sizing, and visibility (`lg:hidden`,
  `md:px-2.5`) — confirms breakpoint-specific rules exist. Actual
  reflow (`13-responsive-design`'s Reflow Point — different column
  counts, different nav pattern, reprioritized content) not verified
  this session.
Mobile: `xs:`/`sm:` prefixes confirmed, including at least one
  mobile-*exclusive* behavior (`xs:animate-infinityScroll`, `xs:flex`)
  — meaning at least one component genuinely changes *behavior*, not
  just size, at the mobile breakpoint. This is stronger evidence of
  real reflow than most sites offer without rendering access, but it's
  still a single confirmed instance, not a site-wide claim.
```
Mobile behavior beyond this one confirmed instance is `not verified
this session`.

## 16. Motion Intelligence

Every item below is IMPLEMENTED MOTION (confirmed in source; live
playback not observed) unless stated otherwise. No item is OBSERVED
MOTION in this study.

```text
1. Standard interactive transitions
Purpose: give hover/focus/active state changes a non-abrupt feel
Trigger: hover/focus/active pseudo-classes
Element: nav items, buttons, icons, toggle
Movement: opacity and color transitions, 200–300ms
Timing: 200ms (most instances), 300ms (a few, e.g. caption overlay)
Easing: `ease-in-out` on at least one instance; default on most
Relationship to scroll: none — these are interaction-triggered, not
  scroll-triggered
User communication: standard affordance feedback
Performance implication: negligible — opacity/color transitions are
  cheap
Accessibility/reduced-motion: `Unknown` — no `prefers-reduced-motion`
  media query was found in the fetched HTML/class content; cannot
  confirm its presence or absence definitively from this evidence
  alone (a query in a separate stylesheet wouldn't appear in inline
  class names)
Evidence: OBSERVED (raw class strings). Confidence: HIGH on
  implementation; `Unknown` on live feel.

2. Staggered background-position text reveal
Purpose: appears to progressively "draw in" an underline or highlight
  under specific phrases
Trigger: `Unknown` (likely on-load or scroll-into-view, not confirmed)
Element: at least 2 instances found, on text spans with
  `bg-[length:0%_2px]` background-size (collapsed) driven by
  `[transition:background_1.5s_2s,color_0.5s_1.5s]` and
  `[transition:background_1s_0.5s,color_0.5s_0s]` (two different
  delay offsets — 2s and 0.5s — suggesting a *sequenced*, not
  simultaneous, reveal across multiple phrases)
Movement: background-size animates from 0% to full width — a
  self-drawing underline/highlight effect
Timing: 1–1.5s duration, staggered by 0.5–2s delay
Easing: `Unknown` (not specified in the class string, likely default)
Relationship to scroll: `Unknown` — plausibly scroll-triggered given
  the delay stagger, not confirmed
User communication: sequential emphasis — directs attention to
  specific phrases one at a time rather than all at once
Purpose classification: PROGRESSIVE DISCLOSURE / ATTENTION DIRECTION
Evidence: OBSERVED (raw arbitrary-value Tailwind classes, a
  specific enough pattern that it's very unlikely to be a false read).
Confidence: HIGH on implementation existing; `Unknown` on trigger and
  live feel.

3. Draggable pin markers (Virtual Office)
Purpose: represent team-member position on a spatial office map,
  physically movable
Trigger: pointer down/drag (`cursor-grab` → `cursor-grabbing`)
Element: pin marker images (`blue-pin-image`, `orange-pin-image`)
Movement: press state adds `translate-y-[-15px] scale-[1.05]` plus a
  heavy drop shadow — a deliberate "lift off the surface" feedback on
  grab, beyond a plain cursor change
Purpose classification: SPATIAL RELATIONSHIP / ATTENTION DIRECTION —
  this is the one clearly *essential*, non-decorative interaction on
  the page: it directly demonstrates the "virtual office" spatial
  metaphor the section's whole claim depends on.
Evidence: OBSERVED (cursor classes + active-state transform/shadow
  classes + `draggable="false"` on the underlying `<img>`, which is
  the standard technique for suppressing native browser drag-ghost
  when a custom JS drag handler is doing the real work).
Confidence: HIGH on "a real drag interaction is implemented here";
  `Unknown` on how it actually feels/performs.

4. Mobile infinite marquee
Purpose: `Unknown` (likely a ticker for tags/logos/labels; exact
  content not captured)
Trigger: automatic, on-load, `xs:` breakpoint only
Element: an `<li>` list with `will-change-transform` and a custom
  `animate-infinityScroll` keyframe utility
Purpose classification: BRAND EXPRESSION or ATTENTION DIRECTION
  (cannot determine which without content) — flagged, not fully
  classified.
Performance implication: `will-change-transform` is a deliberate
  compositor-layer hint, suggesting the team specifically tuned this
  for scroll/animation performance — a positive engineering signal
  even though the animation's purpose is unconfirmed.
Accessibility/reduced-motion: `Unknown`; an always-on infinite
  animation is exactly the category `prefers-reduced-motion` support
  matters most for — worth flagging as a real risk if unaddressed,
  not confirmed either way.
Evidence: OBSERVED (class + custom keyframe name). Confidence: HIGH on
  implementation; LOW on purpose.
```

No GSAP, Framer Motion, Lottie, AOS, Embla, or Swiper references were
found anywhere in the fetched HTML — motion on this site appears to be
built on plain CSS transitions/keyframes plus custom logic in the
app's own JS bundles, not a third-party animation library. This is
itself a notable engineering-inference finding (§18): a fully custom,
lightweight motion approach rather than a library dependency, which
tracks with an open-source, engineering-forward brand identity.

## 17. Product UI as Marketing

The site's approach to showing its own product is **implied, not
displayed** in the evidence gathered this session: image filenames
(`pm.57044e5b.jpg`, `tasks-notes.69743ddd.png`, `collab.aa5fcd89.jpg`,
`billboard.a71a6e72.jpg`) strongly suggest product-UI screenshots exist
throughout the capability sections, but their actual content, framing
(isolated vs. contextualized), crop, and whether they're static or
animated could not be verified this session. The one place this
session has enough evidence to say something concrete is the
"See in Action" CTA, which links directly to a live, hosted instance
of the real product (`front.hc.engineering/workbench/platform`) rather
than a canned demo video or a gated request-a-demo form — a
meaningfully lower-friction proof mechanism than most B2B SaaS uses,
and one that only works when the product is genuinely presentable
without a guided tour. **How the marketing site makes a complicated
product feel understandable, based on available evidence:** primarily
through *narrative decomposition* — splitting one complex platform
into 5–6 named capability sections, each proved independently — rather
than through any single hero visualization technique. This is a
structural answer, not a visual one, and it's the part of Huly's
approach most transferable to another complex, multi-capability
product: decompose before you visualize.

## 18. Accessibility

Per `30-accessibility-specialist`, Five-Level Evidence Scale — nothing
below is asserted as compliant:

- No `prefers-reduced-motion` handling was confirmed present or absent
  — genuinely `Unknown`, and worth flagging given the always-on mobile
  marquee (§16.4) is exactly the pattern that most needs it.
- No `alt` text content was captured in this session's fetch depth for
  the product images — `Unknown`.
- Semantic structure (heading hierarchy, landmark regions) — `Unknown`,
  not assessed from a markdown-converted pass.
- Dark-theme-only design (no light-mode toggle found in nav or footer)
  — OBSERVED as a structural fact; contrast implications `Unknown`
  without rendering.
No WCAG compliance claim of any kind is made for this site.

## 19. Performance & Engineering Inference

```text
Framework: Next.js (App Router) — HIGH CONFIDENCE, OBSERVED
  (`_next/static/chunks/app/(website)/...`, `_next/image` optimization
  endpoint pattern)
Styling: Tailwind CSS utility-first, including extensive arbitrary-
  value classes (`bg-[length:0%_2px]`, `shadow-[0px_6px_25px_0px_
  #00000080]`) — HIGH CONFIDENCE, OBSERVED
Image strategy: Next.js Image component with automatic width/quality
  query params (`?w=1920&q=75`) — HIGH CONFIDENCE, OBSERVED; multiple
  width variants per image suggest responsive `srcset` generation is
  in use
Code splitting: many small named chunk files rather than one bundle —
  HIGH CONFIDENCE, OBSERVED (standard Next.js behavior, not a special
  effort, but confirms the team isn't shipping one monolithic bundle)
Animation architecture: plain CSS transitions/keyframes, no detected
  third-party animation library — MEDIUM CONFIDENCE (absence of
  evidence isn't proof of absence, but the search was reasonably
  thorough)
Font loading: `next/font` variable-font CSS-variable pattern
  (`__variable_*` classes) — MEDIUM-HIGH CONFIDENCE
Performance measurement: none taken — no Lighthouse/timing data,
  UNKNOWN on actual load performance
```

## 20. Psychology

Mechanisms actually engineered, with the visible mechanism named:

- **Familiarity/anchoring**, via naming four well-known competitors —
  the visitor doesn't need Huly to explain the problem; their own
  experience with Linear/Jira/Slack/Notion supplies it.
- **Authority/technical credibility**, via GitHub-sync specificity and
  a top-nav "Star Us" CTA — open-source visibility functions as a
  trust signal in place of enterprise logos/case studies, which
  weren't found.
- **Momentum/movement framing**, via "Join the Movement" and "just
  getting started" — reframes the ask from transactional (buy
  software) to participatory (join something), which lowers perceived
  commitment for a self-serve free-tier signup.
- **Reduced uncertainty via low-friction proof** — "See in Action"
  links to the real product rather than a gated demo, removing the
  step where a visitor has to trust marketing claims on faith.
No manipulative pattern (fake scarcity, dark-pattern pricing, false
urgency) was found in the evidence gathered.

## 21. Conversion Strategy

```text
Visitor objection → Section that addresses it → Evidence → CTA
"Will I lose depth replacing 4 tools with 1?" → the 4 mapped capability
  sections → specific feature lists per section → "See in Action"
"Is open source reliable enough for my team?" → GitHub-nav placement +
  "Star Us" + GitHub-sync section → repo/star visibility, sync
  specificity → "Start Free"
"Will usage-based pricing get expensive?" → pricing page's framing
  ("prioritizes open software," storage/bandwidth-based, not per-seat)
  → 4 tiers + free tier → "Start Free"
```
Removal test: the GitHub-sync section is the single highest-leverage
section for the CTA argument — removing it would leave the Jira-
replacement claim with no concrete proof, weakening the whole
4-tool-replacement pitch more than removing any other individual
section would. CTA repetition ("Start Free," "See in Action") is
non-escalating throughout — no observed urgency, scarcity, or
tier-specific CTA variation (even the $399.99/mo "Legendary" tier CTA
reads identically to the free tier's).

## 22. Distinctive vs. Generic, and Category-Convention Classification

- **Naming 4 competitors directly** — brand-specific decision (a
  deliberate positioning choice, not a category norm; most competitors
  avoid this).
- **Gaming-loot-rarity pricing tier names** — brand-specific decision,
  genuinely novel in this category (experimental/novel classification
  — no established convention for this in B2B SaaS pricing).
- **Dark-theme-primary visual system** — category convention
  (increasingly standard for developer-facing B2B SaaS since ~2020,
  not a differentiator on its own).
- **Usage-metered, unlimited-seat pricing** — category convention
  among open-source-first SaaS specifically (GitLab, Supabase, PostHog
  share this model), though still a deviation from the broader B2B
  SaaS category norm of per-seat pricing.
- **Capability-by-capability page structure** — category convention.
- **Draggable spatial-office pin interaction** — product-specific
  decision, directly required by the Virtual Office capability claim
  rather than a generic engagement flourish.

## 23. Design DNA

```text
Emotional Register: confident, technically credible, mission-framed
Visual Grammar: dark-theme Tailwind system, restrained per available
  evidence, disciplined utility-class consistency
Information Architecture: capability-by-capability, 1:1 mapped to
  named competitors
Hierarchy Strategy: `Unknown` (not rendered)
Typography Strategy: `Unknown` (not rendered)
Color Strategy: dark base (`#090a0c` theme-color) with blue/orange
  accent hues; `Unknown` beyond that
Layout Strategy: `Unknown` (not rendered)
Motion Strategy: utilitarian interaction feedback + two deliberate
  signature techniques (staggered text-underline reveal, draggable
  spatial pins) — see §16
Interaction Strategy: mostly conventional, one genuinely tactile
  interaction (drag) tied directly to a specific capability claim
Narrative Strategy: category-claim → competitor-mapped depth proof →
  vision → community close
Conversion Strategy: low-friction, repeated, non-escalating, self-serve
Craft Allocation: engineering/positioning craft (GitHub-sync
  specificity, custom drag interaction, custom text-reveal animation)
  appears higher than visual/illustration craft (no bespoke visual
  signature confirmed) — see Weaknesses
Product-Specific Signature: directness — naming competitors, naming
  price tiers unconventionally — applied specifically in the two
  places (positioning, pricing) most B2B SaaS hedge
```
**Cross-check against Product DNA (§4):** confirmed agreement on
positioning/brand personality; confirmed the one flagged
disagreement — bold copy paired with a visually conventional
execution.

---

## 24. Design Problems & Decisions

```text
## Design Problem
Problem: a 4-in-1 consolidation claim is inherently hard to believe —
  visitors reasonably assume breadth costs depth.
Who experiences it: any visitor currently paying for 2+ of the 4 named
  incumbent tools, evaluating switching cost/risk.
Why it matters: if depth-per-area isn't proven, the entire value
  proposition collapses into "a worse version of 4 better tools."
Constraint: the page can't demo all 4 replaced tools' full depth
  without becoming unreadably long.
Evidence: STRONG INFERENCE (site structure directly addresses this,
  not stated as a stated design goal).
Confidence: MEDIUM-HIGH.

## Design Decision
Problem: (above)
Decision: map each of the 4 named competitors to one dedicated
  capability section with specific, non-generic proof (esp. the
  GitHub bidirectional-sync section).
Alternative considered: `Unknown` — never fabricated.
Why this decision fits: turns an abstract breadth claim into 4
  separately falsifiable depth claims, each easier to individually
  believe than the aggregate claim.
Constraint: requires genuinely specific, credible content per section
  — a vague feature list per section would have undermined the whole
  mechanism.
Tradeoff: page length/density — a visitor has to read through 5+
  sections before the pitch is fully proven, which only works if each
  section stays specific enough to justify its own length.
Observed outcome: `Unknown` (no conversion data available).
Evidence: STRONG INFERENCE. Confidence: MEDIUM-HIGH.
```

```text
## Design Problem
Problem: the pricing page must reflect real differentiation, but the
  headline AI/MetaBrain capability isn't shippable yet.
Who experiences it: a visitor comparing tiers, expecting the AI
  feature that excited them earlier on the page to factor into the
  pricing decision.
Why it matters: a mismatch between the homepage's most exciting claim
  and the pricing page's actual tier differentiation risks reading as
  a bait-and-switch if noticed.
Constraint: can't remove the MetaBrain section (it's genuine
  differentiation/vision) but also can't price a feature that doesn't
  exist yet.
Evidence: OBSERVED (every tier lists "AI—TBD").
Confidence: HIGH.

## Design Decision
Decision: mark "AI—TBD" honestly on every tier rather than omitting
  it or implying it's included.
Why this decision fits: honesty here protects trust — an easy,
  common failure mode is implying a roadmap feature is live; Huly
  doesn't.
Tradeoff: pricing tiers currently differentiate only on storage/
  bandwidth quotas, a fairly commodity-infrastructure axis, which
  makes the tier ladder feel less compelling than the homepage's
  ambition would suggest.
Evidence: OBSERVED. Confidence: HIGH.
```

## 25. Principles (Level 3)

1. **Naming the exact substitution set makes an abstract consolidation
   claim falsifiable, and therefore more credible** — a visitor can
   check the claim against their own knowledge of the named tools,
   which a vague "replace your fragmented toolchain" claim never lets
   them do.
2. **Breadth claims need per-area depth proof, structurally mapped, not
   just listed** — a features list stays abstract; sections built
   1:1 against specific incumbents each become independently
   falsifiable, which is what makes the aggregate claim survive
   scrutiny.
3. **Honest "TBD" labeling on an unshipped headline feature protects
   trust at a real cost to pricing-tier differentiation** — the
   tradeoff should be made consciously, not accidentally, whenever a
   product's most exciting narrative beat outruns its current
   capability.
4. **A single, specific tactile interaction (the draggable office pin)
   tied directly to the capability it demonstrates communicates more
   than a generic page-wide motion language would** — motion doesn't
   need to be pervasive to be effective; it needs to be load-bearing
   exactly where the claim needs demonstrating.
5. **Directness in positioning and pricing-tier naming is a real,
   ownable differentiator precisely because most of the category
   hedges in both places** — the technique's transferability depends
   entirely on the claim being true and the substitution being
   genuinely credible; directness without credibility reads as
   overreach, not confidence.

---

## 26. Pattern Library

Full entries below; the same content is also written to `patterns/`
per Decision Tree 6.6's promotion gate (source, page/section, evidence
type, date, confidence attached to every file — see the individual
pattern files for the complete template). Five patterns cleared the
promotion gate; several other candidate observations (the mobile
marquee, the pricing-card CTA-label uniformity) did not — see Failure
Modes/Weaknesses instead, where they're discussed without being
promoted to reusable-pattern status, since their purpose or evidence
was too thin to responsibly generalize.

**1. Named-Competitor Substitution Framing** (`patterns/hero/`) — state
exactly which named tools a product replaces, in the primary
headline/subheadline, when the replacement claim is genuinely broad
and credible.

**2. Competitor-Mapped Capability Sections** (`patterns/layout/`) — map
each capability section 1:1 to a specific incumbent being replaced,
with non-generic, falsifiable proof per section, for consolidation-
category products making a multi-tool-replacement claim.

**3. Honest Roadmap Labeling on Pricing** (`patterns/pricing/`) —
label an unshipped, headline-marketed capability explicitly as not-yet-
available directly on the pricing page, rather than omitting or
implying inclusion, whenever a product's most exciting narrative claim
outruns current shippable capability.

**4. Claim-Tied Tactile Interaction** (`patterns/motion/`) — build one
genuinely tactile, non-decorative interaction (drag, in this case)
specifically where it demonstrates the exact capability claim it sits
beside, rather than distributing interaction effort evenly/thinly
across the whole page.

**5. Live-Product CTA Instead of Gated Demo** (`patterns/conversion/`)
— link a primary CTA directly to a real, usable instance of the
product itself instead of a gated demo request or a canned video, when
the product is genuinely presentable without a guided tour.

(See individual `patterns/<category>/*.md` files for the full
Purpose/Why-it-works/When-to-use/When-not-to-use/Failure-modes/
Transferability/Confidence/Retrieval-metadata/Implementation-notes/
Accessibility template on each.)

## 27. False Friends

```text
## False Friend
Pattern: Naming named competitors directly in hero copy.
Why it looks reusable: it's memorable, specific, and clearly worked
  well enough for Huly to lead with it.
Hidden dependency: requires (a) the named competitors to be genuinely
  well-known to the target audience, and (b) the replacement claim to
  be credible enough to survive a visitor mentally checking it against
  real experience with those tools. Missing either condition turns
  directness into overreach.
Why blindly copying it fails: a product replacing lesser-known or
  narrower tools gains nothing from naming them (no shared audience
  recognition), and a product whose replacement claim is thin invites
  exactly the scrutiny this technique deliberately provokes — badly.
Avoid when: the competitors aren't broadly recognized by the target
  audience, or the product can't back the claim with area-by-area proof
  as specific as Huly's GitHub-sync section.
```

```text
## False Friend
Pattern: Gaming-loot-rarity pricing tier names (Common/Rare/Epic/
  Legendary).
Why it looks reusable: distinctive, memorable, easy to imagine copying
  onto any SaaS pricing page for a quick personality boost.
Hidden dependency: only reads as confident/playful-credible when the
  brand's whole register (open-source, developer/gamer-adjacent
  audience, "Join the Movement" mission framing) already supports
  informality. It depends on the rest of the brand having earned it.
Why blindly copying it fails: on a product whose buyer is enterprise
  procurement or a risk-averse, traditionally corporate audience, the
  same naming reads as unserious at exactly the moment trust matters
  most — pricing decisions.
Avoid when: the target buyer evaluates the product through a formal
  procurement process, or the rest of the brand's register is
  corporate/enterprise rather than developer/community-forward.
```

## 28. Design Anti-Patterns

```text
## Design Anti-Pattern
What happens: the pricing page's only real tier differentiation is
  storage/bandwidth quota, while the homepage's most exciting
  capability (MetaBrain/AI) is marked "TBD" on every tier.
Why it hurts: a visitor who got excited about MetaBrain on the
  homepage arrives at pricing expecting it to matter, and instead has
  to choose between tiers that differ only on infrastructure quotas —
  a mismatch between narrative excitement and purchase-decision
  substance.
Where appropriate/not: honest TBD-labeling itself is right (§24); the
  anti-pattern is *not adjusting the homepage's emphasis* to match what
  pricing can currently substantiate — this is appropriate to flag as
  a risk for any product marketing a roadmap feature prominently before
  it's monetizable, not appropriate to read as "never mention roadmap
  features."
Evidence: OBSERVED (pricing page). Confidence: HIGH.
Better alternative: either de-emphasize MetaBrain's prominence
  relative to shipped capabilities until it's priceable, or make the
  roadmap framing on the homepage section itself more explicit ("here's
  what's coming, not billed yet") so the pricing page doesn't feel like
  a letdown by contrast.
```

```text
## Design Anti-Pattern
What happens: all four pricing tiers, including the $399.99/mo top
  tier, use the identical CTA label "Start Free."
Why it hurts: a $399.99/mo commitment and a $0 tier signup are not the
  same action or the same buyer psychology, and identical CTA copy
  misses a chance to speak to the top tier's likely buyer (a team
  lead/budget-holder) differently than the free tier's likely buyer
  (an individual evaluator).
Where appropriate/not: uniform CTA labels are fine, even good, for
  reducing decision friction across *similar* tiers; less appropriate
  once a tier's price point implies a genuinely different buyer and
  decision process.
Evidence: OBSERVED (pricing page). Confidence: HIGH.
Better alternative: vary CTA language by buyer stage even while
  keeping the underlying flow identical (e.g. "Start Free" on lower
  tiers, "Talk to Sales" or "Get Started" with a different downstream
  step on the top tier) — not evaluated further here since it's outside
  this study's evidence.
```

## 29. Failure Modes

- **Named-competitor substitution framing**, pushed too far, decays
  into a claim war rather than a value proposition if the page ever
  leads with *more* competitor names than proof sections can support —
  the mechanism only works while the ratio of "named competitor" to
  "dedicated proof section" stays 1:1, as it currently does.
- **Competitor-mapped capability sections**, at more than ~5–6 mapped
  areas, risk the same failure the page's own emotional-register
  analysis flags: a breadth-first structure that never builds
  escalating desire for any one capability, because narrative budget
  is spent proving coverage instead.
- **Honest roadmap TBD-labeling**, overused across many tiers/features,
  can make a pricing page feel like it's mostly unfinished rather than
  mostly honest — it depends on TBD items staying a minority of what's
  listed.

## 30. Contradictions Found

None found against existing `patterns/`/`references/anti-patterns.md`
entries — this is the second reference study in this library (after
`frosty-delight-icecream-landing`), studying an unrelated category
(B2B SaaS vs. D2C food), so no direct overlap in extracted patterns to
compare against yet.

## 31. Decision Rules

- IF a product genuinely, credibly replaces several well-known named
  tools AND the target audience recognizes those tools, THEN name them
  directly in the primary headline/subheadline rather than hedging with
  vague "fragmented toolchain" language.
- IF a marketing site claims multi-capability breadth, THEN map each
  capability section to a specific, falsifiable proof point (not a
  generic feature list), prioritized in proportion to how central that
  capability is to the overall claim.
- IF a headline capability isn't yet shippable, THEN label it honestly
  wherever pricing/purchase decisions are made, AND consciously decide
  how much homepage prominence it still deserves relative to shipped
  capabilities.
- IF a product has one capability whose value depends on a spatial or
  physical metaphor (an office, a map, a canvas), THEN that is the
  capability most worth a genuine, non-decorative interactive
  demonstration — not a generic page-wide animation budget spread
  evenly.

## 32. Design Decision Graph

```text
PRODUCT NEED: prove a 4-tool-consolidation claim is credible, not
  reductive
     ↓
USER NEED: verify that switching from 4 specialized tools to 1
  generalist tool doesn't cost workflow depth
     ↓
DESIGN CONSTRAINT: can't demo full depth of 4 tools without
  unreadable page length
     ↓
DESIGN DECISION: map each named competitor to one dedicated,
  specifically-proved capability section (esp. GitHub bidirectional
  sync for the Jira claim)
     ↓
VISUAL/INTERACTION IMPLEMENTATION: 5+ capability sections, each with a
  3–4 card feature cluster; one section (Virtual Office) gets a
  genuine tactile drag interaction tied to its specific spatial claim
     ↓
EXPECTED USER EFFECT: each named-tool objection gets individually
  resolved before the visitor reaches pricing
     ↓
OBSERVED RESULT: `Unknown` — no conversion/behavioral data available
     ↓
TRANSFERABILITY: ★★★★☆ — reusable with adaptation; requires a genuine,
  credible, named substitution set and the willingness to build
  proof-specific (not generic) content per mapped section
```

---

## 33. Reuse Matrix

```text
| Pattern | Category | Register | Reuse | Avoid | Confidence |
|---|---|---|---|---|---|
| Named-Competitor Substitution Framing | B2B SaaS / consolidation | Confident, technical | High (when claim is credible + audience knows the names) | Enterprise/formal register, unproven claim | HIGH |
| Competitor-Mapped Capability Sections | Multi-capability SaaS | Any | High | Single-capability products | HIGH |
| Honest Roadmap Labeling on Pricing | Any SaaS with an unshipped headline feature | Any | High | N/A — broadly safe | HIGH |
| Claim-Tied Tactile Interaction | Any product with a spatial/physical-metaphor capability | Any | Medium-High | Products with no spatial/physical claim to demonstrate | MEDIUM |
| Live-Product CTA Instead of Gated Demo | Self-serve SaaS with a presentable product | Accessible, confident | Medium-High | Complex enterprise product needing guided onboarding | MEDIUM |
| Gaming-loot-rarity pricing tier names | Developer/community-forward SaaS only | Playful-confident, open-source | Low — narrow fit | Enterprise/procurement-buyer register | LOW (False Friend, §27) |
```

## 34. Context-Suitability Matrix

```text
                              Best | Good | Neutral | Avoid
Named-Competitor Framing:    dev-tool/consolidation SaaS with
  household-name competitors — Best
                              general B2B SaaS with credible
  replacement claim — Good
                              consumer apps — Neutral
                              enterprise/regulated software — Avoid
Competitor-Mapped Sections:  multi-capability SaaS — Best
                              single-capability SaaS — Avoid
Honest Roadmap Labeling:     any product marketing an unshipped
  feature — Best; no Avoid case identified
Claim-Tied Tactile Interaction: spatial/collaboration products
  (virtual office, whiteboard, map) — Best
                              generic dashboard/forms products — Avoid
                              (no natural spatial claim to demonstrate)
Live-Product CTA:            self-serve, UI-legible products — Best
                              complex enterprise workflow tools
  needing guided context — Avoid
```
Context Adaptation — fintech: named-competitor framing and playful
pricing-tier names both carry meaningfully higher risk (regulatory/
trust register) and should default to Avoid without a strong stated
reason. Healthcare: same. Developer tools: this is the register Huly's
own techniques are native to — high fit across the board.

## 35. Similar Product Retrieval Tags

```text
b2b-saas, productivity, project-management, collaboration,
open-source, developer-tooling, consolidation-saas, dark-ui,
usage-based-pricing, github-native, self-serve-conversion,
multi-capability-platform, category-substitution-positioning
```

---

## 36. Category Transfer Rules

```text
### Project Management SaaS
Useful Huly principles: competitor-mapped depth proof; honest
  roadmap-TBD labeling.
Potentially transferable: named-competitor substitution framing, if a
  genuinely credible replacement claim exists.
Patterns requiring adaptation: usage-metered pricing (many PM tools are
  per-seat by convention — a departure needs its own justification).
Patterns that should not transfer: gaming-loot pricing-tier names,
  unless the target audience is genuinely developer/community-forward.

### Productivity SaaS
Useful: claim-tied tactile interaction (build one real interaction
  where the core value claim needs demonstrating, not a generic motion
  budget).
Transferable with adaptation: breadth-first narrative structure — only
  if the product is genuinely broad; a narrow productivity tool should
  not borrow this structure.
Should not transfer: named-competitor framing, unless replacing
  specific, recognized incumbents.

### Collaboration SaaS
Useful: live-product CTA instead of gated demo, when the collaborative
  surface is visually legible without narration.
Transferable: spatial/tactile interaction for any literal "space"
  metaphor (virtual office, whiteboard, canvas).
Should not transfer: assuming social proof isn't needed — Huly's
  substitution of technical credibility for social proof is a real gap
  worth deliberately deciding on, not an unexamined default (§37).

### Developer SaaS
Useful: nearly everything studied here transfers most natively to this
  category — GitHub-nav placement, "Star Us" CTA, technical-specificity-
  as-trust-signal, and even the pricing-tier naming convention are all
  native to a developer audience.

### B2B SaaS (general)
Useful: honest roadmap labeling; competitor-mapped proof sections.
Requires adaptation: named-competitor framing and playful pricing
  naming both need a register check against the actual buyer (self-
  serve technical evaluator vs. formal procurement).
Should not transfer as a default: the complete absence of customer
  logos/testimonials/case studies — this may be a genuine gap in
  Huly's own site, not a technique to emulate (§37).

### Consumer SaaS
Least applicable category for this reference overall — Huly's
  mechanisms (named B2B competitor substitution, GitHub-credibility,
  usage-metered team pricing) are largely B2B-specific and don't map
  cleanly onto a consumer buying context.
```

---

## 37. What Should NOT Be Learned, and What Must Not Be Copied

**Superficial/wrong lessons someone might draw, corrected:**

- Wrong: "Dark theme + Tailwind = premium developer-SaaS feel." →
  Corrected: dark-theme-primary is a *category convention* here, not a
  differentiator (§22) — the actual differentiators evidenced in this
  study are positioning directness and structural proof-mapping, not
  the color theme.
- Wrong: "Naming competitors always works." → Corrected: it depends
  entirely on audience recognition and claim credibility (§27's False
  Friend); most products lack both.
- Wrong: "Playful pricing-tier names make pricing feel more approachable
  in general." → Corrected: this only holds for a register that has
  already earned informality elsewhere; it's a narrow, register-
  dependent technique, not a general pricing-page improvement (§27).
- Wrong: "No customer logos/testimonials/case studies is fine for a B2B
  SaaS." → Corrected: this may well be a genuine, unaddressed gap in
  Huly's own site (§39 Weaknesses), not a validated absence-is-fine
  pattern — don't copy an omission just because a studied reference has
  it.

**The Non-Copying Rule, applied to this study:** nothing here should be
read as license to copy Huly's exact tier names ("Common/Rare/Epic/
Legendary"), its exact competitor list, its exact section copy/
headlines, its specific imagery, or its specific drag-interaction
visual treatment. What's reusable is the *reasoning*: map claims to
falsifiable proof; be honest about what's not shippable yet; spend
interaction craft where a claim specifically needs demonstrating. A
future product should derive its own competitor set (if any), its own
tier names (if a personality-forward naming convention fits its own
register), and its own interaction choices from its own capabilities —
never Huly's specific choices transplanted wholesale.

## 38. Weaknesses & Critique

What an Awwwards-style critique (`33-awwwards-judge`) would flag, based
on available evidence: the visual system reads as competently
conventional rather than distinctive — no confirmed signature visual
device (illustration style, typographic voice, a recurring motif)
comparable in boldness to the positioning copy itself; the gap between
"we'll name our competitors and price tiers unconventionally" (bold)
and "we'll use a standard dark Tailwind SaaS template otherwise" (safe)
is the site's central tension (§4, §23). Separately, and more
substantively: **no customer logos, testimonials, case studies, or
usage/adoption numbers were found anywhere in the fetched content** —
for a product asking visitors to replace 4 tools they already trust,
the near-total absence of third-party social proof (substituted
entirely by open-source/GitHub credibility) is a real, specific gap,
not a stylistic choice to admire. Whether this gap is intentional
(a deliberate open-source-credibility-only trust strategy) or simply
early-stage/incomplete could not be determined from available evidence
— flagged as `Unknown`, not assumed either way.

## 39. Final Design Intelligence Summary

**Ranked lessons:**

```text
P0 — foundational
1. Map breadth claims to falsifiable, per-area proof sections instead
   of a single features list.
2. Label unshipped headline capabilities honestly wherever purchase
   decisions are made (pricing).
3. Build interaction/motion craft where a specific claim needs
   demonstrating, not spread evenly as page-wide decoration.

P1 — highly reusable
4. Name specific, recognized substitutes when the replacement claim is
   credible and the audience shares that recognition.
5. Link a primary CTA to a real, usable product instance when the
   product is presentable without narration.
6. Use technical specificity (not adjectives) as the trust mechanism
   when social proof isn't yet available.
7. Cross-check a product's most exciting narrative beat against what
   pricing can currently substantiate.

P2 — situational
8. Usage-metered, unlimited-seat pricing, for open-source-first
   products specifically.
9. A dedicated spatial/tactile interaction, only for products with a
   genuine spatial-metaphor capability.
10. Breadth-first (not wedge-first) narrative structure, only for
    products whose value proposition genuinely is breadth from day one.

P3 — Huly-specific, do not generalize
11. Gaming-loot-rarity pricing-tier names.
12. The specific 4-competitor list (Linear/Jira/Slack/Notion).
13. The specific drag-pin visual treatment and shadow values.
14. "Join the Movement" mission-framing language verbatim.
```

**The 5 patterns worth remembering:** competitor-mapped capability
sections; honest roadmap labeling on pricing; claim-tied tactile
interaction; live-product CTA instead of gated demo; named-substitution
positioning (when credible).

**The 5 patterns that should never become defaults:** gaming-loot
pricing-tier names as a general technique; naming competitors without
a credibility check; identical CTA copy across wildly different price
points; an always-on animation with unconfirmed reduced-motion support;
omitting social proof by default rather than by deliberate strategy.

**The 5 strongest UX lessons:** structural decomposition beats a single
hero visualization for explaining a complex product; falsifiable,
mapped proof beats an aggregate claim; honesty about roadmap gaps
protects trust at pricing; interaction craft should be claim-specific,
not evenly distributed; a low-friction live-product CTA can replace a
gated demo when the UI is self-explanatory.

**The 5 strongest visual lessons:** (genuinely limited by this
session's inability to render the page) — dark-theme-as-category-norm,
not differentiator; a confirmed disciplined-but-unremarkable Tailwind
system; deliberate shadow weight on the one interaction meant to feel
tactile; accent-hue restraint (two named accents: blue, orange); the
rest is honestly `Unknown` and should stay that way rather than be
guessed at.

**The 5 strongest motion lessons:** motion doesn't need to be pervasive
to be effective — one load-bearing interaction beats many decorative
ones; a staggered text-reveal can direct attention sequentially without
JS libraries; `will-change-transform` on a continuous animation is a
real performance-craft signal; custom CSS-only motion (no third-party
library detected) is a legitimate, lightweight approach; always-on
animation needs a confirmed reduced-motion story, which this site
doesn't visibly have.

**The 5 strongest storytelling lessons:** naming the substitution set
functions as implicit problem-agitation, skipping a step most direct-
response copy spells out explicitly; breadth-first narratives trade
away escalating desire for coverage-proof; a vision/ambition beat
(MetaBrain) works best positioned after core-capability proof, not
before it; a mission-framed close ("Join the Movement") can replace a
transactional close for a self-serve, community-adjacent product;
narrative sequencing can implicitly map to named competitors without
ever stating the mapping outright.

**The 5 biggest implementation risks (for a team borrowing these
patterns):** shipping a "TBD" headline feature too prominently for too
long; an always-on animation with no confirmed reduced-motion path;
identical CTA copy across price tiers that actually represent different
buyer types; a custom drag interaction that's harder to maintain/test
than a library-based one; leaning entirely on technical credibility as
a trust strategy when the audience segment actually does expect social
proof.

**Categories where this reference is most useful:** developer SaaS,
open-source-first B2B SaaS, multi-capability consolidation platforms,
GitHub-native tooling.

**Categories where this reference should NOT influence the design:**
consumer apps, regulated/enterprise-procurement-buyer software,
fintech/healthcare (register mismatch on directness/informality),
single-capability point solutions (the competitor-mapped structure
doesn't apply).

## 40. Scores

```text
Originality: 6/10 — positioning/pricing-naming is genuinely original
  for the category; visual execution (per available evidence) reads as
  conventional.
Storytelling: 7/10 — the competitor-mapped structure is a genuinely
  smart narrative device; the MetaBrain/pricing mismatch is a real
  storytelling seam.
Hierarchy: `Unknown` — not assessable without rendering.
Typography: `Unknown` — not assessable without rendering.
Motion: 6/10 — what's confirmed (claim-tied drag interaction,
  staggered text reveal) is thoughtful; overall motion language
  couldn't be fully assessed, and reduced-motion support is unconfirmed.
Responsive Craft: `Unknown` (partial evidence only — one confirmed
  mobile-specific behavior, not enough to score the whole system).
Accessibility: `Unknown` — insufficient evidence to score.
Performance: `Unknown` — no measurement taken; engineering signals
  (code-splitting, `next/image`, `will-change-transform`) are positive
  but not a substitute for a real measurement.
Conversion: 7/10 — low-friction, well-mapped-to-objections CTA
  strategy; weakened by the lack of any social proof and by uniform
  CTA copy across very different price points.
Overall: 6.5/10 on the evidence actually available — strong positioning
  and structural/narrative craft, unconfirmed (and, on the copy-vs-
  visual-execution gap, possibly weaker) visual craft, and a genuine,
  specific gap in social proof.
```
Every unscored category above is left unscored deliberately rather than
guessed — per this skill's rule against fabricating confidence.

---

## 41. Design Intelligence Record

```text
## Design Intelligence Record

Source: Huly, https://huly.io/ (+ /pricing), studied 2026-08-08

Category: Primary — B2B SaaS / productivity / project management.
  Secondary — collaboration, developer tooling, knowledge management,
  open-source software.

Product DNA summary: A consolidation-SaaS whose real signature is
  directness — naming the 4 specific competitors it replaces and
  naming its price tiers with gaming-loot-rarity language — applied
  precisely in the two places most B2B SaaS hedge (positioning,
  pricing), on top of an otherwise visually conventional dark-Tailwind
  execution.

Category conventions followed: dark-theme-primary marketing site;
  capability-by-capability structure; usage-metered open-source-SaaS
  pricing model; persistent top nav with pricing/community/sign-up.

Category deviations: naming named competitors directly; gaming-loot
  pricing-tier names; breadth-first (not wedge-first) narrative
  structure.

Differentiation opportunities: apply "map each capability to a
  specific, falsifiable, named substitution" as a mechanism to any
  credible consolidation claim — never the specific tier names or
  competitor list themselves.

Reuse Matrix: see §33 above (6 rows).

Retrieval tags: b2b-saas, productivity, project-management,
  collaboration, open-source, developer-tooling, consolidation-saas,
  dark-ui, usage-based-pricing, github-native, self-serve-conversion,
  multi-capability-platform, category-substitution-positioning

Patterns promoted to patterns/: 
  patterns/hero/named-competitor-substitution-framing.md (HIGH)
  patterns/layout/competitor-mapped-capability-sections.md (HIGH)
  patterns/pricing/honest-roadmap-labeling.md (HIGH)
  patterns/motion/claim-tied-tactile-interaction.md (MEDIUM)
  patterns/conversion/live-product-cta.md (MEDIUM)

False friends: named-competitor substitution framing (requires
  audience recognition + credible claim); gaming-loot-rarity pricing
  names (requires an already-informal brand register).

Anti-patterns to avoid: prominent unshippable headline feature with no
  pricing substance behind it; identical CTA copy across
  incompatible-buyer price tiers.

What NOT to copy: exact tier names, exact competitor list, exact
  section copy/headlines, the specific drag-pin visual/shadow
  treatment, "Join the Movement" language verbatim.

Future Reference guidance: when a future request involves a
  multi-capability consolidation SaaS, a developer-facing B2B product,
  or an open-source-first product deciding its pricing/positioning
  register — consider these design decisions (per the Future Reference
  / Future Recommendation Protocol in `39-website-case-study` §7),
  adapted to that product's own credible substitution set and its own
  register check, never applied as "build it like Huly."
```
