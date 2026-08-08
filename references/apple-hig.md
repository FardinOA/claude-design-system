# Reference — Apple Human Interface Guidelines (HIG)

Condensed notes on Apple's Human Interface Guidelines. Cited by
`01-design-philosophy`, `02-design-tokens`, `40-apple-judge`,
`45-art-director`, and `53-apple-fluid-motion` as backing material for
clarity/deference/depth as design values, platform interaction
conventions, and the reduction discipline `apple-judge` applies.

---

## The Three Foundational Themes

**Clarity.** Text is legible at every size. Icons are precise and
lucid. Adornments are subtle and appropriate. A sharpened focus on
functionality motivates the design. Negative space, color, fonts,
graphics, and interface elements subtly highlight important content and
convey interactivity.

**Deference.** Fluid motion and a crisp, beautiful interface help
people understand and interact with content while never competing with
it. Content fills the entire screen; translucency and blurring hint at
more content nearby. A minimal use of bezels, gradients, and shadows
keeps the interface light and airy, ensuring content is paramount.

**Depth.** Visual layers and realistic motion convey hierarchy, impart
vitality, and facilitate understanding. Touch and discoverability
elevate delight and facilitate understanding. Transitions provide a
sense of depth as navigation occurs.

These three aren't independent style choices — they compose. Depth
without deference produces a UI that competes with its own content;
clarity without depth produces a flat hierarchy where nothing signals
what's interactive or important.

---

## Core Principles Across the Guidelines

**Consistency.** A consistent app upholds platform conventions by using
system-provided interface elements, well-known icons, standard text
styles, and uniform terminology. It implements features in ways people
expect. Consistency isn't about visual sameness for its own sake — it's
about not forcing people to learn a new set of rules that don't
transfer.

**Direct manipulation.** When people directly manipulate onscreen
content instead of using separate controls to manipulate it, they're
more engaged and can more readily understand the results of their
actions. Direct manipulation also helps people understand results
immediately (dragging an icon, pinching to zoom, swiping to reveal
actions).

**Feedback.** Feedback acknowledges actions and shows results, keeping
people informed every step of the way. Every action should have a
visible, immediate reaction — a state change, a haptic, a subtle
animation — so a person is never left wondering whether their input
registered.

**Metaphors.** When digital objects and actions are metaphors for
familiar experiences — whether rooted in the real world or digital
world — people quickly grasp how to use an app. But metaphors should be
used carefully: a strained or overly literal metaphor (skeuomorphism
taken too far) constrains a design more than it clarifies it.

**User control.** Throughout an app, people should feel that they're in
control, not the software. An app can suggest a course of action or
warn about a dangerous consequence, but it's usually a mistake for the
app to take over the decision-making. The best apps find the right
balance between enabling people and avoiding unwanted outcomes — they
keep controls and options visible and understandable, and they confirm
before executing destructive actions.

---

## Layout & Structure

- **Content should adapt fluidly**, not just resize — the same
  discipline `13-responsive-design` calls "reflow, don't just resize."
  A layout that "just scales" across a phone, tablet, and desktop-class
  display has not adapted, it has merely stretched.
- **Safe areas and margins matter more than they look like they
  should** — content that bleeds into a device's rounded corners, notch,
  or home indicator area reads as broken, not edge-to-edge and bold.
- **Touch targets: 44×44pt minimum.** This isn't a suggestion — targets
  smaller than this measurably increase mis-taps, especially for users
  with limited dexterity. Ties directly to `12-mobile-design`'s touch
  target rules.
- **Grouping and hierarchy communicate through spacing and typography
  first**, decoration (borders, background fills) second — the HIG
  consistently prefers whitespace and type-weight grouping over boxes
  and dividers, the same instinct `06-spacing-system` and
  `04-typography` encode.

## Typography

- **San Francisco (SF Pro / SF Compact)** is designed with legibility
  as the explicit priority across sizes — optical sizing changes letter
  spacing and stroke weight automatically as size changes, rather than
  a single design scaled uniformly.
- **Dynamic Type** — text should scale with a user's accessibility text
  size preference, not just look good at one fixed size. A design that
  breaks at larger accessibility text sizes has failed a real
  accessibility requirement, not an edge case.
- **Text should never be the only way information is conveyed** at a
  size too small to read comfortably — the HIG treats legibility as
  inseparable from accessibility, not a separate concern.

## Color

- **Color should never be the sole means of conveying information** —
  the same non-color-indicator rule `30-accessibility-specialist` and
  `05-color-system` already enforce.
- **System colors adapt automatically to light/dark mode and
  accessibility contrast settings** — hardcoding a color instead of
  using a semantic role breaks this adaptability, the same failure
  `02-design-tokens` calls a "token-system leak."
- **Tint color should be used purposefully** — a single, consistent
  accent color for interactive elements helps people learn at a glance
  what's tappable, the same "concentrate brand color" discipline
  `05-color-system` applies.

## Motion

- **Motion should be meaningful, not decorative** — it should help
  people understand what's happening (where a new screen came from,
  what a gesture will do if completed) — the same "every animation
  answers a why" rule as `19-motion-principles`.
- **Respect Reduce Motion.** When a user has enabled Reduce Motion,
  provide an alternative, calmer transition rather than simply
  disabling animation entirely and leaving an abrupt cut.
- **Physically plausible motion** (natural acceleration/deceleration,
  momentum, consistent with how objects behave) reads as more polished
  than linear or mechanical timing.
- **SwiftUI's default spring** (`response: 0.3, dampingFraction: 0.825`)
  converts to a damping ratio of ζ≈0.825 — close to critically damped,
  almost no visible overshoot. This is the real calibration point behind
  `19-motion-principles`' *controlled* damping ceiling — but it's a
  reference for Apple's own register (quiet, restrained, "it just
  works"), not a universal spec every product should match. A louder,
  more playful product has no obligation to converge on Apple's specific
  number; matching it regardless of register is the same genericism
  `apple-judge` and `awwwards-judge` both watch for elsewhere.

## Accessibility

- Accessibility is treated as a **core design requirement**, not a
  bolt-on pass at the end — VoiceOver support, Dynamic Type, sufficient
  contrast, and reduced-motion alternatives are expected from the start
  of a design, matching `30-accessibility-specialist`'s own
  non-negotiable framing.
- **Every interactive element needs a clear, accurate accessibility
  label** — especially icon-only controls, where the visual icon alone
  conveys nothing to a screen-reader user.

## Reduction & Simplicity (the material `40-apple-judge` draws on most)

- **The interface should feel inevitable** — every element earns its
  place; nothing exists "just in case" or because a screen felt
  incomplete without it.
- **Fewer, more capable controls beat many narrow ones** — consolidating
  related actions rather than exposing every possible option
  simultaneously is a recurring HIG instinct, the same logic behind
  `apple-judge`'s merge test (6.2).
- **Progressive disclosure**: show what's needed now, make advanced
  options reachable but not omnipresent — the interface should not
  force every user to see the complexity only some of them need.
- **A good default beats a configuration option.** Every added setting
  is a decision the *user* now has to make; the HIG consistently favors
  a well-chosen default over exposing a preference, unless the need for
  the option is genuinely proven.

---

## Principles of Great Design (newer, broader framework)

A more recent, broader eight-principle framework Apple has articulated
alongside the classic Clarity/Deference/Depth themes above — general
product/design philosophy, not motion-specific (`53-apple-fluid-motion`
covers the gesture/spring implementation layer; this section is the
philosophy above it).

1. **Purpose.** Make with intention; decide what *not* to build. Every
   feature asks for the user's time, attention, and trust — spend that
   budget only where it pays off.
2. **Agency.** Keep people in control: offer choices, don't force a
   single path. Back it with forgiveness — easy undo for slips, a
   confirmation dialog only for genuinely destructive, irreversible
   actions (used sparingly; overusing it trains people to click
   through).
3. **Responsibility.** Act in the user's interest. Privacy: ask at the
   right moment, only for what's needed, transparently. Safety:
   anticipate misuse and harm — especially with AI (an allergy-aware
   recipe app must not suggest a harmful ingredient). Add previews,
   confirmations, disclaimers; cut a feature whose risk outweighs its
   value.
4. **Familiarity.** Build on what people already know. Use metaphors
   that are neither too literal nor too abstract (a trash can means
   delete), and honor their physics. Be consistent — things that look
   the same must behave the same and live in the same place (close is
   always top-left on macOS) so people can predict what happens next.
   Only break a familiar pattern if you can prove it's better, then
   test it, don't assume.
5. **Flexibility.** Design for different contexts, devices, and the
   full range of abilities. Adapt to the platform (a phone wants quick
   touch; a desktop wants deep workflows with precise pointer control)
   and to the situation. Design inclusively (age, language, expertise,
   accessibility). When no single layout fits everyone, let people
   personalize — rearrange controls, hide what they don't use.
6. **Simplicity — not minimalism.** Strip the unnecessary so the core
   purpose shines; burying everything in one place looks minimal but
   isn't simple. Be concise (plain language, no jargon, fewer steps)
   and clear (use hierarchy — order, spacing, contrast — so the most
   important thing is the most obvious). Every element earns its place;
   sometimes *adding* context simplifies (a video scrubber that shows
   time remaining). Show the common path first, advanced options one
   level deeper.
7. **Craft.** Uncompromising attention to detail builds trust.
   Beautiful typography, colors that adapt to light/dark, clear
   iconography, and responsive animations that give immediate, natural
   feedback. Nothing is random — every spacing, timing, and alignment
   value is a deliberate choice you can defend. Jittery scroll,
   misaligned icons, and layouts that break on rotation read as
   carelessness. Craft needs iteration and longevity — keep evolving
   the design as features and hardware change.
8. **Delight.** The result of getting the other seven right, not
   confetti tacked on top. Decide the emotion you want people to feel
   (calm, confident, excited) and reinforce it in every decision.

**Tactical rules that serve these:**

- **Feedback comes in four kinds:** status, completion, warning, error.
  Confirm meaningful actions, expose ongoing status, warn before
  problems, validate inline (not on submit).
- **Wayfinding.** Every screen should answer: where am I? Where can I
  go? What's there? How do I get out? Never trap the user.
- **Grouping & mapping.** Proximity implies relationship; place a
  control near what it affects, and arrange controls to mirror what
  they change. If a label is needed to explain a control, the mapping
  is weak.
- **Direct, specific labels beat safe generic ones.** Name nav items
  for their contents ("Progress," "Library"), not vague umbrellas
  ("Home"). Specificity creates predictability.

---

## References

- Apple Developer — Human Interface Guidelines
  (developer.apple.com/design/human-interface-guidelines)
- Apple, *Principles of Great Design* (WWDC) — source for the eight-
  principle framework above.
- `40-apple-judge` — the review skill built most directly on this
  material's reduction/inevitability principles.
- `45-art-director`, `01-design-philosophy` — where clarity/deference/
  depth inform mood and register decisions.
- `53-apple-fluid-motion` — the gesture/spring-physics motion and
  materials implementation layer this document's Motion/Depth sections
  ground, at a level of technical depth this reference doesn't go to.
