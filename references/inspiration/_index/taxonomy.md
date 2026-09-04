# Inspiration Tag Taxonomy

The controlled vocabulary every `card.md` front-matter draws from.
`inspiration-index.sh --validate` fails a card that uses a tag not
listed here.

**Extending it:** a genuinely new tag is allowed — add it to the right
namespace below in the same PR that first uses it. Do not seed tags
speculatively (same rule as `patterns/README.md`). Do not force a
reference into a tag that doesn't fit; leave the field short.

Tags are **kebab-case**. Every namespace is a list; any may be empty.

---

## `screen_type` — what surface the reference is

```
landing-page  marketing  pricing  about  blog  docs  changelog
dashboard  analytics  admin  settings  profile  account  billing
onboarding  signup  login  checkout  cart  product-detail  catalog
search  results  feed  inbox  detail-view  editor  canvas
empty-state  error-page  pricing-calculator  comparison
mobile-app  mobile-web  email  component-gallery
```

## `characteristics` — the design's observable character

```
dense  sparse  spacious  compact
editorial  interface-oriented  utilitarian
image-led  typography-led  data-heavy  illustration-led  motion-led
asymmetric  structured  grid-driven  freeform
flat  layered  dimensional
light  dark  high-contrast  low-contrast  monochrome  saturated  muted
minimal  maximal  decorative  restrained
```

## `components` — component-level patterns the reference is worth keeping for

```
hero  navbar  sidebar  footer  mega-menu  breadcrumb  tabs
table  data-grid  chart  stat-card  kpi-row  filter  facet  sort
card  card-grid  feature-grid  bento  list  timeline  feed-item
form  field  multi-step-form  inline-edit  search-input
modal  drawer  popover  tooltip  toast  banner
pricing-table  plan-toggle  comparison-table  testimonial  logo-wall
cta  newsletter  faq-accordion  stepper  progress
avatar  badge  tag  chip  menu  command-palette
gallery  carousel  lightbox  media-player  code-block
```

## `product_category` — the product context the reference sits in

```
b2b-saas  b2c-saas  developer-tools  ai-product  fintech  healthtech
edtech  ecommerce  marketplace  d2c  consumer-productivity
enterprise-software  creative-software  design-tool  data-platform
agency  studio  portfolio  personal-site  media  publication
nonprofit  government  hardware  crypto  gaming  travel  real-estate
```

## `platform` — where the reference was observed rendering

```
desktop  tablet  mobile  responsive  native-ios  native-android
```

---

## Dimensions (fixed — not extensible)

The eight analysis dimensions carried by `dim_*` front-matter fields
and by `observations.md` / `implications.md` sections:

```
layout  typography  color  geometry  surface  imagery  motion  hierarchy
```

`motion` covers interaction and motion together. Each `dim_*` value is
one of: `like` · `neutral` · `dislike` · `use-only` · `ignore`
(see `docs/inspiration-library-architecture.md` §4).
