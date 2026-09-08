# One Service Page Per Migration Source

**Category:** layout
**Source:** Framer Lab (framerlab.dev), inspiration study dated
2026-09-08
**Page/section studied:** the footer service links.
**Evidence type:** IA-navigation evidence read directly from the
document: `./services/figma-to-framer`, `./services/webflow-to-framer`,
`./services/wix-to-framer`, `./services/wordpress-to-framer`, plus a
"white label framer dev" link — i.e. one page per *source* platform
rather than a single "migrations" page.

## At a glance
**Classification (A–E):** E — Cross-category transferable principle.
**Why this works, in one sentence:** A migration buyer searches and thinks
in terms of the platform they are leaving, so the IA should have one page
per origin, each able to speak to that platform's specific pain.
**Reuse this when:** the service is "move from X to Y" and there are
several distinct X's.

## Purpose
Matching the information architecture of a migration service to how its
buyers actually arrive and what they actually need to hear.

## Why it works
A single "Migrations" page has to be generic across every source
platform, which means it can say almost nothing specific: it cannot name
what breaks when you leave WordPress (plugins, custom post types, SEO
redirects), what is different about leaving Webflow (interactions,
CMS collections), or what is easy about coming from Figma (nothing to
migrate — it is a build). Those are entirely different conversations, and
a page that averages them addresses nobody.

Splitting by source solves three problems simultaneously. The **search**
problem: the buyer's query contains their current platform's name, and a
page whose title and content match it is the relevant result. The
**content** problem: each page can name the specific losses, gains and
gotchas of that origin, which is the substance that makes a migration
service credible. And the **qualification** problem: a buyer who lands on
the WordPress page and reads an accurate description of WordPress's
particular pain has already been shown that the seller has done this
before.

## When to use
Any "from X to Y" service with several distinct origins: platform
migrations, replatforming, framework upgrades, data migrations, tool
switches, competitor-displacement offers.

## When NOT to use
Where there is one dominant origin — a second page then splits authority
and content effort for nothing. And critically: where the team cannot
write genuinely distinct content per page. Four near-duplicate pages are
worse than one good page, both for the reader and for search.

## Failure modes
Thin duplication is the dominant failure: pages generated from a template
with the platform name swapped are recognisable as such to readers and to
search engines, and they dilute rather than concentrate authority. The
second failure mode is maintenance — each page is a commitment to keep
platform-specific claims current as that platform changes. The third is
sprawl: the pattern invites a page per source × per target × per
industry, which produces a page inventory nobody can maintain.

## Transferability
★★★★☆ Reusable with adaptation. **Works especially well for:** platform
and framework migration services, replatforming, competitor-displacement
offers, data-migration tooling. **Requires:** several genuinely distinct
origins, real per-origin expertise to write about, and the discipline to
stop at one axis of splitting. **Does not work well for:** single-origin
services, teams without per-origin substance. **Why:** the mechanism's
value is per-page specificity, which is exactly what a templated
expansion destroys.

## Confidence
SOURCE-SUPPORTED for the IA — the four service URLs and the white-label
link were read directly from the footer. The service pages themselves
were **not** fetched this session, so whether their content is genuinely
distinct per source (the condition on which the whole pattern depends) is
`Unknown`. That is the pattern's own failure mode, unverified in this
source.

## Retrieval metadata
Product category: agencies, studios, developer tools, B2B SaaS. Audience:
buyers currently on a named competing platform. Business model: project
fees, migration services, white-label. Register: technical, direct.
Primary UX problem: matching IA to how migration buyers search and what
they need to hear. Surface: service pages and the footer/nav that expose
them. Interaction type: navigate. Complexity: Medium — the IA is trivial,
the content is the work. Keywords: migration-service, replatforming,
information-architecture, per-source-pages, seo-landing-pages,
competitor-displacement, from-x-to-y.

## Implementation notes
One page per origin, at a predictable URL (`/services/<source>-to-<target>`),
and give each page content that only that origin's buyer needs:

- what specifically does not transfer, named (plugins, interactions, CMS
  collections, custom fields)
- what the buyer gains that they could not have on the origin platform
- the redirect/SEO plan for that platform's URL conventions
- a case study from *that* origin, not a generic one

Expose them in the footer rather than the primary nav so the nav stays
about the offer while the pages remain crawlable and linkable. Stop at one
axis of splitting: origin, not origin × industry × size. If a fifth origin
has no distinct substance behind it, fold it into a general page instead
of shipping a fifth near-duplicate.

## Accessibility considerations
This is an IA pattern, so the accessibility burden is in the navigation:
a footer list of four similarly-named links needs accessible names that
distinguish them without relying on the surrounding heading — "Migrate
from WordPress to Framer", not "WordPress". Avoid link text that is
identical across pages ("Learn more"), which leaves a screen-reader user
navigating by link list with four indistinguishable entries. Mark the
current page in the set with `aria-current="page"` so a user who lands
on one knows which of the four they are reading.
