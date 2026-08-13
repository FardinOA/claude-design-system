# Currencies

Currency display combines several of this skill's other concerns at
once — number formatting (`numbers.md`), symbol placement, and text
expansion (`text-expansion.md`, since some currency displays are
longer than others) — verify it as its own case rather than assuming
number-formatting coverage handles it.

## What varies by locale

- **Symbol placement** — `$100` (symbol before, US) vs. `100 €`
  (symbol after, many European locales) vs. `100,00 €` (symbol after,
  comma decimal).
- **Symbol vs. code** — `$` is ambiguous across multiple currencies
  (USD, CAD, AUD, …); in a multi-currency or financial context, prefer
  the ISO 4217 code (`USD`, `CAD`) over the bare symbol wherever
  ambiguity matters, per `business-context.md` §2's pricing-rules
  constraint.
- **Decimal precision** — not every currency uses two decimal places
  (JPY has zero; some have three) — hardcoding `.toFixed(2)` is wrong
  for a real subset of world currencies, not an edge case.

## Implementation

Use locale- and currency-aware formatting rather than concatenating a
symbol onto a formatted number:

```js
new Intl.NumberFormat(locale, {
  style: "currency",
  currency: "EUR",
}).format(1234.5); // correct symbol, placement, and decimal precision
```

## Pricing-specific rule

Per `44-product-psychology`'s "price bait-and-switch" anti-pattern and
`business-context.md` §2's pricing constraints — a currency-localized
price must still match what the billing system actually charges. Never
let a locale-formatted display price drift from the real charged
amount (e.g. due to a stale or approximate exchange-rate conversion
shown as if it were the exact price).
