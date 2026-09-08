# Claim-Named Section That Demonstrates Its Own Claim

**Category:** storytelling
**Source:** Christopher Cherupil (cherupil.com), inspiration study dated
2026-09-08
**Page/section studied:** homepage — the nine narrative sections and the
canvas ids inside them.
**Evidence type:** DOM-source evidence — the section-class ↔ canvas-id ↔
copy correspondence was read directly from the shipped HTML:
`class="pixel-perfect"` contains `<canvas id="pixel-grid">` under the
copy "I'm a pixel perfectionist"; `class="animation"` contains
`motion-path`; `class="interactive"` contains `interactive-game`;
`class="dimensions"` contains `dimensions-tesseracts` under "I've worked
in 2D, 3D…and 4D?"; `class="accessible"` contains no canvas at all.

## At a glance
**Classification (A–E):** A — Product-specific mechanism. It is available
only to products whose claims can be performed in the delivery medium,
which is precisely why it is worth naming.
**Why this works, in one sentence:** When the section that makes a claim
*is* an instance of the claim, the demonstration replaces the adjective —
and the adjective can then be deleted.
**Reuse this when:** the thing being claimed is a capability the browser
itself can exhibit.

## Purpose
Removing the gap between assertion and evidence on a capability-led
surface, so the visitor verifies the claim instead of being asked to
accept it.

## Why it works
"I'm a pixel perfectionist with animation skills to boot" is, on its own,
an unfalsifiable sentence of a kind every competitor also writes. The
source pairs each such sentence with an artefact that can only exist if
the sentence is true: the pixel-perfection claim sits over a
pixel-grid canvas, the animation claim over a motion-path canvas, the
interactivity claim over a playable canvas, the dimensionality claim over
a tesseract renderer. The reader's evaluation shifts from "do I believe
this person" to "is this good" — a question they can answer in a second
and which the work either survives or does not.

The most instructive beat is the one *without* a canvas. The
`accessible` section's claim is cashed out by the artefact itself being
inspectable: `aria-hidden="true"` on all eight decorative canvases, a
`tabindex="-1"` skip target on the work section, `<noscript>` stills for
the lazy sections. The claim is verified by anyone who checks, and the
page says nothing further about it. That generalises the pattern: the
demonstration does not have to be visual, it has to be *checkable*.

Naming the section after the claim rather than after its position
(`hero`, `section-2`) or its content type (`features`) is what keeps the
correspondence honest during implementation — a section called
`pixel-perfect` cannot quietly become a generic feature block.

## When to use
Capability-led surfaces where the capability is performable in the
delivery medium: creative-developer and studio portfolios, animation and
graphics tooling, design-system and component-library sites, performance
tooling, accessibility tooling. Strongest when the page's copy can then be
reduced to plain sentences, because the argument is being carried
elsewhere.

## When NOT to use
Claims that cannot be performed in the medium — security, uptime,
compliance, price, headcount, delivery time. A demonstration there is
theatre, and the correct answer is evidence: a number, an audit, a
citation. Also avoid it where the demonstration would be more impressive
than the actual product experience, which is a form of overclaiming.

## Failure modes
The demonstration outshining the product is the main one: a virtuoso
canvas beside an ordinary body of work invites the reader to conclude the
canvas *is* the work. The second is cost — nine bespoke demonstrations is
a large build, and a weak one actively refutes its own claim (a janky
animation under "animation skills" is worse than no animation). The third
is the demonstration becoming decoration over time: the section keeps its
claim-name while the artefact inside it degrades into atmosphere.

## Transferability
★★☆☆☆ Mostly product-specific. **Works especially well for:** creative
developers, graphics/animation tooling, component libraries, performance
and accessibility tooling — anything whose competence is exhibitable in a
browser. **Requires:** claims that are performable, and the engineering
capacity to perform each of them well enough that the demonstration
survives scrutiny. **Does not work well for:** services, platforms, or
any claim about something outside the page. **Why:** the mechanism is
identity between claim and artefact; where that identity is impossible,
the pattern degenerates into an illustrated feature list.

## Confidence
SOURCE-SUPPORTED. The section/canvas/copy correspondence and the
accessibility markup were read directly from the HTML. No canvas was
observed drawing, so whether each demonstration actually succeeds — the
part that determines whether the pattern worked — is `Unknown`.

## Retrieval metadata
Product category: portfolios, creative software, developer tools, design
tools, studios. Audience: technical and design-literate buyers who can
evaluate craft directly. Business model: services, open source, tooling.
Register: confident, demonstrative, low-copy. Primary UX problem:
converting unfalsifiable capability claims into verifiable ones. Surface:
narrative landing page. Interaction type: scroll, and per-beat
interaction where the demonstration is interactive. Complexity: High —
one bespoke artefact per claim. Density: low copy, high craft. Motion
intensity: high. Keywords: show-dont-tell, capability-demonstration,
claim-named-sections, canvas-per-beat, portfolio-narrative,
self-evidencing.

## Implementation notes
Name the section for the claim, not the position, and keep the
correspondence one-to-one:

```html
<section class="pixel-perfect" data-focus="25">
  <p>I'm a pixel perfectionist</p>
  <canvas id="pixel-grid" aria-hidden="true"></canvas>
</section>
```

Write the copy *after* deciding what each beat will demonstrate, so the
sentence can be as plain as the artefact allows — the source's copy is
deliberately unadorned because the canvas is doing the persuading.
Budget the demonstrations honestly: it is better to have four beats that
each land than nine of which three are weak. For claims that are
checkable rather than visible (accessibility, performance, bundle size),
build the check into the artefact and let the reader find it; do not add
a badge saying you did.

## Accessibility considerations
Every decorative demonstration canvas needs `aria-hidden="true"` — the
source applies it to all eight. The claim's *text* must stand alone
without the canvas, because a screen-reader user gets the sentence and
not the demonstration; that means the sentence cannot be a caption to
the artefact ("watch this") but must be a complete statement. If a
demonstration is interactive, it needs a keyboard path and a stated
alternative, or it is a claim the page makes only to sighted mouse users.
Pair with `patterns/backgrounds/authored-still-layer-per-canvas.md` so
each demonstration has a designed appearance when it cannot run.
