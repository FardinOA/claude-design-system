# Product Spec Template

Fill this out once the full Product Intelligence chain is done —
`41-product-strategist` → `42-ux-researcher` → `43-information-architect`
(if multi-page/multi-section) → `47-content-research` (if content-heavy)
→ `business-context-template.md`. This is the artifact that chain
produces. Per `CLAUDE.md` §1.2, once this is filled out it's a contract:
downstream design and engineering work is checked against it, not free
to quietly redefine it.

Keep the filled-out version with the project, next to
`business-context.md`. Update it only through §6 (Amendment Log) — never
by silently editing an earlier section once work has started against it.

---

## 1. Frozen inputs

Recap, don't re-derive — link back to the source documents rather than
re-typing them, so there's exactly one place each fact lives.

| Input | Source | Summary | Provenance |
|---|---|---|---|
| Positioning (one sentence) | `41-product-strategist` | | `[supplied]` / `[source: …]` / `[assumed]` |
| Primary persona(s) | `42-ux-researcher` | | |
| Primary goal / metric | `business-context.md` §1 | | |
| Constraints | `business-context.md` §2 | | |
| Invariants | `business-context.md` §3 | | |

Provenance follows `business-context-template.md` §0: a row whose
summary this session inferred rather than was told is `[assumed]`, goes
in §7 below, and cannot be cited as evidence downstream.

## 2. Scope

| In scope | Out of scope (this spec) |
|---|---|
| | |

Out-of-scope items aren't rejected ideas — they're explicitly deferred.
If one turns out to be required mid-build, that's a §6 amendment, not a
quiet addition.

## 3. Page / flow inventory

From `43-information-architect`'s sitemap, if that skill ran. One row
per page or flow — status makes clear what's actually locked vs. still
being decided, so nobody downstream treats an open question as settled
just because it's sitting in this table.

| Page / flow | Purpose | Primary user | Status |
|---|---|---|---|
| | | | Decided / Open question |

## 4. Decided vs. open

Two explicit lists. Anything not in "Decided" is fair game to ask about —
anything in "Decided" is not fair game to silently reinterpret.

**Decided:**
-

**Open questions** (need a user decision before design/build proceeds
past the point that depends on them):
-

## 5. SPEC CONFLICT protocol

When a downstream skill — design, engineering, or review — discovers
that what this spec says contradicts what the work actually needs (a
constraint that doesn't fit the real content, an invariant a requested
change would break, a page that doesn't match what got built), it does
not pick a side and continue. It stops and reports:

> **SPEC CONFLICT** — [section/row this contradicts] says X. [The
> specific thing encountered] requires Y. These conflict because
> [reason]. Which should win?

The user resolves it. The resolution gets appended to §6 below — it
never overwrites the original row silently, so the spec keeps a record
of what changed and why instead of just its current state.

## 6. Amendment Log

| Date | What changed | Why | Approved by |
|---|---|---|---|
| | | | |

## 7. Assumptions Register

Every `[assumed]` claim in this document, as a question with what
would settle it (same shape as `business-context.md` §6).

| Assumed claim (section) | What would verify it | Status |
|---|---|---|
| | | Open / Confirmed / Dropped |

---

**Once filled out**, every skill in the Foundation, Design, Motion, and
Engineering rows of `CLAUDE.md` §1 treats §2–§4 above as given. Review
skills (`36-product-review` especially) check the shipped result against
§1's frozen goal and §3's inventory directly.
