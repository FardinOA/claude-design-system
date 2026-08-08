# Commerce Patterns

Populated by `39-website-case-study`.
See `patterns/README.md` for the file format.

Cross-reference `09-component-design`, `17-forms` (checkout/cart
inputs), and `44-product-psychology`.

This category is for product-catalog and transaction-adjacent
patterns — product/item cards, catalog rows or grids, price
presentation, add-to-cart mechanics, promo/discount treatments — as
distinct from the full checkout flow or pricing-tier comparison
(`pricing/`, which already covers plan/tier selection specifically).

A pattern here should explain:

1. What problem it solves for the shopper (scannability, comparison,
   urgency, trust at the point of decision).
2. Why it works — the actual mechanism, not "it looks appetizing/
   premium/trustworthy."
3. What kind of catalog it fits (small/curated vs. large/systematic;
   products with an inherent visual-variant identity vs. products
   that don't) — most commerce patterns have a real scale boundary
   where they stop working; state it.
4. Accessibility considerations specific to commerce UI — icon-only
   add-to-cart controls, price/availability conveyed by color alone,
   carousel keyboard operability.
5. Any risk of the pattern crossing into fabricated trust/urgency
   signals (`11-landing-page-design`'s no-fabrication rule,
   `/aesthetic-gate` §7 Content & Copy Integrity) — a pattern's shape
   is reusable; invented review counts or fake scarcity are not.

Do not record a pattern here that only describes one storefront's
specific product photography or copy — record the structural/
interaction principle. See `patterns/README.md`'s Categories section
and `39-website-case-study` §6.1's reusable-vs-one-off test.
