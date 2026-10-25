# 39-website-case-study — Depends-on lens list, §3 Borrowed Lens / Narrative Arc, §5 lens rules, §6.3, §7 Phase 3 through the Design System sheet

## Header (excerpt) — the lenses this skill applies

**Depends on:** applies the analytical lenses already defined by
`03-layout-system`, `04-typography`, `05-color-system`,
`08-visual-hierarchy`, `12-mobile-design`, `13-responsive-design`,
`18-copywriting`, `19-motion-principles`, `22-scroll-storytelling`,
`23-microinteractions`, `29-performance-engineer`,
`30-accessibility-specialist`, `33-awwwards-judge`,
`43-information-architect` (site mapping), `44-product-psychology`
(trust/conversion analysis) — outward, at a site you didn't build,
rather than re-deriving each analysis from scratch

## 3. Mental Models (excerpt)

**Borrowed Lens, Not Reinvented Lens.** Typography gets analyzed through
`04-typography`'s actual framework (hierarchy from weight/contrast, not
size alone; the two-weight discipline). Color through `05-color-system`
(is there evidence of a systematic ramp, or eyeballed one-offs). Motion
through `19-motion-principles` (does every animation answer a "why").
Responsive behavior through `13-responsive-design`'s actual test — does
the layout genuinely *reflow* at breakpoints (different column counts,
different information priority, different navigation pattern) or does
it just resize the same structure smaller, and mobile-specific
interaction through `12-mobile-design` (touch target sizing, thumb
reach, what got deprioritized on the small screen and why). Accessibility
through `30-accessibility-specialist`'s actual checklist. Scroll-driven
narrative through `22-scroll-storytelling`'s vocabulary (trigger-once
vs. scroll-scrubbed, narrative budget). Spectacle through
`33-awwwards-judge`'s Genre Comparison Test. Applying someone else's
site to this plugin's own rubrics is what turns research into something
the rest of the system can use.

**The Narrative Arc.** Marketing pages tend to follow a
hook → problem → agitation → solution → proof → objection-handling →
CTA shape — the same underlying logic as `11-landing-page-design`'s
Objection Mapping, run in reverse to infer what someone else decided to
address, in what order, and what they chose to leave out. For scroll-
driven surfaces specifically, classify what scrolling actually *does*:
mere navigation, progressive content reveal, spatial storytelling,
transformation, cinematic narrative, product demonstration, or some
combination — and state which, with evidence, rather than assuming
"there's scrolling" means "there's a story" (`22-scroll-storytelling`'s
own distinction between a real sequential arc and effects applied to
content with no story to tell).

## 5. Rules (excerpt — the rest are in `SKILL.md` §5)

- Never assert an engineering stack, library, or accessibility
  compliance with false certainty — state the Five-Level Evidence Scale
  explicitly (§3), and never claim WCAG compliance from a screenshot
  alone.
- Never re-derive an analysis this plugin's other skills already own —
  cite and apply them (§3, Borrowed Lens) instead of reinventing
  typography/color/motion/accessibility/performance rules from scratch.

## 6. Decision Trees (excerpt)

### 6.3 "Is this a visual observation or a psychology observation?"
```
Is this describing a visual property (spacing, color, size), or the
effect that property has on trust/urgency/behavior?
├─ Visual property only → That belongs in Visual Design/Typography/
│  Color, not Psychology — don't relabel a spacing observation as
│  "builds trust" without stating the causal link.
└─ Behavioral/emotional effect, with the visual mechanism that causes it
   named → That's a genuine Product Psychology observation.
```

## 7. Best Practices (excerpt)

**Phase 3 — Apply each existing skill's lens to what was observed,**
by name: navigation structure via `layout-system`'s Navigation Is Not
Fixed framework; typography via `04-typography`; color via
`05-color-system`; grid/rhythm/spacing via `03-layout-system`;
responsive behavior via `13-responsive-design` (reflow vs. resize) and
mobile-specific interaction via `12-mobile-design`; motion via
`19-motion-principles` and `23-microinteractions`, classifying each
significant motion by trigger/what-changes/direction/purpose and
whether it communicates something or is decorative; scroll-driven
narrative via `22-scroll-storytelling`'s vocabulary; **emotional
register** across nine axes — serious↔playful, quiet↔loud,
understated↔expressive, warm↔clinical, editorial↔functional,
traditional↔experimental, minimal↔expressive, trustworthy↔energetic,
crafted↔technical — each with a stated *why*, never "premium" used as
its own explanation; **psychology** — which of curiosity, anticipation,
discovery, trust, scarcity, social proof, authority, familiarity,
delight, perceived craftsmanship, reduced uncertainty, or momentum is
actually being engineered, by what specific mechanism, and whether the
technique tips into manipulative territory; **conversion strategy** —
primary/secondary CTA, hierarchy, friction, objection-handling, and for
every element the removal test ("if this were deleted, would the
conversion argument get weaker?"); accessibility via `30-accessibility-
specialist`'s checklist, every claim marked per the Five-Level Evidence
Scale, never asserted as compliant from a static reference; performance
via `29-performance-engineer`, every claim classified Measured /
Observed / Inferred / Unknown (§3's cross-walk to the Evidence Scale);
originality/spectacle via `33-awwwards-judge`'s Genre Comparison Test.

**Walk the page as a sequence and document Section-by-Section Design
Anatomy** — this is more structured than, and complements, the
Information Architecture map: the IA map gives the order and purpose at
a glance, this gives the per-section deep-dive.

```text
1. Navigation
2. Hero
3. Section 2
4. Section 3
...
N. Footer

For each section:

Purpose:
User question answered:
Content:
Visual strategy:
Layout strategy:
Typography strategy:
Color strategy:
Interaction: (Evidence type + Confidence per the Evidence Model — never
  asserted beyond Phase 0's capability)
Motion: (same — see Motion Intelligence below)
Transition from previous section:
Transition into next section:
Primary focal point:
Why this section exists:
Evidence:
Confidence:
```

Don't assume every section is a conversion section — classify each as
one (or more) of: orientation, education, proof, differentiation,
objection handling, demonstration, emotional reinforcement, conversion,
navigation, trust, or retention. A site with six sections and only one
real conversion beat still taught something; forcing "conversion" onto
all six manufactures a lesson that isn't there.

**Analyze Transition Intelligence at every section boundary** —
especially important for premium sites, where the transition often
carries as much of the argument as the sections themselves:

```text
Section A → Section B

visual continuity:
background transition:
spacing transition:
typography transition:
image transition:
narrative transition:
motion transition:
density transition:
emotional transition:
```

If live transition behavior (how it actually plays while scrolling)
can't be verified per Phase 0, say so explicitly — "transition behavior
could not be verified this session" — but still analyze the *static*
structural relationship (do the backgrounds/colors/type change abruptly
or gradually at the boundary, does density step up or down, does the
image treatment shift). A strong, well-evidenced transition is worth
promoting to `patterns/` in its own right (§6.6).

**Separate Motion Intelligence into what was actually confirmed, not
just what's plausible.** This applies stricter discipline than Phase
3's brief motion pass above — every significant motion gets its own
record, sorted into exactly one of four states:

```text
IMPLEMENTED MOTION — an animation/transition exists in source (CSS,
  JS, a library reference) but live playback wasn't seen this session.
OBSERVED MOTION — actually seen playing (a captured mid-animation
  screenshot, or live interaction Phase 0 confirmed is available).
INFERRED MOTION — not directly sourced or seen, but a reasonable
  conclusion from a strong, repeated signal (e.g. a design system known
  to use consistent motion timing across every other verified instance).
UNKNOWN MOTION — no signal. Never asserted.
```

For every motion in the OBSERVED or IMPLEMENTED state:

```text
Purpose:
Trigger:
Element:
Movement:
Timing: (only if actually measured/observed — otherwise `Unknown`)
Easing: (same caveat)
Relationship to scroll:
User communication:
Performance implication:
Accessibility / reduced-motion behavior:
Evidence:
Confidence:
```

The question that matters is **why the animation exists** — what it
communicates, and whether it would be missed if removed — not whether
it "looks cool." Never write "the animation feels smooth" from source
alone; write "an animation implementation is present in source; live
timing and easing could not be verified this session" instead (§9's
example pair shows the exact phrasing).

**Separate Responsive Intelligence the same way** — only claim
responsive behavior where evidence actually exists, and check for real
*reflow* (`13-responsive-design`'s Reflow Point — different column
counts, different navigation pattern, reprioritized content), not
just proportional resizing:

```text
Desktop:
Tablet:
Mobile:

For each (where evidence exists):
- layout changes
- typography changes
- navigation changes
- content priority changes
- image treatment
- spacing changes
- interaction changes
```

If mobile/tablet states can't be observed per Phase 0, write "mobile
behavior not verified this session" — never invent plausible-sounding
responsive behavior to fill the gap.

**Extract a Design System sheet, gated by evidence** — this is the
token-level companion to the Visual Design analysis above, not a
duplicate of it; include only values actually supported by evidence,
never filled in by convention or guess:

```text
## Typography
font family / hierarchy / scale / weight / line-height / measure /
casing / deliberate line breaks

## Color
primary / secondary / background / surface / accent / semantic colors /
contrast strategy

## Shape
radius / borders / shadows / containers / cards

## Spacing
rhythm / section spacing / density

## Components
buttons / inputs / cards / nav / tabs / badges / tooltips / modals

## Motion
reveal / hover / transition / scroll / cursor / parallax — cross-
reference Motion Intelligence above; never restate an unverified motion
claim here just because this section asks for one
```
