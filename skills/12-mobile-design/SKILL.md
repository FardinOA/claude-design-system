---
name: mobile-design
description: Use this skill whenever designing for mobile viewports specifically — touch targets, thumb reach, mobile navigation patterns, and content prioritization under constrained screen space. Trigger on requests like "design the mobile version," "mobile nav," "make this touch-friendly" — even if not explicitly named. Complements responsive-design, which governs adapting a single design across breakpoints; this skill governs mobile-specific interaction and content decisions.
---

# Skill 12 — Mobile Design

**Role modeled:** Mobile-focused Product Designer
**Consulted:** whenever a mobile-specific interaction or layout decision
is being made — and for every mobile app screen or flow (native, React
Native, Flutter, Compose) per `CLAUDE.md` §1's mobile row, where this
skill is the platform layer between `02-design-tokens` and
`09-component-design`
**Depends on:** `03-layout-system`, `06-spacing-system`, `design-dna.md`
(its Responsive Philosophy says what must stay constant on a phone)
**Feeds into:** `13-responsive-design`, `30-accessibility-specialist`,
`53-apple-fluid-motion` (anything a finger can interrupt),
`references/knowledge/stacks/<stack>.csv` at Implementation only

---

## 1. Purpose

Mobile isn't "the desktop design, shrunk." Touch input, one-handed use,
smaller viewports, and split attention change what content and
interactions should even be present, not just how they're sized. This
skill governs those mobile-specific decisions.

---

## 2. Philosophy

**Touch is imprecise; design for the finger, not the cursor.** A mouse
cursor is a precise point; a fingertip covers roughly 8–10mm. Targets sized
for a cursor's precision are a mis-tap machine on a touchscreen.

**Content must be prioritized, not just reflowed.** Squeezing a
desktop layout's full content into a narrow column produces an
overwhelming, over-long scroll. Mobile often needs fewer things shown at
once, with secondary content moved behind navigation or progressive
disclosure — a content decision, not just a layout one.

**Thumb reach shapes where controls belong.** On a typical one-handed
grip, the bottom third of the screen is easiest to reach; the top
corners are hardest. Primary actions belong low; destructive or rare
actions can afford to sit where reach is harder.

---

## 3. Mental Models

**44×44pt Minimum Touch Target.** The widely-adopted minimum (Apple HIG,
Material Design both converge near this) for any tappable element,
including the invisible padding around a visually smaller icon — not just
the icon's visible bounds.

**Thumb Zone Map.** Screen divided into easy (bottom-center, arcing up),
stretch (edges, upper-middle), and hard (top corners) zones for
one-handed use. Primary actions target the easy zone; navigation often
lives in the stretch zone (bottom tab bar); rarely-used or destructive
actions can live in the hard zone specifically to reduce accidental taps.

**Progressive Content Disclosure.** Mobile defaults to showing less,
with clear paths to more (expandable sections, "see all," tabs) rather
than compressing everything into a single long scroll at reduced size.

---

## 4. Principles

1. **44×44pt minimum for every tappable target**, including padding
   around visually smaller elements.
2. **Primary actions live in the thumb's easy reach zone.**
3. **Prioritize content, don't just shrink it** — decide what's cut or
   deferred on mobile, not only how it's resized.
4. **One primary action per screen**, reachable without hunting.
5. **Design mobile navigation as its own pattern** (tab bar, bottom
   sheet, hamburger) chosen deliberately, not a shrunk desktop nav.

---

## 5. Rules

- Never ship a tappable target under 44×44pt, even if the visible icon is
  smaller — pad the hit area.
- Never place a frequently-used primary action in a hard-to-reach corner
  (top corners) without strong justification.
- Never rely on hover states for mobile — every hover-dependent
  interaction needs a tap-accessible equivalent.
- Never reflow a desktop layout onto mobile without a content-priority
  pass — "does everything still deserve a place, or should some of this
  be deferred" is a required question, not optional.
- Never stack more than one sticky/fixed element (e.g., a sticky header
  AND a sticky CTA bar) without checking their combined footprint doesn't
  eat excessive screen height on small devices.

**For app screens** (native, React Native, Flutter, Compose) — the
platform layer the web rules above do not cover:

- Never place content or a control under the status bar, a notch, or
  the home indicator. Safe-area insets are tokens the layout consumes,
  not magic numbers per screen.
- Never design a screen with a text input in its keyboard-closed state
  only. The keyboard-open state is the state the user types in; the
  primary action stays reachable in it.
- Never let the type scale truncate a label at the platform's largest
  accessibility text size. Layouts reflow under dynamic type; they do
  not clip.
- Never invent navigation where a platform pattern exists (tab bar,
  stack, bottom sheet, per Apple HIG / Material). A custom pattern is a
  decision recorded in `design-dna.md` with a product reason, not a
  default.
- Never read reduced-motion from anywhere but the OS setting, and never
  ship a screen whose loading, empty, offline, permission-denied and
  first-run states were not each designed (`16-empty-states`).
- Never ship dark mode as anything but a token remap with contrast
  re-measured (`14-dark-mode`).
- Never sign off from one phone size. Verify at one small and one large
  phone — `validators/render-capture.sh --mobile-app` for web-rendered
  surfaces, a simulator or device for native — with the keyboard open on
  every input screen. Safe areas and dynamic type are checked by hand;
  the script says so in its manifest.

---

## 6. Decision Trees

### 6.1 "Where should this action go on mobile?"
```
How frequently is it used, and how costly is an accidental tap?
├─ Frequent, low-risk (primary CTA, next) → Bottom/thumb-easy zone.
├─ Frequent, needs precision (text selection, fine controls) →
│  Middle zone, sized generously.
└─ Rare or destructive (delete account, sign out) → Can sit in a
   harder-to-reach zone deliberately, or require a confirmation step.
```

### 6.2 "Does this content need to be on the mobile screen at all?"
```
Is it essential to the current task, or supporting/secondary detail?
├─ Essential → Keep visible, sized appropriately.
└─ Secondary → Defer behind progressive disclosure (expand, tab,
   separate screen) rather than cramming it in at reduced size.
```

---

## 7. Best Practices

- Design mobile flows starting from the smallest realistic viewport
  (~360px width), not by shrinking a desktop-first design after the fact.
- Test primary actions with an actual one-handed thumb reach, not just
  visually — what looks reachable on a design canvas isn't always
  reachable in hand.
- Use native-feeling patterns (bottom tab bar, bottom sheets, swipe
  gestures) where the platform convention exists, rather than inventing
  novel mobile interactions that require learning.
- Re-run `08-visual-hierarchy`'s squint test specifically at mobile width
  — hierarchy that works at desktop width often collapses when reflowed.

---

## 8. Anti-patterns

- **Shrunk desktop.** The exact desktop layout scaled down, with tiny
  touch targets and dense text that was sized for cursor precision and
  reading distance, not a phone held at arm's length.
- **Hover-dependent mobile interactions.** A dropdown or tooltip that
  only reveals on hover, completely inaccessible via touch.
- **Everything included, nothing prioritized.** A mobile page with the
  exact same content as desktop, just longer and narrower, with no
  content-priority decisions made.
- **Precision-demanding tiny targets.** Icon buttons sized at their
  visual 16px with no padding, requiring pixel-precise taps.
- **Top-corner primary actions.** A key action placed in the hardest
  one-handed reach zone with no justification.

---

## 9. Checklists

- [ ] Every tappable target ≥44×44pt including padding
- [ ] Primary action reachable in the thumb's easy zone
- [ ] No interaction depends solely on hover
- [ ] Content prioritized/deferred deliberately, not just reflowed
- [ ] Hierarchy re-verified with the squint test at mobile width
- [ ] App screens: safe areas respected at every edge; keyboard-open
      state designed for every input screen; largest dynamic type size
      checked; verified at one small and one large phone

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Touch target sizing | Targets under 44×44pt | All targets meet or exceed minimum |
| Reachability | Primary actions in hard-reach zones | Primary actions in thumb-easy zones |
| Content prioritization | Desktop content reflowed unchanged | Deliberate cut/defer decisions made |
| Interaction accessibility | Hover-dependent interactions present | All interactions tap-accessible |

---

## 11. References

- Apple Human Interface Guidelines — touch target minimums and thumb
  zone conventions.
- Material Design — Android touch target and navigation pattern
  standards.

---

**Next in build order:** `13-responsive-design`.
