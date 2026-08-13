# Prompt: Token Leak Audit

A single-shot grep-based sweep for raw-value leaks, per
`02-design-tokens` §8's audit guidance. Run this before any design
review — it's mechanical and catches a large class of "not actually
following the token system" issues in seconds.

**Deterministic checks 1–3 below now also exist as an executable:**
`validators/token-scan.sh [target-dir]`. Run the script for the
grep sweep itself (it exits 1 if it finds anything, 0 if clean, so it's
usable as a gate, not just a report) and use this prompt for the
judgment layer the script deliberately doesn't automate — check 4,
deciding per hit whether an existing token already covers it or a new
one should be proposed. Keep using this prompt standalone in contexts
without shell access (e.g. reviewing a pasted diff).

---

**Prompt to use:**

> Audit this codebase for design-token leaks — values that bypass the
> token system defined in `02-design-tokens` §5:
>
> 1. Grep for arbitrary Tailwind bracket values: `\[#` (raw hex),
>    `\[\d+px\]` (raw px), and similar bracket-value patterns. Each hit
>    is a token-system leak per `design-tokens` §9.
> 2. Grep for raw hex codes (`#[0-9a-fA-F]{3,6}`) and raw `px` values in
>    inline styles or CSS, outside the token definition file itself.
> 3. Grep for direct primitive color references in component code
>    (e.g. `gray-500`, `brand-600`) instead of semantic tokens
>    (`text-secondary`, `action-primary`) — primitives should only be
>    referenced when *defining* a semantic token, never in component
>    code directly (`design-tokens` §7.2).
> 4. For each hit, report the file:line and whether an existing token
>    already covers the value (→ should-fix, swap it in) or whether this
>    is a genuinely new, recurring need (→ propose a new token per
>    `design-tokens` §7.1, don't just inline it).
>
> Report as a flat list, grouped by leak type, with a count per type so
> the scale of drift is visible at a glance.
