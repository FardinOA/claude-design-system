# Typography (Localization)

Extends `04-typography`'s line-height and reading-width rules to
translated and non-Latin-script content specifically.

## Font fallback

- Verify the font stack actually covers every script the product
  claims to support (Arabic, Hebrew, CJK, Cyrillic, Devanagari, …) —
  a font stack that silently falls back to the browser default for an
  unsupported script produces a visible, unintentional typography
  break exactly where a non-English user needs the product to look
  finished.
- Check weight/style availability per script — a font family that
  ships a full Latin weight range often has only one or two weights
  for a CJK or Arabic companion font, which silently flattens the
  type hierarchy `04-typography` established for the Latin case.

## Line-height and reading width

- CJK text is denser per character; the Latin-tuned line-height that
  reads comfortably for English can read cramped for CJK content at
  the same value — verify, don't assume the same token value transfers.
- Arabic and other cursive scripts need enough line-height for
  ascenders/descenders that behave differently from Latin — check
  real rendered text, not a Latin placeholder styled to "look Arabic
  length."

## Justification and hyphenation

- Justified text behaves very differently across scripts (Arabic
  justification stretches connecting strokes (kashida) rather than
  word-spacing) — don't apply a Latin-tuned justification approach
  uniformly.
- Hyphenation rules are language-specific; a hyphenation dictionary
  for one language doesn't transfer to another — verify per locale
  rather than assuming the browser's default handles it correctly for
  every language claimed.

## Rule

Render real text in every claimed script before shipping a
multi-script typography claim — a font stack and line-height tuned
only against Latin placeholder text is untested for every other script
the product claims to support.
