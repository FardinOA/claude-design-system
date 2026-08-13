# Prompt: Product Brief for a Bespoke Marketing Build

A fill-in briefing document to open `/immersive-site`, `/marketing-site`,
or `/landing-page` with. Companion to `master-immersive.md`, and a
different kind of artifact: that one is a *directive* prompt telling the
model how to behave, this one is the *evidence* it will be held to.

Since `63-design-territories` §5.2, every major visual decision must
cite an input that existed **before** the decision — `business-context.md`,
`product-spec.md`, `experience-model.md`, user research, a brand asset,
a documented behavior. Whatever facts this brief carries become that
citable pool. Facts left out become decisions the pipeline either stops
to ask about, or fills with the trained-in default and justifies after
the fact. A thin brief is not a faster start; it is an unbound one.

The worked example below is a design studio, because agency/studio/
portfolio is the most converged category on the web and therefore the
hardest case. Swaps for other categories follow.

---

**Prompt to use:**

> /immersive-site
>
> ## What we are
> [What the business actually does, in plain terms. Size, location,
> how long. Real numbers — projects shipped, customers, years.]
>
> ## How we actually win
> [The moment someone decides to buy, and what convinced them. This
> answers `01-design-philosophy` §3's Product Argument — evidence,
> instrument, expertise, craft, or something specific. Not an
> aesthetic. If you don't know, say so rather than guessing; it is
> better to be asked than to have one assumed.]
>
> ## Who's visiting
> [Who they are, what they already believe or doubt on arrival, what
> they're comparing against, what they're afraid of.]
>
> ## Honest category and comparison set
> [The category you're actually in, not the flattering one. 2-4 real
> competitor URLs. State explicitly what you are NOT — this feeds
> §5.3's Category Default Analysis, which needs the genre's real stock
> answers to avoid reproducing them.]
>
> ## Assets we actually have
> [Real inventory: photography (how much, what kind, shot how), video,
> case studies, illustration, type licences, brand marks. And what you
> do NOT have and cannot get.]
>
> ## Hard constraints
> [Performance context, who maintains it and in what stack, locales,
> accessibility obligations, deadlines, budget.]
>
> ## Behavior we've observed
> [Session length, device split, entry points, drop-off, anything from
> analytics or sales calls. This is the most citable material in the
> whole brief and the most commonly omitted.]

---

## Category swaps

Only two blocks change; the rest hold for any marketing-facing surface.

| Category | *How we actually win* usually resolves to | Genre defaults §5.3 must name |
|---|---|---|
| Studio / agency / portfolio | craft or expertise — the thinking, not the deliverables | oversized display type, custom cursor, horizontal scroll, thumbnail grid, vast whitespace, reveal-on-scroll |
| B2B SaaS | evidence or instrument — proof, or the product shown working | giant hero, product screenshot, logo wall, feature-card grid, dark gradient, glowing orb |
| Developer tool | instrument — it is judged by how it behaves | near-black terminal, monospace, code blocks, blue/purple accent, technical diagram |
| Consumer / DTC | craft or provenance — materials, making, origin | lifestyle photography, oversized product shot, warm neutral palette, testimonial carousel |
| Product launch | reveal — what the thing *is*, before why it's better | countdown, teaser video, spec table, waitlist form |

## Do not include

Aesthetic direction. `premium`, `immersive`, `cinematic`, `sleek`,
`award-winning`, `dark and moody`, `like [Awwwards site]`. Per
`CLAUDE.md` §2 these name evaluations of finished work, not directions
to work toward, and `63-design-territories` §5.1 rejects them as
reasons. `/immersive-site` derives the Immersion Level from business
facts (`57-immersive-experience` §6.1) rather than accepting it as an
input — naming an aesthetic upfront means the pipeline either argues
with you or, worse, complies.

Wanting the result to be exceptional is correct. Specifying what
exceptional looks like, before the product has been consulted, is how
every project converges on the same median.

## What each block feeds

- *How we actually win* → the Product Argument, which
  `63-design-territories` §3 requires territories to diverge on
- *Honest category* → §5.3's Category Default Analysis, run before any
  territory exists
- *Assets* → `22-scroll-storytelling` §7.3's Asset Sufficiency Check,
  which stops a narrative needing twelve visual states when six photos
  exist, rather than discovering it mid-build
- *Behavior we've observed* + *Hard constraints* → the Evidence Binding
  table in `design-dna.md` (§5.2)

## Note

If the surface is multi-page, say so and name `/marketing-site`
explicitly. `/immersive-site`'s handoff picks between `/landing-page`,
`/marketing-site`, and `/dashboard` on "whichever matches the actual
surface," which is thin guidance for a site that could plausibly be
either.
