# Prompt: Accessibility Quick Check

A single-shot spot-check pulling `30-accessibility-specialist`'s three
core tests into one pass. Use this continuously during a build, not
only at final review — accessibility issues found late usually require
re-architecting markup that should have been semantic from the start.

---

**Prompt to use:**

> Run a quick accessibility check on [this flow/component]:
>
> 1. **Keyboard-only test**: mentally unplug the mouse. Can the full
>    flow be completed using only Tab, Shift+Tab, Enter, Space, and
>    Arrow keys? Flag anything unreachable, and confirm every focusable
>    element has a visible (non-default-removed) focus indicator.
> 2. **Screen-reader announcement test**: for each interactive element,
>    what would a screen reader actually announce? Flag anything that
>    would announce as just "button" or "link" with no meaningful label
>    — especially icon-only controls.
> 3. **Non-color-signal check**: find every place state/meaning is
>    communicated (error, success, active, disabled). For each, confirm
>    there's a signal beyond color alone (icon, text, shape, pattern) —
>    per `color-system` §5 / `accessibility-specialist` §6.3.
> 4. **Contrast check**: spot-check text/background pairs against WCAG
>    AA (4.5:1 normal text, 3:1 large text/UI components).
>
> Report each failure as: element, which of the four checks it failed,
> and the specific fix (e.g. "add `aria-label`," "add a text/icon
> alongside the color change," not just "improve accessibility").
