# Reference

**Product/site:** The "Proactiv Marketing Template," a purchasable
Next.js/Tailwind UI template sold by Aceternity UI, studied at two
URLs: `https://ui.aceternity.com/template-preview/proactiv-marketing-
template` (Aceternity's own product-listing/sales page) and
`https://proactiv-aceternity.vercel.app/` (the actual live, rendered
template, reskinned with placeholder branding "Proactiv," a fictional
"all-in-one marketing automation platform" for social media, email,
and task tracking — not a real company).

**Provided:** 2026-08-08, studied live via this session's available
tools.

**Important framing note, carried over from this library's prior
Aceternity study (`aceternity-schedule-marketing-template/`) and
equally load-bearing here:** this is **not a real product's marketing
site** — it's a UI template reskinned with placeholder content, sold
to developers. Unlike the Schedule Marketing Template study (where the
`<title>`/meta description were unaudited leftovers from an unrelated
template), this template's metadata *is* customized for "Proactiv"
specifically (title: "Proactiv - Social Media Automation," meta
description referencing email/task-tracking/social-media management) —
a genuinely different, better starting point for reskin hygiene, even
though other content-quality gaps exist (a repeated "Proactic" typo
across every FAQ question, an internal inconsistency between two
different unsourced user-count stats, and an `alt="aceternity logo"`
attribute on an image actually displaying as a product dashboard
screenshot — see `analysis.md` §28). This study treats the template's
structure, components, and implementation as the primary subject, the
same way the prior Aceternity study did.

## Observation Capability

- URL / source: `https://ui.aceternity.com/template-preview/proactiv-
  marketing-template`, `https://proactiv-aceternity.vercel.app/`
- Tool(s) available this session: raw `curl`+`grep`/`python` text
  extraction against both pages' HTML, same method as the prior two
  studies in this library. The Aceternity listing page again streams
  its content via Next.js RSC payloads (`self.__next_f.push(...)`)
  rather than plain HTML text, recovered the same way as the Schedule
  Marketing Template study (direct payload-string extraction). The
  live template page returned plain server-rendered HTML text
  directly, from which visible copy was extracted programmatically
  (filtering out injected text-wrap-balancer utility script content
  that otherwise polluted the raw text-node extraction).
- Screenshots obtainable: **No.**
- DOM / page source inspectable: **Yes**, via raw `curl`.
- Live interaction possible (click / hover / drag / type): **No** —
  including the pricing page's monthly/yearly toggle, which is
  reported as present in source but not exercised.
- Scrolling performable: **No.**
- Animation observable in motion: **No.** A custom `animate-move`
  class was found in source (implementation confirmed); no vendor
  metadata for this specific template repeated the Schedule Marketing
  Template listing page's "motion for react"/microinteractions claim
  verbatim in the content this session recovered, though the same
  boilerplate "Modern, Minimal and Clean Design... tastefully filled
  with microinteractions" block is very likely present on this
  template's listing page too, given it's identical shared boilerplate
  across at least the two Aceternity templates studied so far (see
  `analysis.md` §19 for the direct evidence of that shared-boilerplate
  finding).
- Responsive / breakpoint states observable: **No** — Tailwind
  responsive-prefix classes (`md:`, `lg:`) confirmed present in source
  only.
- Network / performance data available: **No.**
- Authenticated / gated areas reachable: **No** — `/register` was not
  entered.

**Classification of every finding in `analysis.md`:** OBSERVED (raw
HTML/CSS/copy read directly via `curl`) / SOURCE-DERIVED (vendor-
stated metadata) / INFERRED / `Unknown`, identical scheme to this
library's prior two studies. No claim below describes live motion,
hover feel, or rendered responsive/toggle behavior as witnessed.
