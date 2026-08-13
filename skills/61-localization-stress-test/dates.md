# Dates

Date formatting is one of the most visible localization failures when
done wrong — `03/04/2026` means a different date in the US (March 4)
than almost everywhere else (April 3), which makes a hardcoded
American date format actively misleading outside the US, not just
unpolished.

## What varies by locale

- **Field order** — month/day/year (US) vs. day/month/year (most of
  the world) vs. year/month/day (ISO 8601, several Asian locales).
- **Separators** — `/`, `.`, `-` all in active use depending on
  locale.
- **Calendar system** — most locales use the Gregorian calendar for
  UI purposes, but verify rather than assume for products serving
  locales where other calendar systems remain in common use.
- **Relative-time phrasing** — "2 days ago," "in 3 hours" — grammar
  and pluralization rules vary per locale the same way `numbers.md`'s
  digit grouping does; a template like `${n} days ago` breaks for
  any locale whose plural rules don't match English's two-form system.

## Implementation

Use locale-aware formatting (`Intl.DateTimeFormat`,
`Intl.RelativeTimeFormat` in JS) rather than manually building date
strings:

```js
new Intl.DateTimeFormat(locale, { dateStyle: "long" }).format(date);
new Intl.RelativeTimeFormat(locale).format(-2, "day"); // "2 days ago", correctly pluralized per locale
```

## Rule

Never ship a hardcoded `MM/DD/YYYY` format outside a US-only product —
this is the single most common date-localization bug, and it's
actively misleading (a wrong-but-plausible date), not just visually
off, which makes it more dangerous than most localization gaps.
