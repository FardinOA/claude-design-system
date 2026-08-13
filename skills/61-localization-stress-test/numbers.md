# Numbers

Never hand-roll number formatting with string concatenation — locale
conventions for digit grouping and decimal separators vary enough that
a hardcoded format is wrong for most of the world by default.

## What varies by locale

- **Decimal separator** — `1,234.56` (US) vs. `1.234,56` (Germany) vs.
  `1 234,56` (France) — the comma and period swap roles, and some
  locales use a space or thin space as the grouping separator.
- **Digit grouping** — thousands grouped in threes is not universal;
  some locales (e.g. Hindi/Indian numbering) group differently
  (lakh/crore system: 1,00,000 not 100,000).
- **Numeral system** — some locales render digits in a non-Arabic-
  numeral script by default (though most UI contexts keep Western
  digits even in RTL locales — verify the specific locale's actual
  convention rather than assuming).

## Implementation

Use the platform's locale-aware formatting API
(`Intl.NumberFormat` in JS) rather than string concatenation or manual
grouping logic:

```js
new Intl.NumberFormat(locale).format(1234.5); // locale-correct output
```

Never build this by hand — the separator/grouping rules above are
numerous enough that a hand-rolled implementation reliably misses
locales it wasn't specifically tested against.

## Testing

Verify at least one locale that uses a different decimal separator
than the development locale (e.g. German or French against a US-built
default), and one that groups digits differently (e.g. Hindi), rather
than testing only against the locale the product was originally built
in.
