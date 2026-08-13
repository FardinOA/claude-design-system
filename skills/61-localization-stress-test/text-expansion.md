# Text Expansion

German, Finnish, and Russian routinely run 30–50% longer than the
equivalent English string. This file governs testing for that before
real translations exist, and designing layout that survives it.

## The Pseudo-Localization Test

Before real translations exist, wrap every UI string in brackets and
pad it with extra characters and accented text:

```text
"Save changes" → "[Śävé çhāñgêš !!]"
```

This simulates both expansion and non-ASCII rendering cheaply, and
catches hardcoded widths, silent truncation, and font-fallback gaps
early — without waiting on a translation pipeline. Run this pass on
every string-bound UI element (buttons, tabs, nav items, table
headers, badges) before the first real translation ever arrives.

## The Longest-String Budget

Every string-bound UI element is designed for the longest realistic
translation across the product's declared locales — not the length of
whichever string was written first (usually English, which is often
one of the shorter options).

## Per-element handling

- **Fixed-width containers** (`width: 88px`, `white-space: nowrap`)
  are the default failure mode — content-driven width with a sane max,
  and `white-space: normal` so long translations wrap instead of
  truncating or overflowing.
- **Truncation with ellipsis** is acceptable only when the full text is
  recoverable (a tooltip, an expand action) — silent truncation with no
  way to read the rest is a content loss, not a layout solution.
- **Multi-line labels** need a stated max-line count and a decision for
  what happens past it (wrap further, truncate with recovery, or
  reduce font size within a defined floor) — not left to whatever the
  browser does by default.

## Testing cadence

1. Pseudo-localize (cheap, catches structural bugs, run continuously
   during development).
2. Test with at least one real long-word locale (German is the
   standard reference) once real translations exist.
3. Re-test after any layout change to a string-bound element — a fix
   for the English string length can silently reintroduce truncation
   for a longer locale.
