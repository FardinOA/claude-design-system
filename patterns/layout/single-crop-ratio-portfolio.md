# Single Crop Ratio Across a Portfolio

**Category:** layout
**Source:** Lakshya Sangwani (lakshya.co), inspiration study dated
2026-09-08
**Page/section studied:** homepage — the full-bleed image sequence that
constitutes the entire page below the headline.
**Evidence type:** DOM-source evidence — every sampled image URL is
served at a consistent ~16:9 at 3840px wide
(`?lossless=1&width=3840&height=2151`, and 2152, 2157, 2160), from
source assets of widely differing native dimensions
(`width=7510&height=4224`, `width=6173&height=3458`,
`width=4096&height=2294`).

## At a glance
**Classification (A–E):** E — Cross-category transferable principle.
**Why this works, in one sentence:** One crop ratio across a whole body
of work makes it read as a single curated exhibition rather than as an
accumulation of differently-shaped assets.
**Reuse this when:** the portfolio's coherence matters more than each
piece's native format.

## Purpose
Making a heterogeneous body of work — different clients, media, years,
native formats — read as one practice.

## Why it works
A portfolio's assets arrive in whatever shape they were made in: a mobile
screen is portrait, a billboard is wide, a packaging shot is square. Left
alone, the page's rhythm is dictated by that accident, and the reader
perceives variety of *format* before variety of *work* — which reads as
an archive rather than as a selection.

Committing to one ratio removes format from the equation. Every piece is
presented on the same stage, so the only thing that varies between two
adjacent images is the work itself. The commitment is also visible as a
decision: a reader registers, without articulating it, that someone chose
where each image would be cut. That is what separates an exhibition from a
folder.

The mechanism is the direct inverse of
`patterns/layout/per-item-aspect-ratio-index.md`, which varies the ratio
to make a collection read as *deliberately* heterogeneous. Both are
correct; they answer opposite questions about what the collection is.

## When to use
Visual-practice portfolios where the work is directly evaluable — art
direction, brand, photography, motion — and where the number of pieces is
small enough that each gets a full-width presentation.

## When NOT to use
Work whose native format is part of its content: mobile app screens
cropped to 16:9 lose the thing that made them app screens; print and
packaging lose their proportions, which are a design decision. Also
unsuitable for large collections needing a scannable grid, where one
ratio at full width means an unreasonable amount of scrolling.

## Failure modes
Destructive cropping is the failure that matters: forcing a portrait piece
into 16:9 either crops out its subject or letterboxes it, and letterboxing
inside a fixed ratio is worse than admitting the piece is portrait. The
second failure mode is asset weight — this source serves every image at
3840px with `lossless=1`, from sources as large as 7510×4224, which is a
deliberate fidelity choice with a real and here-unmeasured performance
cost. The third is monotony: identical framing across twenty pieces
removes the pacing that format variation was accidentally providing, so
the sequence needs its own rhythm (scale, spacing, or interleaved text)
to replace it.

## Transferability
★★★☆☆ Context dependent. **Works especially well for:** art direction,
brand, photography and motion portfolios with a curated, limited
selection. **Requires:** work that survives the crop, a chosen crop point
per piece rather than an automatic centre crop, a measured performance
budget, and an alternative source of pacing. **Does not work well for:**
app/product screens, print and packaging, large scannable collections.
**Why:** the mechanism trades each piece's native proportion for the
set's coherence, which is only a good trade when the proportion was not
carrying meaning.

## Confidence
SOURCE-SUPPORTED. The consistent output dimensions across 25 sampled
image URLs, and the widely differing source dimensions behind them, were
read directly from the document. The page was never rendered, so the
composition, spacing and pacing of the sequence are `Unknown`, and no
performance data was measurable.

## Retrieval metadata
Product category: portfolios, studios, art direction, photography, media.
Audience: clients and peers evaluating craft directly. Register:
editorial, image-led, minimal. Primary UX problem: making a
heterogeneous body of work read as one curated practice. Surface:
portfolio index / full-bleed sequence. Interaction type: scroll.
Complexity: Low technically; the curation is the work. Density: low.
Keywords: crop-ratio, portfolio, curation, full-bleed, image-led,
16-9, aspect-ratio-discipline.

## Implementation notes
Choose the ratio from what most of the work survives, not from a
convention — 16:9 suits landscape and motion work; 4:5 or 3:2 suits a
photography-weighted set. Then crop each piece **by hand**: the point of
the pattern is that someone decided where each image is cut, and an
automatic centre crop discards exactly that.

Serve responsibly. This source's 3840px `lossless=1` delivery is at the
extreme end; measure LCP before adopting it, and prefer a modern format
with a width-appropriate `srcset` and explicit `width`/`height` so the
fixed ratio also prevents layout shift. Replace the pacing that format
variation was providing — vary scale, spacing, or interleave text between
pieces — or a long sequence of identical frames becomes monotonous.

Where a piece genuinely cannot survive the crop, present it as an
exception with a stated treatment (a device frame, a contained
presentation inside the same 16:9 stage) rather than breaking the ratio.

## Accessibility considerations
A page that is almost entirely imagery — this source has one `<h1>`, no
other headings, and 13 links in 1.7MB — is close to inaccessible to a
screen-reader user unless every image carries real alt text describing
the work, and unless the sequence has heading structure a
heading-navigation user can move through. Fixed `aspect-ratio` with
explicit `width`/`height` prevents layout shift, which matters for users
of screen magnification. Large `lossless` assets are a bandwidth
accessibility issue in their own right: provide appropriately-sized
`srcset` candidates so a metered or slow connection is not served a
3840px file.
