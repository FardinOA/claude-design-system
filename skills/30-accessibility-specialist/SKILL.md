---
name: accessibility-specialist
description: Use this skill for every UI or front-end task, as a non-negotiable gate applied alongside — not after — layout, typography, color, components, and motion work. Governs WCAG AA compliance, keyboard navigation, ARIA usage, visible focus states, minimum touch targets, semantic HTML, non-color indicators, reduced motion, and screen reader support. Trigger on any request to build, style, or review a UI, page, component, or design system — even if the user doesn't mention accessibility explicitly, since it is a requirement of shipping, not an optional add-on. Never treat accessibility as a final pass; it is checked at every step, not bolted on at the end.
---

# Skill 30 — Accessibility Specialist

**Role modeled:** Accessibility Specialist
**Consulted:** continuously, alongside every design and engineering
skill — not as a separate final pass
**Depends on:** applies across `04`, `05`, `07`, `09`, `12`, `17`, `19`
**Feeds into:** `34-design-review`, `35-code-review`, `37-ux-review`

---

## 1. Purpose

Accessibility is not a checklist run at the end — it's a set of
constraints that shape design and code decisions from the start, the same
way performance and security do. This skill sets the concrete, testable
bar (WCAG 2.1/2.2 AA as the floor) and the specific rules that satisfy
it in practice.

---

## 2. Philosophy

**Accessibility is a correctness requirement, not a nice-to-have.** A
button a keyboard user can't reach, or a state only communicated by
color, isn't "less polished" — it's broken for a real subset of users the
same way a crashing bug is broken for everyone. It should be triaged with
the same seriousness.

**Semantic HTML is accessibility's cheapest, most powerful tool.** A
native `<button>` gets keyboard interaction, focus behavior, and screen
reader semantics for free. A `<div onClick>` styled to look like a
button gets none of that and requires manually re-implementing all of
it — usually incompletely. Prefer the native element whenever one exists
for the job.

**Accessibility work benefits everyone, not just assistive-technology
users.** Captions help in loud environments. High contrast helps in
bright sunlight. Clear focus states help power users who navigate by
keyboard for speed, not just necessity. This isn't a niche feature —
it's robustness.

---

## 3. Mental Models

**POUR: Perceivable, Operable, Understandable, Robust.** WCAG's four
principles, each with concrete testable criteria — Perceivable (can it be
seen/heard, e.g., alt text, captions, contrast), Operable (can it be
used without a mouse, e.g., keyboard nav, no seizure-inducing motion),
Understandable (is it predictable and clear, e.g., consistent
navigation, clear error messages), Robust (does it work across assistive
technologies, e.g., valid semantic markup).

**The Keyboard-Only Test.** Unplug the mouse (mentally or literally) and
try to complete the core flow using only Tab, Shift+Tab, Enter, Space,
and Arrow keys. Anything unreachable or with no visible focus indicator
at any point is a hard failure.

**The Screen-Reader Announcement Test.** What would a screen reader
actually announce at this element — is it meaningful ("Delete project,
button") or is it noise/silence (an unlabeled icon button announced only
as "button")? Every interactive element needs to pass this test.

---

## 4. Principles

1. **WCAG 2.1/2.2 AA is the floor**, checked throughout the build, not
   audited only at the end.
2. **Semantic HTML first** — use the native element with built-in
   accessibility before reaching for ARIA to patch a non-semantic one.
3. **Every interactive element is keyboard-operable** with a visible
   focus state.
4. **No information is conveyed by color alone** (`05-color-system`
   §5, applied here as an accessibility floor, not just a design
   preference).
5. **Every non-text element that conveys meaning has a text
   alternative** (alt text, aria-label, captions).
6. **Respect `prefers-reduced-motion`** for every non-trivial animation
   (`19-motion-principles` §5, enforced here as a hard requirement).

---

## 5. Rules

- Never use a `<div>`/`<span>` with a click handler where a native
  `<button>`, `<a>`, or form element would work — use the semantic
  element.
- Never remove focus outlines (`outline: none`) without providing an
  equally or more visible custom focus style.
- Never ship an icon-only interactive control without an accessible
  label (`aria-label` or visually-hidden text).
- Never convey state, error, or required information through color
  alone.
- Never build a custom interactive widget (dropdown, tabs, modal)
  without implementing its full expected keyboard interaction pattern
  (per WAI-ARIA Authoring Practices) — Escape closes, Arrow keys
  navigate options, Tab moves focus predictably.
- Never trap keyboard focus outside of an intentional focus trap (e.g., a
  modal) — and every intentional focus trap must be escapable via
  Escape and must return focus to the triggering element on close.
- Never let text/background color combinations fall below WCAG AA
  contrast ratios (4.5:1 for normal text, 3:1 for large text/UI
  components).

---

## 6. Decision Trees

### 6.1 "Native element or ARIA-patched div?"
```
Does a native HTML element exist for this interaction (button, a,
select, input, dialog)?
├─ Yes → Use it. It comes with built-in keyboard/focus/screen-reader
│        behavior.
└─ No, this is a genuinely custom widget (e.g., a combobox, a custom
   slider) → Build with full ARIA role/state/keyboard support per the
   WAI-ARIA Authoring Practices pattern for that widget type.
```

### 6.2 "Does this need an accessible label?"
```
Is the element's purpose clear from its visible text content alone?
├─ Yes → No additional label needed.
└─ No (icon-only, ambiguous visual-only content) → Add aria-label or
   visually-hidden text stating the action/purpose clearly
   (07-iconography §6.1).
```

### 6.3 "Is this color-only, or does it have a backup signal?"
```
Is state/meaning conveyed only through a color change (border color,
text color, background)?
├─ Yes, only color → Add a second signal: icon, text label, pattern, or
   shape change.
└─ Already has a non-color signal → Compliant.
```

---

## 7. Best Practices

- Run automated accessibility checks (axe, Lighthouse accessibility
  audit) as part of the build/CI process, not as a manual one-time
  check.
- Test the actual keyboard-only flow and a screen reader (VoiceOver,
  NVDA) on any new significant flow before considering it done, not just
  automated tooling — automated checks catch roughly a third of real
  issues.
- Use a visually-hidden utility class (`sr-only`) for text that should be
  announced to screen readers but not visually displayed, rather than
  `display: none` (which hides it from screen readers too).
- Design focus order to match visual/logical order — if the DOM order
  and visual order diverge (e.g., via CSS `order` or grid placement),
  verify Tab order still makes sense.
- Provide skip-navigation links for pages with substantial repeated
  navigation, so keyboard users can bypass it to reach main content.

---

## 8. Anti-patterns

- **Div soup interactivity.** Clickable `<div>`s throughout the UI with
  no keyboard support, no focus state, no semantic role — invisible to
  both keyboard and screen reader users.
- **Removed focus outlines with no replacement.** `outline: none` in a
  global reset with no custom focus style added back — makes the entire
  product unusable via keyboard navigation.
- **Color-only error/state signaling.** A form field that only turns red
  on error, discussed in `05-color-system` §8, repeated here as a hard
  accessibility failure, not just a design weakness.
- **Unescapable focus traps.** A modal that traps focus but has no
  Escape handler and no way to return focus to what triggered it.
- **Alt-text neglect.** Meaningful images with empty or missing alt
  text, or decorative images with verbose, noisy alt text that should
  have been empty (`alt=""`) instead.
- **Accessibility as a final QA pass.** Building an entire feature, then
  attempting to "add accessibility" at the end — most real fixes at that
  stage require re-architecting markup that should have been semantic
  from the start.

---

## 9. Checklists

- [ ] Full flow completable via keyboard only, with visible focus at
      every step
- [ ] Native semantic elements used wherever available
- [ ] Every icon-only control has an accessible label
- [ ] No information conveyed by color alone anywhere in the flow
- [ ] Custom widgets follow WAI-ARIA Authoring Practices keyboard
      patterns
- [ ] All text/background pairs meet WCAG AA contrast minimums
- [ ] `prefers-reduced-motion` respected for all non-trivial animation
- [ ] Automated (axe/Lighthouse) AND manual keyboard/screen-reader
      testing both performed

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Keyboard operability | Elements unreachable/unusable via keyboard | Full flow keyboard-operable with visible focus |
| Semantic correctness | Div-based fake interactivity | Native elements used, ARIA only where genuinely needed |
| Non-color signaling | State conveyed by color alone | Every state has a non-color backup signal |
| Testing rigor | Automated tooling only, or none at all | Both automated and manual (keyboard/screen reader) tested |

---

## 11. References

- WCAG 2.1/2.2 official success criteria (AA level) — the compliance
  floor this skill enforces.
- WAI-ARIA Authoring Practices Guide (APG) — canonical keyboard/ARIA
  patterns for custom widgets.
- `05-color-system` §5 — the non-color-signal rule this skill enforces
  as a hard accessibility requirement.


**Imported knowledge layer** (advisory — CLAUDE.md §1.5, §7):

- `references/knowledge/ux/ux-guidelines.md` — 119 issue-keyed defects
  with Do/Don't and code, 20 of them in the Accessibility category and
  more scattered through Forms, Touch, Animation, and Responsive. Use it
  as a symptom lookup while auditing, not as a substitute for this
  skill's checks. Advisory per CLAUDE.md §7 tier 5 — but its `Critical`
  and `High` entries sit in §3's "Usability & accessibility" tier and
  are therefore blocking, the same as this skill's own findings.
- `references/knowledge/icons/icon-usage.md` — the
  decorative/meaningful/interactive role taxonomy that decides an
  icon's labeling treatment. Role is a property of the *usage*, not the
  glyph; the same magnifier is decorative beside the word "Search" and
  interactive alone in a button.

---

**Next in build order:** `31-security-review`.
