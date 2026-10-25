# Skill 02 — Design Tokens — §2 Philosophy and §3 Mental Models

## 2. Philosophy

**A token system is a contract, not a suggestion.** The value of `spacing-4`
being exactly `16px` everywhere, forever, is that a developer never has to
wonder "is this the right gap" — they just reach for the token that matches
the semantic role (tight, default, section) and the system stays coherent
without anyone policing it by hand.

**Small and closed beats large and flexible.** A palette of 6 hues × 11
steps and a spacing scale of 12 values is not a limitation — it's what
makes the product look designed instead of assembled. Every additional
"just this once" value is a small tear in the system that compounds.

**Semantic names outlive literal ones.** `color-danger` survives a rebrand
that changes red to a different red. `color-red-600` does not. Tokens
should almost always be referenced by role (`text-primary`,
`surface-raised`, `spacing-section`), with the literal scale (`red-600`,
`spacing-6`) as an implementation detail one layer down.

**Tokens should be derivable from the register, not arbitrary.** The type
scale ratio, the spacing base unit, the shadow intensity — each should
trace back to the emotional register set in `design-philosophy` (Section 3
of that skill). A "quiet, premium, clinical" product uses a tighter type
scale, more restrained shadows, and higher whitespace-to-content ratio than
a "loud, playful, accessible" one. Tokens encode that decision once so it
doesn't have to be re-litigated on every screen.

---

## 3. Mental Models

**Two Layers: Primitive → Semantic.** Primitive tokens are the raw scale
(`gray-50` … `gray-950`, `spacing-1` … `spacing-16`, `4px` … `128px`).
Semantic tokens are named by role and point at a primitive
(`surface-default: gray-50`, `text-muted: gray-500`,
`spacing-card-padding: spacing-4`). Components and code should reference
semantic tokens almost exclusively. Primitives are the vocabulary; semantics
are the sentences. This is how a dark-mode or rebrand swap becomes "repoint
12 semantic tokens" instead of "grep the whole codebase for hex values."

**The 4/8pt Grid.** Spacing and sizing values are multiples of a base unit
(4px is the most common; 8px for products with a chunkier, more spacious
register). This isn't superstition — it keeps every gap in the product
mutually compatible so nothing ever looks "almost aligned."

**Type Scale as a Ratio, not a List.** Font sizes aren't chosen
individually — they're generated from a base size and a ratio (1.25, 1.333,
1.5, etc.) so the relationship between any two sizes in the UI is always
proportionally consistent, which is what makes hierarchy feel intentional
rather than arbitrary.

**Elevation as Meaning, not Decoration.** Shadow/elevation tokens encode
z-axis meaning — "this is above the page," "this is above that" — not
"this looks nice." A shadow that doesn't correspond to a real stacking
relationship is noise per `design-philosophy` §8.

**Tokens are a Budget.** Same idea as the Attention Budget in
`design-philosophy` — a closed token set forces every decision through a
small number of "slots," which is what prevents visual sprawl as a team or
codebase grows.
