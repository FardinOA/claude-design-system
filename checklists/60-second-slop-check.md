# 60-Second Slop Check

For a person looking at a rendered page, not for an agent. A quick look
that tells you whether to run the real review, not a review itself.
Each item below points to the rule that decides it.

**What a result means.** A hit means "look closer", not "generic". A
clean pass means nothing showed up in a minute. It is not a PASS, and
per `CLAUDE.md` §2 it cannot be reported as one. The verdict comes from
`/aesthetic-gate`, with `64-ai-aesthetic-detector` run blind by
`agents/genericness-detector.md`.

Adapted from an external "Spot slop in 60 seconds" slide, mapped to
this framework's clusters.

---

## First: cover the logo

Hide the logo, the product name and the brand color. Could this page
belong to any of a hundred products in the category?

That is stage 1 of the Swappable Design Test (`34-design-review` §3).
If the answer is yes, stop here and run the full test. None of the six
items below matters while this one fails.

## Then look for six things

For each one you find, ask whether you could say why this product
needed it. Each of these is correct for some product. Each counts only
when it is there because nothing else was decided.

1. **A small label above every heading.** Tracked capitals, a pill, a
   number. Remove them all in your head. Does the page read
   differently? If not, they carried nothing.
   → `64` §4 Cluster 8; `slop-scan.sh` group B

2. **Gradient, glow or glass with no job.** Can you name what each one
   does: focus, depth, state? Present but unexplained counts. Present
   and doing a job does not.
   → `64` §4.1 and Cluster 1; `slop-scan.sh` group A

3. **A default typeface, or mono used as decoration.** Body text in the
   same font as every other product, or a monospace face on labels with
   no code or data in them.
   → `04-typography` §4.7; `slop-scan.sh` group D; Cluster 8

4. **Pills, badges and competing buttons.** A badge over the headline,
   a solid-plus-outline button pair, more actions than the visitor has
   decisions to make.
   → `64` Cluster 2; `11-landing-page-design` hero and nav anatomy

5. **Emoji, icon tiles and mascots in place of pictures.** The page has
   no picture of the product, its people or its work, and an emoji, an
   icon in a tinted square or a friendly character stands in.
   → `64` Cluster 9; `slop-scan.sh` group E; the DNA's Imagery Sources

6. **Every section the same shape.** Scroll fast. If each section is a
   heading and a grid of cards with the same entrance animation, the
   page has length but no rhythm.
   → `03-layout-system` (vary by section job); `64` Clusters 2 and 3;
   `22-scroll-storytelling` §7

---

## What to do with a hit

| Hit | Where it goes |
|---|---|
| Logo test fails | `63-design-territories`. Re-imagine; do not patch |
| Items 1, 3 (mono) or 5 (emoji only) | Local fix: strip them and re-read |
| Items 2, 4, 6 | `/aesthetic-gate`. The judge decides whether it is structural |
| Item 5 (tiles, mascots) | `45-art-director` and the Imagery Sources table |

Slop is defaults nobody chose. Brand is choices made on purpose.
