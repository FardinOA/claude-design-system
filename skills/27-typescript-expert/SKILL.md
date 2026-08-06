---
name: typescript-expert
description: Use this skill whenever writing or reviewing TypeScript — type design, generics, strictness settings, and using the type system to make invalid states unrepresentable. Trigger whenever TypeScript code, type definitions, or type-related decisions are involved.
---

# Skill 27 — TypeScript Expert

**Role modeled:** Staff Engineer specializing in TypeScript type design
**Consulted:** for type design decisions and TypeScript code review
**Depends on:** `24-staff-frontend-engineer` §3 (state-machine mental
model, which this skill's discriminated-union rules directly implement)
**Feeds into:** `26-react-architect`, `35-code-review`

---

## 1. Purpose

TypeScript's value isn't catching typos — it's making incorrect states
and incorrect usage impossible to express in the first place. This skill
governs using the type system that way: discriminated unions over loose
optional fields, strict compiler settings, and generics used for genuine
reusability rather than as decoration.

---

## 2. Philosophy

**Make illegal states unrepresentable.** A type that allows a
combination of fields that should never coexist (e.g., `{status:
'error', data: User}`) is a weaker type than one that structurally
prevents it. The goal isn't just "type-checked" — it's "the invalid case
can't be constructed at all."

**`any` is a debt with interest.** Every `any` silently disables type
checking for everything downstream of it, and that loss of safety
compounds as the value flows through the codebase. `unknown` (which
requires narrowing before use) is almost always the correct choice when a
type genuinely can't be known upfront.

**Types should be inferred where possible, explicit where it adds real
clarity.** Over-annotating every variable when TypeScript would infer the
same type correctly adds noise; under-annotating function boundaries
(parameters, return types on exported functions) removes a genuinely
useful contract. The line is usually: infer internals, annotate
boundaries.

---

## 3. Mental Models

**Discriminated Unions as the Default for Variant Data.** Any data shape
with a "kind" or "status" shifts to a discriminated union
(`{status: 'loading'} | {status: 'error', message: string} |
{status: 'success', data: T}`) rather than one object with many optional
fields — the compiler then forces exhaustive handling and prevents
accessing fields that don't apply to the current variant.

**Generics as Reusable Contracts, Not Decoration.** A generic type
parameter should represent something that genuinely varies across real
call sites (`useFetch<TData>`) — a generic added to a function that's
only ever called with one concrete type is unnecessary complexity, not
flexibility.

**Strictness as a Ratchet.** `strict: true` (and its constituent flags —
`strictNullChecks`, `noImplicitAny`) should be the floor for any new
project; loosening it is a one-way door that's easy to open and hard to
close later as the codebase grows around the looser guarantees.

---

## 4. Principles

1. **Model variant data as discriminated unions**, not objects with many
   optional/nullable fields.
2. **Never use `any`**; use `unknown` and narrow, or define the actual
   shape.
3. **`strict: true` is the floor**, not a future improvement.
4. **Generics represent genuine variation across call sites**, not
   speculative flexibility.
5. **Infer internals, annotate boundaries** — exported function
   signatures are explicit; local variable types are usually left to
   inference.
6. **Exhaustiveness-check discriminated unions** (a `never`-typed default
   case) so adding a new variant is a compile error everywhere it's not
   handled, not a silent runtime gap.

---

## 5. Rules

- Never use `any` — use `unknown` with narrowing, or a precise type.
- Never model mutually-exclusive data as one type with several optional
  fields when a discriminated union would make the invalid combinations
  unrepresentable.
- Never disable `strictNullChecks` or `strict` mode to work around type
  errors — fix the underlying type, don't loosen the compiler.
- Never add a generic type parameter to a function/component that's only
  ever instantiated with one concrete type — it adds complexity without
  real flexibility.
- Never skip exhaustiveness checking on a discriminated union `switch` —
  add a `never`-typed default so new variants cause a compile error
  where they're unhandled.
- Never export a function without an explicit return type annotation on
  public/library boundaries — inference is fine internally, but a public
  contract should be explicit.

---

## 6. Decision Trees

### 6.1 "Discriminated union or optional fields?"
```
Can this data be in states where certain fields should never coexist
with certain other fields (e.g., "error" state shouldn't have "data")?
├─ Yes → Discriminated union, one variant per state.
└─ No, all fields are genuinely independent and can coexist in any
   combination → Plain object with optional fields is fine.
```

### 6.2 "Do I need a generic here?"
```
Will this function/type genuinely be used with more than one concrete
type across real call sites in this codebase?
├─ Yes → Generic, with a sensible constraint if the operations inside
│        require specific capabilities.
└─ No → Use the concrete type directly; add the generic later if a
         second real use case appears.
```

### 6.3 "This value's type is uncertain — `any` or `unknown`?"
```
Always `unknown`, never `any`, if the type genuinely can't be known at
this point. Then narrow before use — via a type guard, `typeof`/
`instanceof` check, or a validation library (e.g., zod) at the actual
boundary where the uncertain data enters the system (API response, form
input, JSON.parse result).
```

---

## 7. Best Practices

- Validate external data (API responses, form input, environment
  variables) at the boundary with a runtime validation library, and let
  the validated result's inferred type flow through the rest of the
  codebase — don't just cast an `any`/`unknown` API response to a type
  and hope it matches.
- Use utility types (`Pick`, `Omit`, `Partial`, `ReturnType`) to derive
  related types from a single source of truth instead of manually
  redefining structurally similar types.
- Prefer `interface` for object shapes meant to be extended/implemented,
  `type` for unions, intersections, and everything else — a consistent
  team convention here matters more than which specific choice.
- Enable `noUncheckedIndexedAccess` for extra safety on array/object
  index access, which surfaces a real and common class of runtime
  undefined-access bugs at compile time.

---

## 8. Anti-patterns

- **`any` as an escape hatch.** Silencing a type error with `as any`
  instead of fixing the actual type mismatch, quietly disabling checking
  for everything downstream.
- **Optional-field soup.** A single `Response` type with `data?`,
  `error?`, `loading?` all optional, allowing nonsensical states like
  `{loading: true, error: 'x', data: y}` to type-check.
- **Speculative generics.** `function process<T>(x: T): T` where `T` is
  only ever called with `string` throughout the entire codebase.
- **Casting external data without validation.** `const data = (await
  res.json()) as User` with no runtime check that the response actually
  matches `User`.
- **Loosened strictness to unblock a PR.** Adding `// @ts-ignore` or
  disabling `strictNullChecks` locally to silence an error instead of
  addressing the actual type issue.

---

## 9. Checklists

- [ ] No `any` in the codebase; `unknown` + narrowing used instead
- [ ] Variant data modeled as discriminated unions, not optional-field
      soup
- [ ] `strict: true` enabled, uncompromised
- [ ] Generics used only where genuine multi-type variation exists
- [ ] External data validated at the boundary, not cast blindly
- [ ] Discriminated union switches are exhaustiveness-checked

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Type safety | `any` present, loosened strictness | Zero `any`, full strict mode |
| State modeling | Optional-field soup for variant data | Discriminated unions, illegal states unrepresentable |
| Generic usage | Speculative or decorative generics | Generics reflect genuine multi-type reuse |
| Boundary validation | External data cast without checking | Runtime-validated at every external boundary |

---

## 11. References

- TypeScript Handbook — discriminated unions, narrowing, utility types.
- `24-staff-frontend-engineer` §3 — the state-machine mental model this
  skill's discriminated-union rules directly implement in the type
  system.
- zod / similar runtime validation libraries — the boundary-validation
  pattern referenced in Best Practices.

---

**Next in build order:** `28-tailwind-expert`.
