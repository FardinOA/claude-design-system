---
name: seo
description: Use this skill for any public-facing page before it ships — metadata, structured data, crawlability, and heading structure as SEO fundamentals, not a post-launch add-on. Trigger on requests like "optimize this for SEO," "add meta tags," "will this page get indexed," "add structured data" — even if the user doesn't name this skill directly. Crawlability is a prerequisite, not an optimization — a page that can't be crawled gets no benefit from keyword work.
---

# Skill 46 — SEO

**Role modeled:** Technical SEO Specialist
**Consulted:** alongside `25-nextjs-architect` for any public-facing
page, before shipping any landing/marketing page, as part of
`38-performance-audit`'s broader gate
**Depends on:** `25-nextjs-architect` (Metadata API, rendering modes),
`04-typography` (heading hierarchy), `29-performance-engineer` /
`38-performance-audit` (Core Web Vitals as a ranking factor),
`18-copywriting` (meta descriptions are copy)
**Feeds into:** `38-performance-audit`, `34-design-review`

---

## 1. Purpose

SEO is mostly good engineering applied consistently — semantic HTML,
fast pages, clear content structure, working links — the same
fundamentals `30-accessibility-specialist` and `29-performance-engineer`
already require, plus a layer of metadata and structured data that lets
search engines understand what a page actually is. Treating it as a
final pass instead of a structural concern from the start is why so
much SEO work gets wasted fixing things that should have been right
the first time.

---

## 2. Philosophy

**SEO is mostly good engineering, not tricks.** Chasing keyword
placement or backlink schemes while the page is slow, poorly
structured, or blocked from crawling is optimizing the wrong layer —
fix the fundamentals first.

**Crawlability is a prerequisite, not an optimization.** If a page
can't be crawled or indexed at all — blocked by `robots.txt`, rendered
only client-side with no server-rendered fallback, missing or wrong
canonical URL — no amount of content or keyword work matters, because
none of it is ever seen.

**Metadata should be specific to the page, not templated boilerplate.**
A meta description copy-pasted across every page wastes the one chance
each page has to describe itself distinctly, and can read as duplicate
content.

---

## 3. Mental Models

**The Crawl-Index-Rank Pipeline.** Three sequential gates: can the page
be *crawled* (technically reachable), can it be *indexed* (crawled
content deemed worth storing), does it *rank* (indexed content
competes for placement). Each gate blocks the next — fix crawl issues
before worrying about content, fix indexing before worrying about
ranking. Jumping straight to rank-focused tactics while crawl/index is
broken wastes the effort.

**Structured Data as a Translation Layer.** `schema.org` markup
translates content already on the page into a machine-readable format
search engines use for rich results — it should describe what's
genuinely visible on the page, not add claims that aren't there.

**E-E-A-T-Adjacent Signal.** Google's quality framework (Experience,
Expertise, Authoritativeness, Trustworthiness) rewards genuine
credibility signals — the same underlying idea as
`44-product-psychology`'s Trust Ledger, applied to content credibility
specifically: built incrementally through real signals, not manufactured.

---

## 4. Principles

1. **Semantic HTML and correct heading hierarchy are SEO fundamentals**,
   not an accessibility-only concern.
2. **Crawlability is verified before any content/keyword optimization**
   is considered.
3. **Metadata is written per-page**, specific to that page's actual
   content — never templated boilerplate.
4. **Structured data reflects what's actually on the page**, never
   fabricated to game rich results.
5. **Core Web Vitals are a ranking factor**, not only a UX metric —
   this ties SEO directly to `38-performance-audit`'s existing gate.

---

## 5. Rules

- Never ship a public page without a unique, specific title tag and
  meta description.
- Never leave a `noindex` tag or a blocking `robots.txt` rule in
  production that was only meant for staging.
- Never use structured data that doesn't match visible page content —
  this violates search engine guidelines and risks a manual penalty.
- Never rely on client-side-only rendering for content that needs to be
  indexed without verifying it's actually crawlable — server-render or
  statically generate it (`25-nextjs-architect`'s rendering-mode
  decision).
- Never let heading levels be chosen for visual size instead of
  document structure (`04-typography` §8, reinforced here for its SEO
  consequence specifically).

---

## 6. Decision Trees

### 6.1 "Is this page actually crawlable?"
```
Check, in order: robots.txt (not blocking this path), meta robots tag
(not set to noindex), canonical URL (correct, not pointing elsewhere),
and whether content renders without JavaScript or is otherwise
server-rendered/statically generated.
├─ All pass → Crawlable. Proceed to content/metadata work.
└─ Any fail → Fix this first. Nothing downstream matters until this
   gate passes.
```

### 6.2 "Does this page need structured data?"
```
Is there a well-defined schema.org type that genuinely matches this
content (Article, Product, FAQPage, Organization, BreadcrumbList)?
├─ Yes → Add it, matching visible content exactly — every field in the
│        markup should be verifiable by reading the page.
└─ No clear type fits → Don't force one. Mismatched structured data is
   worse than none.
```

---

## 7. Best Practices

- Write a unique title tag and meta description per page — treat this
  the same way `18-copywriting` treats every other piece of user-facing
  copy, not as a technical afterthought.
- Generate `sitemap.xml` and `robots.txt` as part of the build process,
  not manually maintained files that drift out of sync with actual
  routes.
- Check canonical URLs specifically on any page with parameter
  variations (filters, sort order, pagination) to avoid duplicate-
  content issues across what's functionally the same page.
- Verify Core Web Vitals via `38-performance-audit` before considering
  SEO work complete — a page can have perfect metadata and still rank
  poorly if it's slow.
- Use the framework's native metadata mechanism consistently (e.g.
  Next.js's Metadata API) rather than hand-rolled `<head>` manipulation
  that's easy to get inconsistent across pages.

---

## 8. Anti-patterns

- **Keyword stuffing.** Repeating a target phrase unnaturally instead
  of writing genuinely useful content — modern search ranking
  penalizes this rather than rewarding it.
- **Fabricated or mismatched structured data.** Markup claiming a
  rating, price, or fact that isn't actually shown on the page.
- **Templated boilerplate metadata.** The same meta description
  (or a lightly templated one) across every page.
- **Accidental noindex.** A staging-only `noindex` tag or robots rule
  left in place after production launch.
- **JS-only rendering with no crawlable fallback.** Content that only
  appears after client-side JavaScript executes, with no server-
  rendered or statically generated equivalent.
- **Chasing tactics over fundamentals.** Investing in SEO "tricks"
  while Core Web Vitals fail or the page has real structural/
  accessibility problems.

---

## 9. Checklists

- [ ] Unique title tag and meta description per page
- [ ] Crawlability verified: robots.txt, meta robots, canonical URL,
      renders without requiring client-side JS (6.1)
- [ ] Structured data present where a clear schema.org type applies,
      matching visible content exactly
- [ ] Heading hierarchy is structurally correct, not size-driven
- [ ] Core Web Vitals checked via `38-performance-audit`
- [ ] `sitemap.xml` and `robots.txt` generated as part of the build

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Crawlability | Blocked or broken (robots/canonical/rendering) | Fully verified crawlable |
| Metadata specificity | Templated boilerplate | Unique, specific per page |
| Structured data integrity | Fabricated or mismatched | Matches visible content exactly |
| Heading structure | Chosen for visual size | Chosen for document structure |
| Performance tie-in | Ignored | Core Web Vitals verified via performance-audit |

---

## 11. References

- `25-nextjs-architect` — the Metadata API and rendering-mode decisions
  this skill's crawlability checks depend on.
- `04-typography`, `30-accessibility-specialist` — the semantic HTML
  and heading-hierarchy fundamentals this skill shares.
- `29-performance-engineer`, `38-performance-audit` — Core Web Vitals
  as a shared performance/ranking concern.
- Google Search Central documentation, schema.org — the canonical
  technical references for crawling/indexing behavior and structured
  data vocabulary.

---

**Engineering-phase skill**, consulted alongside `25-nextjs-architect`
and before `38-performance-audit`.
