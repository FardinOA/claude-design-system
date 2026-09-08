# Self-Identification Path Split

**Category:** hero
**Source:** Nawaz Shaikh (thenawazshaikh.webflow.io), inspiration study
dated 2026-09-08
**Page/section studied:** homepage hero.
**Evidence type:** DOM-source evidence + copy-content evidence — the
`<h1>` is the incomplete phrase "Web designer &", and the anchor-text
extraction returns two links reading "you need a designer" and "you need
a developer", alongside the section's other copy ("Hey 👋, my name is
Nawaz Shaikh and I am a freelance…", "Figma Designer and Webflow Expert").

## At a glance
**Classification (A–E):** E — Cross-category transferable principle.
**Why this works, in one sentence:** Phrasing a path split as the
visitor's own sentence about themselves routes by need without asking
them to decode a service taxonomy.
**Reuse this when:** there are exactly two paths and a visitor can tell
which they are in one read.

## Purpose
Replacing a service-taxonomy choice ("Design" / "Development") with a
self-diagnosis the visitor can perform instantly.

## Why it works
A nav or hero that offers "Design" and "Development" asks the visitor to
map their situation onto the seller's internal categories. Many visitors
cannot: they know they need a website that works, not which of two
disciplines that implies. The choice then either stalls them or sends them
down the wrong path.

"You need a designer" / "You need a developer" moves the categorisation to
the seller's side of the sentence and leaves the visitor only a
recognition task. The visitor is not choosing a service; they are
agreeing with a statement about their situation, which is a lower-effort
and higher-confidence act. Because it is phrased in the second person, it
also implies the seller has met this visitor before — which for a freelance
practice is a positioning claim as much as a routing device.

The two paths must be genuinely exclusive for this to work, and the
labels must be the visitor's words rather than the seller's.

## When to use
Exactly two audiences or two needs, distinguishable by the visitor in one
read: designer versus developer, individual versus team, migrating versus
starting fresh, buying for myself versus for my company.

## When NOT to use
Three or more paths — self-identification stops scaling, because the
visitor now has to compare three statements about themselves rather than
recognise one. And critically: audiences who *do not yet know* which they
need. The split then manufactures the anxiety it was meant to remove, and
the correct answer is one path plus a diagnostic question later.

## Failure modes
The dominant failure in this source is structural rather than conceptual:
the `<h1>` is left as the incomplete fragment "Web designer &", so the
document's top-level heading no longer states what the page is about —
which degrades the accessibility tree, search snippets and social
previews. The split can be built without breaking the h1, and should be.

Second failure mode: paths that lead to near-identical pages. If both
choices land on the same pitch with a swapped noun, the visitor has been
asked to make a decision that did not matter, which costs trust.
Third: no escape hatch. A visitor who is not sure which they are needs a
third, quieter route ("not sure? start here"), or the split is a
dead end for them.

## Transferability
★★★★☆ Reusable with adaptation. **Works especially well for:** freelance
and small-practice sites, two-audience products, migration-versus-new
offers. **Requires:** exactly two genuinely exclusive paths, labels in the
visitor's own words, materially different destinations, a route for the
undecided, and a complete `<h1>` independent of the split.
**Does not work well for:** three-plus paths, audiences who cannot
self-diagnose. **Why:** the mechanism converts a categorisation task into
a recognition task, which only works when recognition is actually
possible.

## Confidence
SOURCE-SUPPORTED for the copy and the markup — the two link texts and the
fragmentary `<h1>` were read directly from the document. That the two
links function as the hero's primary path split is a **strong inference**
from their placement and phrasing; the page was never rendered, so whether
they are presented as a prominent pair or as a rotating text effect within
the headline could not be determined this session, and the destinations
were not fetched.

## Retrieval metadata
Product category: freelance practices, agencies, two-audience products,
migration services. Audience: visitors with a symptom rather than a
specification. Register: direct, conversational, second-person. Primary UX
problem: routing two audiences without requiring them to understand a
service taxonomy. Surface: hero. Interaction type: choose one of two.
Complexity: Low. Keywords: hero, path-split, audience-routing,
self-identification, second-person-copy, two-audience.

## Implementation notes
Write both options as complete second-person statements the visitor could
have said, and make them mutually exclusive by construction:

```html
<h1>Websites that perform, designed and built.</h1>
<nav aria-label="Choose your path">
  <a href="/design">You need a designer</a>
  <a href="/development">You need a developer</a>
</nav>
<p><a href="/start">Not sure which? Start here</a></p>
```

Keep the `<h1>` complete and self-sufficient — it must state what the
page is about for a visitor who takes neither path, and for search and
social previews. Make the destinations materially different: different
proof, different process, different pricing frame. Add a quiet third route
for the undecided; it costs one line and captures the visitors the split
would otherwise lose.

## Accessibility considerations
Group the two options in a landmark with an accessible name
(`<nav aria-label="Choose your path">`) so a screen-reader user
understands they are a choice rather than two unrelated links. Both links
need destinations distinguishable from their text alone — "you need a
designer" is adequate; "click here" is not. Do not implement the split as
a rotating or animating text effect inside the headline: text that
changes on a timer is a WCAG 2.2.2 (Pause, Stop, Hide) problem and makes
the choice unavailable to anyone who needs more time to read. And keep the
`<h1>` a complete sentence — a fragmentary top-level heading is a direct
accessibility regression for heading-navigation users, which is the defect
observed in this source.
