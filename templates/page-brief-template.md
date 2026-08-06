# Page Brief Template

Fill this out before laying out any page — landing page, dashboard view,
or any other screen. Per `03-layout-system` §6.1: "if the content isn't
outlined yet, outline it before laying out the page." This template is
that outline, formalized.

For conversion-driven pages (landing pages, marketing pages), also fill
out Section 3 (Objection Map) from `11-landing-page-design`.

---

## 1. What is this page's job

<!-- One sentence. A landing page's job is usually "convert a stranger's
attention into [specific action]." A dashboard's job is usually "let an
expert repeat user do [specific task] fast." Be specific, not generic. -->

## 2. The argument, in order

Per `03-layout-system` §6.1 — not "what sections does a page like this
usually have," but what does *this* content need to say, and in what
order, to make its case. List the beats:

1.
2.
3.
4.

Layout weight (Section 4 below) should match how much each beat matters
to the overall case — not be distributed evenly.

## 3. Objection Map (conversion pages only)

Per `11-landing-page-design` §7 — list the real objections a skeptical
visitor would raise, and which section addresses each. Any section that
doesn't map to a real objection or a step toward the primary action is a
candidate for removal.

| Objection | Section that addresses it |
|---|---|
| e.g. "Is this too expensive?" | Pricing section, with a specific ROI framing |
| e.g. "Is this legitimate?" | Named social proof, not a generic "trusted by" |
| e.g. "Is this for my use case?" | … |

## 4. Above-the-fold contract (conversion pages)

Per `11-landing-page-design` §3 — a first-time visitor should answer all
three from the first viewport alone:

- **What is this?**
- **Who is it for?**
- **What do I do next?**

## 5. Primary action

The single primary action this page wants, and where else (if anywhere)
it repeats. Per `11-landing-page-design` §4: never give two CTAs equal
visual weight — name the primary here so it isn't decided ad hoc later.

## 6. Reading pattern

Per `03-layout-system` §3 — which pattern does this content's type call
for?

- [ ] Z-pattern (content-light, decision-driven — landing/marketing)
- [ ] F-pattern (text-heavy, scanning — articles, dashboards, docs)

## 7. Centered/symmetric or asymmetric

Per `03-layout-system` §6.2 — does the register (from the design brief)
call for calm/formal/institutional trust? If yes, centered/symmetric is
a legitimate deliberate choice. Otherwise, default to asymmetric.

**Decision:** _______________  **Why:** _______________

## 8. Density

Per `03-layout-system` §6.3 / Principle 6 — how information-dense should
this page be?

- [ ] Generous (first-time, low-frequency: landing, onboarding)
- [ ] Moderate (supporting content sections)
- [ ] Dense/utility (high-frequency expert use: dashboards, tables, settings)

---

**Once filled out**, this feeds into `component-spec-template.md` for
any new components this page needs, and the layout itself gets checked
against `08-visual-hierarchy`'s squint test once built.
