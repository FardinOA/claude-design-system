# Contribution / Credit / Discipline Case-Study Template

**Category:** layout
**Source:** Gabe Abadilla (gabadilla.com), inspiration study dated
2026-09-08
**Page/section studied:** homepage — the six project entries (Tonal,
Nike, Nourished, A.Capital Ventures, Tamara Mellon, Accel Robotics).
**Evidence type:** Copy-content evidence read directly, repeated
identically across six entries: a first-person contribution sentence ("As
a Staff Product Designer on the Membership + Journey team, I led design
initiatives such as Monthly Review in the mobile app…"), then a
collaboration credit ("In collaboration with the Tonal product design
team" / "In collaboration with Metajive" / "In collaboration with TM"),
then a discipline list (UX/UI Design · Art Direction · User Flows +
Diagrams · Interactive Prototypes · Motion Design · Data Visualization ·
User Interviews · Dev Collaboration + Review).

## At a glance
**Classification (A–E):** E — Cross-category transferable principle.
**Why this works, in one sentence:** Separating what *you* led from who
you did it with, and listing the disciplines each project actually
exercised, makes a portfolio verifiable instead of merely impressive.
**Reuse this when:** the work was done inside teams and the reader needs
to know what the author personally contributed.

## Purpose
Solving the central credibility problem of a senior portfolio: the reader
cannot tell the author's contribution from their employer's.

## Why it works
A portfolio entry that says "Nike Audio Guided Runs" and shows six
beautiful screens leaves the most important question unanswered — did
this person design that, direct it, contribute to it, or work adjacent to
it? A reader who has been in the industry assumes the weakest of those,
because they have seen the ambiguity used deliberately.

The template answers it in a fixed order. The **contribution sentence**
states the role and the specific initiatives ("I led design initiatives
such as Monthly Review in the mobile app, Achievement Sharing…"), which
is checkable against anyone who was there. The **collaboration credit**
names the other party, which is both a courtesy and a signal — a designer
who names their collaborators is not passing off team output as personal
work. The **discipline list** states what the project actually exercised,
and because it differs per project (six disciplines on one entry, four on
another, "Moodboards" appearing on a third), each list is evidence of
range rather than a repeated skills section.

The most valuable detail is the **variation in the contribution verb**:
"I led the design of…" on four entries versus "I provided website design
concepts for…" on two. A portfolio where every entry says "led" has made
"led" meaningless. Varying it costs the author a little status on two
projects and buys credibility on all six.

## When to use
Senior individual portfolios where the work was done inside teams or
through agencies — design directors, staff/principal designers,
contractors, freelancers with agency-mediated clients.

## When NOT to use
Solo work, where the credit line is noise and the discipline list is a
skills section by another name. Also unusable where naming collaborators
requires permission the author does not have, or where an NDA prevents
naming the specific initiatives — the template's whole value is the
specificity it would then lack.

## Failure modes
Uniform verbs are the main failure — the template's structure survives
while its meaning drains away if "led" appears on every entry. The second
is discipline-list inflation: adding disciplines that were touched rather
than exercised turns the list back into a capability claim. The third is
that the credit line can become a hedge, with "in collaboration with"
doing the work of admitting a small contribution without stating it —
which a reader detects quickly.

## Transferability
★★★★★ Highly reusable. **Works especially well for:** senior individual
portfolios, contractor and freelance portfolios, anyone whose best work
was team work. **Requires:** honest verb selection, permission to name
collaborators, and discipline lists derived per project.
**Does not work well for:** solo practices, NDA-heavy portfolios.
**Why:** the mechanism is attribution, and attribution requires there to
have been other parties to attribute to.

## Confidence
SOURCE-SUPPORTED. All six entries' contribution sentences, credit lines
and discipline lists were read directly from the document, as was the
verb variation. The page was never rendered, so how the three parts are
visually differentiated is `Unknown`.

## Retrieval metadata
Product category: portfolios, personal sites, freelance and contractor
practices. Audience: hiring managers, agency principals, clients
evaluating a senior individual. Register: plain, senior, specific.
Primary UX problem: distinguishing an individual's contribution from
their team's or employer's. Surface: project entries on a portfolio index
or case-study page. Interaction type: read. Complexity: Low — an
editorial discipline, not a build. Keywords: portfolio-attribution,
case-study-template, contribution, credits, discipline-tags,
senior-portfolio, honesty.

## Implementation notes
Fix the order and keep it identical across every entry, so a reader
learns the format once:

```
<contribution>  As a <role> on the <team>, I <verb> <specific initiatives>.
<credit>        In collaboration with <the other party>.
<disciplines>   <only what this project actually exercised>
```

Choose the verb from an honest ladder and use the weaker ones where they
apply: *led* → *designed* → *contributed to* → *provided concepts for*.
The credibility of the strong verb on four projects depends on the weaker
verb appearing on two.

Derive each discipline list from the project, not from a master list, and
let the lists be uneven lengths — the unevenness is the evidence. Name
the collaborator the way they are known (agency name, internal team name)
rather than genericising it.

## Accessibility considerations
The three parts are semantically distinct and should be marked up that
way rather than as three visually-styled paragraphs: the contribution as
body text, the credit as a `<p>` or `<cite>`-bearing line, and the
disciplines as a `<ul>` — a screen-reader user then hears "list, 6 items"
and can skip it, where six comma-separated fragments in a paragraph are
unskippable. Do not rely on typographic weight alone to distinguish the
credit line from the contribution sentence. Give the discipline list an
accessible name (`aria-label="Disciplines"`) so its purpose is clear
without the visual grouping.
