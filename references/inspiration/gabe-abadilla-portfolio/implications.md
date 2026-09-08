# Design Implications: Gabe Abadilla

| Dimension | Observation | Transferable principle (Level 3) | When this would NOT transfer |
|---|---|---|---|
| hierarchy | Every project: first-person contribution sentence → collaboration credit → per-project discipline list | Attribution is a design decision. Stating what *you* led, then who you did it with, then which disciplines you exercised, makes a portfolio verifiable — a reader can tell your contribution from your employer's | Solo work, where the credit line is noise; and cultures/teams where naming collaborators requires permission you don't have |
| hierarchy | The contribution verb changes by project — "I led the design of…" vs. "I provided website design concepts for…" | Vary the verb to match the actual depth of involvement; a portfolio where every entry says "led" is one where "led" carries no information | Contexts where the buyer reads any hedge as weakness — though the cost of that reading is usually smaller than the cost of being caught overclaiming |
| hierarchy | The discipline list differs per project (six items on one, four on another, "Moodboards" on a third) | Per-project capability lists communicate range better than one fixed skills section, because each list is evidence rather than assertion | Very short portfolios, where the varying lists read as inconsistency rather than as specificity |
| typography | `<h1>` is a two-sentence paragraph, `<h2>` a credibility sentence with a duration in it | A senior practitioner's headline can be a plain declarative paragraph — the seniority is in the specificity ("over two decades", "ambitious brands"), and a slogan would only dilute it | Products, where a paragraph headline delays the value proposition; and juniors, for whom the duration claim is unavailable |
| layout | Five closed device bands with paired min *and* max queries | Closed bands make each width a discrete, reviewable design: exactly one rule set applies at any viewport, so a regression at 1100px can only come from one place | Fluid/intrinsic layouts and component-driven systems, where closed bands discard the continuous behaviour and multiply the rule count |
| color | 22 values, essentially monochrome, with exactly one saturated colour (`#0CAB8C`) used once | A portfolio whose content is other brands' colour work should hold its own chrome to near-monochrome; the single accent then reads as a signature rather than as competition | Products needing state colour (success/warning/danger) or a data-vis scale |
| geometry | Two radii only, both pill-scale (`50px`, `100px`) | Skipping the small-radius range entirely is a legible decision: everything is either a hard rectangle or a pill, with no intermediate "slightly rounded" default | Interfaces with dense nested components, where the pill/rectangle binary leaves no room for the middle |
| imagery | Desktop and mobile frame pairs per case study, systematically named `gabadilla_work_<client>_<frame>.png` | Showing both the desktop and mobile frame of the same screen is what makes a responsive claim visible; an asset naming convention is what keeps a growing portfolio maintainable | Work that was desktop-only, where a fabricated mobile frame is a false claim |

## Strengths
- **Attribution discipline.** The contribution / collaboration /
  discipline template is applied identically across six projects, with
  the verb and the discipline list varying by what actually happened.
- **A headline that trusts specificity over slogan.**
- **Near-monochrome chrome** with one saturated colour used once, so the
  client work carries all the colour.
- **Five closed device bands** — an explicit, reviewable responsive
  model.
- **Paired desktop/mobile frames** and a systematic asset naming scheme.
- **No nav, no CTA button** — three contact links total.

## Limitations
- **A discontinued-technology notice still ships.** The HTML5-Boilerplate
  "activate Google Chrome Frame" message refers to a product retired in
  2014. It is invisible to almost everyone and harmless, but it is a
  maintenance tell: this is a hand-built site whose boilerplate has not
  been revisited.
- **No `prefers-reduced-motion` handling** anywhere, alongside GSAP and
  ScrollTrigger.
- **Typography is entirely unobservable** — the faces live behind
  Typekit and the site's own CSS declares no `font-family`.
- **Modernizr 2.6.2** (2012) ships on a site built for current browsers.
- **Five closed bands is a high-maintenance responsive model**; a new
  component needs a decision in each band.
- Nothing observed rendered; GSAP-driven motion is entirely `Unknown`.

## Best used for
- Portfolio and case-study writing: how to state contribution, credit
  collaborators, and list disciplines per project.
- Senior-practitioner positioning where specificity replaces slogan.
- A worked example of the closed-device-band responsive model, and its
  costs.
- Restraint: how little chrome a portfolio needs.

## Unsuitable for
- A typography reference.
- A motion or accessibility reference.
- A modern build/boilerplate reference.
