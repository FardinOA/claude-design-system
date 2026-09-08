# Observations: UI Flip

## Layout
Finding: Section order is objection-shaped: hero → trust row → single
testimonial → "Why UI Flip?" → "How it Works" → work examples → "Scope of
work" → pricing → FAQs → about → CTA.
Evidence: heading extraction in document order (with breakpoint variants
collapsed). Confidence: HIGH.

Finding: The hero subtree, including the `<h1>`, appears four times in
the DOM — one per Framer breakpoint variant.
Evidence: `Product & web design for SaaS, AI & Fintech` ×4 as `<h1>`;
`You shipped without a designer. Now it's costing you growth.` ×4 as
`<h2>`; the entire trust row and CTA repeated with them.
Evidence type: DOM-source evidence. Confidence: HIGH.

## Typography
Finding: Six named families ship — `Google Sans` (100 refs), `Poppins`
(24), `Manrope` (6), `Ubuntu Mono` (6), `Shantell Sans` (5), plus the
Framer `Inter` fallback chain. `Shantell Sans` is a handwriting face.
Evidence: `font-family` frequency extraction over the inlined CSS.
Evidence type: DOM-source evidence. Confidence: HIGH.

## Color
Finding: A cool near-black ground with a **green cast** —
`rgb(1, 24, 24)` (178 uses) and `rgba(1, 23, 23, 0)` (132) — rather than
a neutral black, plus a blue-grey mid `rgb(42, 46, 76)` and light
`rgb(199, 201, 209)` / `#A3A8BF` (487 uses combined).
Evidence: colour frequency extraction. Confidence: HIGH.

Finding: Three saturated accents coexist: `rgb(0, 153, 255)` (195),
`rgb(69, 229, 136)` green (83), `rgb(134, 13, 255)` violet (64). Note
that `rgb(0, 153, 255)` is also Framer's own default `#09f` (it appears
805 times on the platform-default-heavy `lakshya-sangwani-portfolio`
page in this library), so part of that count is likely platform default
rather than a design decision.
Evidence: colour frequency extraction across both Framer references.
Evidence type: DOM-source evidence + inference. Confidence: MEDIUM.

## Geometry
Finding: Not separable from Framer's generated per-node variables
(`--13r1icj: 0px`, `--1drhiar: 16px`) — the geometry is emitted with
opaque names and cannot be read as a system.
Evidence: the CSS custom-property extraction, which is entirely hashed.
Evidence type: Not observable this session. Confidence: HIGH.

## Surface
Finding: `perspective` 76 uses, `clip-path` 64, `mask-image` 21,
`backdrop-filter` 24, `will-change` 151 — a heavily transformed,
masked composition.
Evidence: fingerprint counts. Confidence: HIGH for the counts;
`Unknown` for what they produce.

## Imagery
Finding: The trust row is five **named individuals** — Jason Curry, Peter
Coppinger, Misha Sobolev, Eric Carlson, Sujan Patel — under "Trusted by
founders worldwide", rather than a company logo wall.
Evidence: document text. Confidence: HIGH.

## Motion
Finding: One `prefers-reduced-motion` reference in 1.81MB, alongside 151
`will-change`, 76 `perspective`, and 9 `rive` references.
Evidence: fingerprint counts.
Evidence type: DOM-source evidence. Confidence: MEDIUM.

## Hierarchy
Finding: The `<h2>` under the `<h1>` states the buyer's **current
failure**, not the offer — "You shipped without a designer. Now it's
costing you growth."
Evidence: h2 extraction. Confidence: HIGH.

Finding: The offer is framed against the alternative hire, naming both
costs of that alternative: "A founding designer takes that on — embedded
with your team, without the headcount and the equity."
Evidence: document text. Confidence: HIGH.

Finding: The value section argues in the buyer's own accounting terms —
"Invest in design that doesn't just look better - it works better. It
pays for itself. Better design means more signups, more retained users,
and less churn. That's not just design — that's profit and growth."
Evidence: document text under "Why UI Flip?". Confidence: HIGH.

Finding: The FAQ answers subscription-mechanics objections specific to
the model — "How does pausing subscription work?", "Will I lose my spot,
by pausing my subscription?", "Is there a limit to how many requests I
can have?", "Is there any design work you don't cover?".
Evidence: h3 extraction. Confidence: HIGH.

Finding: A single testimonial is quoted at length with the reviewer's
role and company (Sujan Patel, Co-Founder of Single Grain), with three
phrases emphasised inside the quote ("consistently delivered exceptional
results", "ensuring timely completion and maintaining open
communication").
Evidence: document text and its internal markup breaks.
Evidence type: DOM-source evidence. Confidence: HIGH.
