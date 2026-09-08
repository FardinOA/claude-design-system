# Link Gloss Labels

**Category:** navigation
**Source:** Minh Pham (minhpham.design), inspiration study dated
2026-09-08
**Page/section studied:** the social/profile link list.
**Evidence type:** Copy-content evidence read directly from the anchor
text, where each platform name is immediately followed by its gloss:
Dribbble → "Fake works"; Youtube → "Random tutorials"; Linkedin →
"Serious me"; Instagram → "Not Tiktok"; Facebook → "Mostly dog stories";
Behance → "The Jurassic Park".

## At a glance
**Classification (A–E):** E — Cross-category transferable principle.
**Why this works, in one sentence:** The platform name is already
conveyed by the icon and the URL, so the label is free to carry the one
thing the reader does not know: what is actually behind the link.
**Reuse this when:** a link list's labels are all recognisable
destinations rather than descriptions.

## Purpose
Making a list of links informative rather than merely present.

## Why it works
A row of platform names is a row of things the reader already knows.
"Dribbble" tells them the destination but nothing about whether it is
worth the click — is it maintained, is it the good work, is it three
years stale? The label is redundant with the icon beside it and the URL
beneath it.

A gloss replaces redundancy with information. "Fake works" tells the
reader that the Dribbble account holds shots rather than shipped work.
"Serious me" tells them LinkedIn is the formal register. "Mostly dog
stories" tells them Facebook is not professional and saves them the
visit. Each gloss is a genuine editorial judgement about the author's own
material, and collectively they do something a bio cannot: they show the
author knows what each of their own channels is for.

The device is cheap — six short phrases — and it is one of very few
footer techniques that makes a footer worth reading, which matters given
that `CLAUDE.md` §4 names the footer as the section that gets zero design
attention by default.

## When to use
Social and profile link lists, resource lists, "elsewhere" sections,
footer link columns whose entries are recognisable destinations
(platforms, well-known publications, tools).

## When NOT to use
Where the gloss undercuts the destination's purpose: a careers page, a
compliance or legal link, a security disclosure, a support channel. Also
avoid it in long lists — six glosses are readable, twenty are noise — and
where the labels are already descriptive rather than nominal ("Docs",
"Changelog", "Pricing" need no gloss).

## Failure modes
Self-deprecation is the common register slip. Several of this source's
glosses undercut the destination ("Fake works"), which works only because
a decade of visible enterprise work sits on the same page — the same
gloss on a practice still establishing competence reads as a disclaimer.
The second failure mode is glosses that are jokes without information:
"The Jurassic Park" for Behance is funny and tells the reader nothing
except that it is old, which is arguably the point but is at the edge.
The third is staleness — a gloss is a claim about current content and goes
wrong when the channel changes.

## Transferability
★★★★☆ Reusable with adaptation. **Works especially well for:** personal
sites, portfolios, creator sites, developer profiles.
**Requires:** short lists, glosses that carry information rather than only
tone, and a register the audience will accept.
**Does not work well for:** professional/compliance links, long lists,
already-descriptive labels. **Why:** the mechanism converts a redundant
label into an informative one, which requires the original label to have
been genuinely redundant.

## Confidence
SOURCE-SUPPORTED. Every platform/gloss pair was read directly from the
anchor text. The page was never rendered, so how the gloss is presented
relative to the platform name — inline, on hover, as a second line — is
`Unknown`.

## Retrieval metadata
Product category: personal sites, portfolios, creator sites, developer
profiles. Audience: peers and prospective clients. Register: informal,
editorial, voice-led. Primary UX problem: making a redundant link list
informative. Surface: footer, contact section, "elsewhere" list.
Interaction type: read and click. Complexity: Low — a copywriting
decision. Keywords: footer, social-links, link-labels, microcopy, voice,
editorial-gloss, personal-site.

## Implementation notes
Write one gloss per link, each answering "what will I find here, and in
what register?" Aim for information first and tone second: "Random
tutorials" and "Serious me" both carry a fact; a gloss that carries only
a joke is spending the slot.

Keep the platform name present — the gloss replaces the label's *job*,
not the label. Both should be in the link text so the destination is
never ambiguous:

```html
<a href="https://www.linkedin.com/in/…">
  <span class="platform">LinkedIn</span>
  <span class="gloss">Serious me</span>
</a>
```

Review the glosses whenever the channels change; a gloss is a statement
about current content. Match the register to the audience deliberately —
the self-deprecating variant in this source is a positioning choice that
narrows who it appeals to, and should be made on purpose rather than by
default.

## Accessibility considerations
Both the platform name and the gloss must be inside the link's accessible
name, so a screen-reader user navigating by link list hears "LinkedIn,
Serious me" and knows the destination. Never put the gloss only in a
`title` attribute or reveal it only on hover — hover-only content is
unavailable to keyboard and touch users, and `title` is inconsistently
announced. If the platform is represented by an icon alone with the gloss
as the visible text, the icon needs the platform name as accessible text
(`aria-label` or visually-hidden span), or the link reads as "Serious me"
with no destination. Keep the gloss's contrast at body-text level — it is
content, not decoration.
