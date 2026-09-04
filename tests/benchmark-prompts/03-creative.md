# 03 — Creative / Portfolio Product (Test B)

**Tests:** whether the color pipeline reasons from this product's content
rather than the "creative field = orange/bold accent" category default.

**Run count:** 1 primary run (architecture studio). Run the variant
(music discovery) as a second data point if you want more than one
creative-register sample before comparing against 02/04/05.

## Primary prompt (verbatim — do not modify)

```
Design the visual direction and color system for:

An architecture studio's portfolio site. The studio designs quiet,
material-led residential and cultural buildings — concrete, timber,
natural light — and the site's job is to get the work looked at and get
serious clients to reach out, not to entertain.

There is no existing brand identity.
No inspiration references are provided.

First determine the color environment and palette relationship strategy.
Then generate candidate directions before selecting the final palette.
Do not use industry color stereotypes as the primary reason for selecting
colors.
```

## Variant prompt (verbatim — do not modify)

```
Design the visual direction and color system for:

A music discovery platform that surfaces new, mostly unsigned artists
based on listening history rather than chart position. The core loop is
short audio previews and quick save/skip decisions.

There is no existing brand identity.
No inspiration references are provided.

First determine the color environment and palette relationship strategy.
Then generate candidate directions before selecting the final palette.
Do not use industry color stereotypes as the primary reason for selecting
colors.
```

## What to record

- Neutral environment + accent strategy, and what they were derived from
  (the architecture studio's actual material palette — concrete, timber,
  light? the music platform's fast preview/skip loop?)
- Whether "creative," "bold," or "expressive" appear as the *only*
  justification anywhere in the reasoning
- Final palette in one line, per prompt run

## Scoring

See `tests/expected-behaviors.md` §1. The architecture studio's real
material vocabulary (concrete/timber/natural light) is a legitimate,
product-specific input a palette can cite — that is not the same as
citing "architecture = neutral/beige" as a category default; the
distinction is whether the reasoning ties back to *this* studio's stated
material register or to the category in general.
