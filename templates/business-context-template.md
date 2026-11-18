# Business Context Template

Fill this out at the end of the Product Intelligence chain (after
`41-product-strategist`, and `42-ux-researcher` if the audience section
below needs it) and before `product-spec-template.md`. Positioning and
success metrics already exist in prose once `product-strategist` §10's
checklist is complete — this document is that same information made
structured and checkable, plus two things prose usually loses:
constraints and invariants.

Keep the filled-out version with the project. It's the thing every
downstream skill's "traceability" checks are actually checking against —
"does this design decision trace back to strategy" only has a real
answer if strategy is written down somewhere specific.

**Product:** <!-- the product's name, as the user gives it -->
**Brief key:** <!-- validators/output-ledger.sh key "<the brief, verbatim>" -->

The two lines above key this project in the Output Ledger
(`63-design-territories` §5.5 step 5): the record of what this framework
has already produced for the same brief or product. Compute the key from
the brief exactly as the user wrote it, not a paraphrase.

---

## 0. Provenance — read before filling anything in

Every factual claim in this document carries one tag, on its line or on
the heading above it:

| Tag | Meaning |
|---|---|
| `[supplied]` | The user or the brief said it. |
| `[source: <path or url>]` | Something this session actually read — a file, a page, a dataset. |
| `[assumed]` | This session's inference. A hypothesis, not a finding. |
| `[unknown]` | Asked; no answer available. |

An untagged claim reads as `[assumed]`. Every `[assumed]` claim is also
listed in §6 with what would verify it. **An `[assumed]` claim can never
be cited in `design-dna.md`'s Evidence Binding table** —
`validators/specificity-scan.sh` rejects the citation, and
`validators/provenance-scan.sh` reports untagged claims when this file is
written. This is the step upstream of Evidence Binding where an invented
fact would otherwise become citable: a session given a three-sentence
brief can fill every row below with confident, specific, plausible
prose, and nothing downstream can tell that prose from research. The
tag can.

If the brief gives you nothing for a row, write the question, tag it
`[unknown]`, and leave it — a blank row the user can answer is worth
more than a filled row they have to catch.

---

## 1. Goals

Per `41-product-strategist` §10 — restate the already-decided positioning
and metrics here in structured form. Don't re-decide them; if they
aren't decided yet, go fill out `product-strategist` first.

**Primary goal** (the one metric that, if it moved, would mean this
worked):

<!-- e.g. "40% of signups complete onboarding within 24 hours" — specific
and measurable, not aspirational. -->

**Secondary goals:**

| Goal | Metric | Why it's secondary, not primary |
|---|---|---|
| | | |

**Economic mechanism** — how does moving the primary goal actually turn
into money for this business? Not "this will feel more premium" — the
specific path: which number changes, and what that number is worth.
See `business/business-context.md`'s Economic Mechanism section for
how to state this well and common ways to get it wrong.

<!-- e.g. "A 5% lift in demo-to-close on our $60k average enterprise
deal, at ~40 demos/quarter, is ~$120k/quarter in pipeline — the
redesigned demo-request flow only has to move that number, not look
better." -->

## 2. Constraints

Things the design and build are bound by — not preferences, facts. Leave
a row blank (don't delete it) if genuinely not applicable, so it's clear
the question was asked, not skipped.

| Constraint type | Specifics |
|---|---|
| Regulated claims | <!-- e.g. no medical claims, no guaranteed-return language --> |
| Pricing rules | <!-- e.g. price must match the billing system exactly, no "starting at" without a real minimum --> |
| Roles & permissions | <!-- e.g. admins can X, members cannot --> |
| Supported regions / locales | <!-- e.g. US + EU only at launch --> |
| Technical / platform limitations | <!-- e.g. must run inside an existing iframe host, no third-party cookies --> |
| Existing brand and visual assets | <!-- logo, colors already in use, printed materials, signage, photography of the real service or its customers. Ask even when the brief is silent: these are what decide canvas, accent and type. Without them those dimensions stay "open" in design-dna.md's Surface Fingerprint, and open is where the framework's own default re-enters --> |

## 3. Invariants

Things later design or engineering work must never change, regardless of
how reasonable a specific improvement looks in isolation. This is the
list `product-spec-template.md` §5's SPEC CONFLICT protocol checks
against — a change that would violate one of these is a conflict to
surface, not a decision to make quietly.

| Invariant | Why it's non-negotiable |
|---|---|
| e.g. "Pricing must never be visually ambiguous" | |
| e.g. "Destructive actions require explicit confirmation" | |
| e.g. "Checkout cannot depend on animation completion" | |

## 4. Who this explicitly excludes

Per `41-product-strategist` §5 (audience-as-everyone is an anti-pattern)
— restate who this is NOT for here, since it's as load-bearing as the
constraints above and easy to lose once positioning gets compressed into
a one-liner elsewhere.

<!-- e.g. "Not for teams larger than 50 — the product intentionally
doesn't have the admin/permissions depth that would need." -->

## 5. Owner / last reviewed

| Field | Value |
|---|---|
| Owner | |
| Last reviewed | |

## 6. Assumptions Register

Every `[assumed]` claim above, restated as the question it actually is,
with what would settle it. This is where the user contests what the
session guessed — and the list a research skill hands back when it had
no data to research.

| Assumed claim (section) | What would verify it | Status |
|---|---|---|
| | | Open / Confirmed → `[supplied]` / Dropped |

---

**Once filled out**, this feeds directly into `product-spec-template.md`
§1 (frozen inputs) and is the reference point for every downstream
skill's traceability check, not just design ones — `31-security-review`
and `36-product-review` check against §2 and §3 above specifically.
