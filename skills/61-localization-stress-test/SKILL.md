---
name: localization-stress-test
description: Use this skill whenever a product declares support for more than one language, region, or reading direction — before calling any surface done. Governs text-expansion resilience, real RTL rendering (not a blanket CSS flip), locale-aware date/currency/number formatting, correct pluralization, and graceful missing-translation fallback. Trigger on requests like "add a language," "support RTL," "translate this," "is this ready for international users," or whenever `business-context-template.md` §2 lists more than one supported region/locale — even if the user doesn't name this skill directly. Never answer "does this support RTL" by reading the code; render real bidi content and check.
---

# Skill 61 — Localization Stress Test

This `SKILL.md` holds the judgment calls (when this runs, what
severity a failure gets, how it composes with `13-responsive-design`
and `30-accessibility-specialist`). Seven satellite files hold the
per-topic depth:

| File | Covers |
|---|---|
| `text-expansion.md` | The Pseudo-Localization Test, the Longest-String Budget, per-element expansion handling |
| `rtl.md` | The Mirror Line, real bidi rendering, reading-order vs. screen-reader order |
| `typography.md` | Font fallback for non-Latin scripts, line-height/reading-width under translated text |
| `numbers.md` | Locale-aware number formatting, digit grouping, decimal separators |
| `dates.md` | Locale-aware date/time formatting, calendar systems, relative-time phrasing |
| `currencies.md` | Currency symbol placement, code vs. symbol, locale-aware formatting |
| `layout-stress.md` | Combined worst-case testing — long words + RTL + large numbers together, not each in isolation |

**Role modeled:** Localization/Internationalization QA engineer
**Consulted:** alongside `13-responsive-design` and
`30-accessibility-specialist`, whenever a product's
`business-context.md` §2 declares more than one supported region or
locale, or the task explicitly mentions translation/RTL/international
users — before `/aesthetic-gate` signs off
**Depends on:** `13-responsive-design` (the base-locale layout must
already reflow correctly before stress-testing translated content on
top of it), `04-typography` (line-height and reading-width rules this
skill's expansion checks are measured against)
**Feeds into:** `/aesthetic-gate` §7's Localization Stress Test
subsection, `30-accessibility-specialist` (RTL reading order intersects
with screen-reader traversal order)

---

## 1. Purpose

A layout that's only ever been tested with the source-language text
looks finished and isn't — the first real translation reveals
truncation, overflow, mirrored icons that shouldn't be mirrored, and
formatting that assumes the source locale's rules. This skill's job is
to force that failure to surface before ship, using real (or credibly
simulated) translated content in the actual layout, not a code-reading
guess about whether i18n "should" work.

---

## 2. Philosophy

**Untested localization is unlocalized.** Claiming RTL or multi-language
support without ever rendering real translated content in that layout
is the same failure mode as claiming accessibility without ever running
a screen reader — asserted, not verified. This skill exists to make the
verification actually happen.

**Expansion is the default assumption, not the edge case.** German,
Finnish, and Russian routinely run 30–50% longer than the equivalent
English string. A button, tab, or badge sized to fit English text
exactly is a component that will break the first time it's used for
the audience it claims to support.

**RTL is a mirror line, not a blanket flip.** Reading direction and
layout flow mirror in RTL. Numerals, media playback controls, brand
marks, and most charts' time axis do not — they're fixed real-world
conventions, not text. Treating `direction: rtl` as "flip everything"
produces a product that looks RTL-aware and behaves wrong.

---

## 3. Mental Models

**The Pseudo-Localization Test.** Before real translations exist, wrap
every UI string in brackets and pad it with extra characters and
accented text (`"Save changes"` → `"[Śävé çhāñgêš !!]"`) to simulate
both expansion and non-ASCII rendering cheaply. This catches hardcoded
widths, silent truncation, and font-fallback gaps early, without
waiting on a translation pipeline.

**The Mirror Line.** For every icon or directional element, ask: does
this encode *reading direction* (an arrow implying next/back, text
alignment, layout flow)? If yes, it mirrors in RTL. Does it instead
represent a *fixed real-world convention* (a play button, a clock face,
a numeral, a logo)? If yes, it does not mirror, regardless of container
direction.

**The Longest-String Budget.** Every string-bound UI element (button,
tab, nav item, table header, badge) is designed for the longest
realistic translation across the product's declared locales — not for
the length of whichever string was written first.

---

## 4. Principles

1. **Verification means rendering, not reading.** i18n/RTL support is
   checked by putting real or pseudo-localized content in the actual
   layout, never by inspecting source code or reasoning about it in the
   abstract.
2. **Text expansion is assumed for every string-bound element** unless
   a fixed width is a deliberate, documented decision (e.g. a numeral
   badge).
3. **RTL correctness is verified per-element against the Mirror Line**,
   not asserted from a single global `direction: rtl` smoke test.
4. **Dates, currency, numbers, and plurals are formatted per-locale**
   using locale-aware platform APIs, never assumed to follow the source
   locale's rules or hand-rolled with string concatenation.
5. **A missing translation degrades visibly to a defined fallback
   locale** — a raw i18n key or blank string reaching a user is always a
   bug, never an acceptable edge case.

---

## 5. Rules

- Never ship a "supports RTL" claim without rendering a real RTL locale
  (Arabic or Hebrew) end to end in the actual UI.
- Never test layout with only the source-language string length;
  pseudo-localize (§3) before real translations exist, and test again
  with real translations once they do.
- Never let a translated string overflow, truncate silently, or force
  unintended horizontal scroll without a deliberate handling decision
  already made for it (wrap, ellipsis + full text on hover/tap,
  responsive type scale) — the same discipline `13-responsive-design`
  requires for viewport width, applied to string length.
- Never mirror an element that fails the Mirror Line test (§3) — media
  controls, brand marks, numerals — just because the container flipped
  to RTL.
- Never hardcode a two-way singular/plural branch
  (`count === 1 ? "item" : "items"`) for a product supporting locales
  with more plural categories (Arabic has six; Polish and Russian have
  more than two) — use the locale's actual CLDR plural rule set.
- Never let a missing translation render as a raw key
  (`nav.settings.title`) or an empty string — always fall back to a
  defined, visible default locale.

---

## 6. Decision Trees

### 6.1 "Does this task need a localization stress pass?"
```
Does business-context.md §2 declare more than one supported region/
locale, or does the request explicitly mention translation/RTL/
international users?
├─ Yes → run this skill's checklist (§10) before the surface is
│  called done, alongside /aesthetic-gate §7's Localization Stress Test
└─ No, single-locale only → skip, but record it as a stated decision
   in business-context.md §2 — not a silent gap nobody chose
```

### 6.2 "Should this element mirror in RTL?"
```
Does the element encode a reading-direction concept (text flow, a
next/back arrow, alignment)?
├─ Yes → mirror it
└─ No — does it represent a fixed real-world convention (play/pause
   icon, clock face, numeral, brand logo, most chart time axes)?
   ├─ Yes → do not mirror it
   └─ Uncertain → check how a shipped RTL product in the same category
      handles it before deciding
```

---

## 7. Best Practices

- Pseudo-localize early (§3), before real translations exist — it's
  free to run and catches structural bugs a translation pipeline would
  otherwise surface much later and more expensively.
- Stress-test with at least one genuinely long-word language (German)
  and one non-Latin, bidirectional language (Arabic or Hebrew) — they
  catch different bug classes, and passing only with, say, French or
  Spanish proves much less than either.
- Use the longest realistic string per element, not one arbitrary
  sample translation, when checking layout resilience.
- Format dates, currency, and numbers with locale-aware platform APIs
  (`Intl.DateTimeFormat`, `Intl.NumberFormat`, `Intl.PluralRules` in
  JS, or the equivalent on other platforms) — never hand-rolled string
  concatenation.
- Verify plural handling against the real CLDR plural category count
  for at least one locale with more than two forms, not just English's
  one/other split.

---

## 8. Anti-patterns

- **English-only stress testing.** Layout only ever verified with
  source-language string lengths.
- **Blanket RTL flip.** `direction: rtl` applied globally with no
  per-element audit against the Mirror Line (§3) — media controls and
  logos end up mirrored along with everything else.
- **Raw key leakage.** A missing translation surfaces as
  `checkout.cta.label` or a blank string instead of a defined fallback.
- **Hardcoded plural ternary.** `count === 1 ? "item" : "items"` used
  for a product supporting a locale with more than two plural forms.
- **Asked, not rendered.** "Does this support RTL?" answered by reading
  the component code instead of rendering real bidirectional content
  and checking it.
- **Fixed-width string containers.** A button or badge sized exactly to
  the English string, with no accommodation for the 30–50% expansion
  most other languages require.

---

## 9. Examples

**Fails (fixed width, no expansion handling):**
```css
.save-button { width: 88px; white-space: nowrap; }
```
`"Save"` fits. `"Änderungen speichern"` (German) truncates or overflows
silently — no wrap, no ellipsis, no resize.

**Passes (content-driven width, deliberate overflow handling):**
```css
.save-button {
  min-width: 88px;
  padding-inline: var(--space-4);
  white-space: normal;
  text-wrap: balance;
}
```
The button grows with its content up to a sane max, and long
translations wrap instead of silently breaking the layout.

**Fails (hardcoded plural branch):**
```js
`${count} ${count === 1 ? "item" : "items"}`
```

**Passes (locale-aware plural rule):**
```js
const rule = new Intl.PluralRules(locale).select(count);
// rule is one of: "zero" | "one" | "two" | "few" | "many" | "other"
messages[rule](count);
```

---

## 10. Checklists

- [ ] Pseudo-localized pass run across every string-bound element
      (buttons, tabs, nav, badges, table headers)
- [ ] At least one real long-word locale (e.g. German) rendered and
      checked for truncation/overflow
- [ ] Real RTL locale (Arabic or Hebrew) rendered end to end — not just
      `direction: rtl` applied
- [ ] Mirror-line audit done — icons/media controls verified against
      §3/§6.2, not mirrored by default
- [ ] Dates, currency, and numbers formatted with locale-aware APIs,
      verified per locale
- [ ] Plural forms verified against a locale with more than two CLDR
      plural categories
- [ ] Missing-translation fallback verified — no raw i18n key reachable
      in the rendered UI
- [ ] Locale support decision (including "single-locale only")
      recorded in `business-context.md` §2, not left implicit

---

## 11. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Expansion resilience | Layout truncates/overflows on 30%+ longer text | Every string-bound element handles the longest realistic translation |
| RTL correctness | Blanket direction flip, icons mirrored indiscriminately | Real bidi rendering verified; Mirror Line respected per element |
| Formatting | Hand-rolled date/currency/number strings | Locale-aware formatting APIs used and verified per locale |
| Pluralization | Hardcoded singular/plural ternary | Correct CLDR plural-category handling verified |
| Fallback behavior | Raw i18n keys or blank strings reachable | Defined, visible fallback locale; no raw key ever reaches a user |

---

## 12. References

- `13-responsive-design` — the layout-reflow discipline this skill's
  expansion checks build on, applied to string length instead of
  viewport width.
- `04-typography` — line-height and reading-width rules translated text
  is checked against.
- `30-accessibility-specialist` — RTL reading order and screen-reader
  traversal order intersect here; check both together.
- `templates/business-context-template.md` §2 — where supported
  regions/locales are declared, the trigger this skill's Decision Tree
  §6.1 checks against.
- Unicode CLDR Plural Rules, Unicode Bidirectional Algorithm (UAX #9) —
  the actual standards this skill's pluralization and RTL checks are
  grounded in.
