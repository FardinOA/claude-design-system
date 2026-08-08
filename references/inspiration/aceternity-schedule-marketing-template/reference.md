# Reference

**Product/site:** The "Schedule Marketing Template," a purchasable
Next.js/Tailwind UI template sold by Aceternity UI, studied at two
URLs: `https://ui.aceternity.com/template-preview/schedule-marketing-
template` (Aceternity's own product-listing/sales page for the
template) and `https://schedule-template-aceternity.vercel.app/` (the
actual live, rendered template, reskinned with placeholder branding
"Shape AI," a fictional scheduling/booking product built to demo the
template — not a real company).

**Provided:** 2026-08-08, studied live via this session's available
tools.

**Important framing note, established during research and load-bearing
for the rest of this study:** this is **not a real product's marketing
site**. It is a UI template — a reusable component/layout asset sold to
developers — reskinned with placeholder content. Two independent
signals confirm this: (1) the rendered page's own `<title>` and meta
description read "Startup Landing | Aceternity Template" / "Startup
landing is a simple one page landing page for startups and agencies"
— generic boilerplate left over from a differently-named template, not
updated for the "Shape AI" scheduling reskin; (2) the page's actual
copy is extensively, deliberately self-satirizing SaaS-marketing
clichés ("Uptime guaranteed lol," "we make sure to get a testimonial
from them" even when customers "don't use it," a pricing section that
states outright it's engineered to nudge buyers toward the middle
tier). This case study treats the template's *structure, components,
and implementation* as the primary subject, and treats its satirical
copy as a secondary, genuinely useful source of explicit anti-pattern
naming — not as real product-marketing copy to analyze for register/
positioning the way Huly's was.

## Observation Capability

- URL / source: `https://ui.aceternity.com/template-preview/schedule-
  marketing-template`, `https://schedule-template-aceternity.vercel.
  app/`
- Tool(s) available this session: `WebFetch` and raw `curl`+`grep`
  against HTML, same as the Huly study — see that study's `reference.
  md` for the general capability statement, which applies identically
  here.
- Screenshots obtainable: **No.**
- DOM / page source inspectable: **Yes**, via raw `curl`. Note: the
  `ui.aceternity.com` listing page renders its content via streamed
  Next.js React Server Component payloads (`self.__next_f.push(...)`)
  rather than plain server-rendered HTML text — `WebFetch`'s initial
  pass returned an empty page for it, and the actual copy had to be
  recovered by extracting and reading the raw RSC payload strings
  directly via `curl`+`python`, a lower-confidence extraction path than
  plain HTML text (bracketed here as OBSERVED-but-noting-the-method,
  since it's still direct source reading, not a rendering claim). The
  `schedule-template-aceternity.vercel.app` live template, by contrast,
  returned its visible copy as plain server-rendered HTML text
  directly — a more straightforward OBSERVED read.
- Live interaction possible (click / hover / drag / type): **No.**
- Scrolling performable: **No.**
- Animation observable in motion: **No.** The template's own metadata
  claims "framer motion" / "motion for react" is used — reported as
  SOURCE-DERIVED (self-reported by the vendor), not independently
  confirmed via a runtime-motion-library fingerprint in source, since
  none of Framer Motion's typical markup fingerprints (`data-framer-*`
  attributes) were found in the raw HTML.
- Responsive / breakpoint states observable: **No** — Tailwind
  responsive-prefix classes (`md:`, `lg:`, `sm:`) are visible in
  source and reported as implementation evidence only.
- Network / performance data available: **No.**
- Authenticated / gated areas reachable: **No** — `/login` was not
  entered.

**Classification of every finding in `analysis.md`:** OBSERVED (raw
HTML/CSS/copy read directly via `curl`) / SOURCE-DERIVED (`WebFetch`
pass, or vendor-stated metadata) / INFERRED / `Unknown`, per
`39-website-case-study` §3 and §7 Phase 0 — identical scheme to the
Huly study. No claim below describes live motion, hover feel, or
rendered responsive behavior as witnessed.
