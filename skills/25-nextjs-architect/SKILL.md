---
name: nextjs-architect
description: Use this skill whenever building or reviewing a Next.js application — App Router structure, Server vs. Client Component boundaries, data fetching strategy, caching, and rendering mode selection. Trigger whenever Next.js, App Router, server actions, or framework-level routing/data decisions are involved.
---

# Skill 25 — Next.js Architect

**Role modeled:** Staff Engineer specializing in Next.js/App Router
architecture
**Consulted:** for Next.js-specific routing, data-fetching, and
rendering decisions
**Depends on:** `24-staff-frontend-engineer`
**Feeds into:** `29-performance-engineer`, `31-security-review`

---

## 1. Purpose

Next.js's App Router gives fine-grained control over what renders on the
server vs. client, when data is fetched, and how aggressively output is
cached — but that control only pays off if the boundaries are drawn
deliberately. This skill governs those framework-specific architecture
decisions.

---

## 2. Philosophy

**Server Components are the default; Client Components are an opt-in
cost.** Every component starts as a Server Component. Moving to the
client (`'use client'`) means shipping JavaScript to the browser, losing
direct server-side data access, and opting into hydration — a real cost
that should be paid only where interactivity actually requires it.

**Push the client boundary as far down the tree as possible.** Rather
than marking an entire page `'use client'` because one button needs
`onClick`, isolate that button (or the smallest interactive subtree) as
its own Client Component, and keep everything else — layout, static
content, data display — as Server Components around it.

**Fetch data where it's used, let the framework dedupe.** Next.js's
fetch caching/deduplication means colocating a `fetch` call directly in
the component that needs the data (even across multiple components
requesting the same URL) is usually simpler and just as efficient as
manually hoisting and prop-drilling data down — trust the framework's
request memoization rather than fighting it.

---

## 3. Mental Models

**The Client Boundary is a Leaf, Not a Trunk.** Visualize the component
tree — the `'use client'` boundary should sit as close to the leaves
(the specific interactive elements) as possible, not near the trunk
(the page or layout level), so the majority of the tree stays
server-rendered with zero client JS cost.

**Rendering Mode Spectrum.** Static (built at build time, cached
indefinitely, fastest) → ISR/Incremental Static Regeneration (static, but
revalidated on an interval or on-demand) → Dynamic (rendered per-request,
necessary for per-user or highly time-sensitive content). Default toward
the static end of this spectrum; move dynamic only where the content
genuinely requires it (personalization, real-time data).

**Server Actions as the Mutation Boundary.** For form submissions and
mutations, Server Actions colocate the mutation logic with the component
that triggers it and avoid hand-building API routes for simple cases —
but they still need the same input validation and auth checks as any
other server-side entry point (`31-security-review`).

---

## 4. Principles

1. **Default every component to a Server Component**; add `'use
   client'` only where interactivity, state, or browser APIs are
   genuinely needed.
2. **Push client boundaries to the smallest possible leaf subtree.**
3. **Default to static/ISR rendering**; opt into fully dynamic rendering
   only when content genuinely requires per-request freshness.
4. **Colocate data fetching with the component that needs it**, trusting
   Next.js's request deduplication over manual hoisting.
5. **Server Actions still require full input validation and
   authorization** — they are a server-side entry point like any API
   route.

---

## 5. Rules

- Never mark a whole page or layout `'use client'` when only a small
  interactive piece needs it — extract that piece into its own Client
  Component.
- Never fetch data in a Client Component when it could be fetched in a
  parent Server Component and passed down — client-side fetching adds a
  waterfall and a loading state the server could have avoided.
- Never default a route to fully dynamic rendering (`force-dynamic`)
  without a specific reason — check whether static or ISR would serve
  the actual freshness requirement.
- Never skip input validation or authorization checks in a Server Action
  because it "feels like" internal code — it is a public, invocable
  server endpoint.
- Never put secrets or server-only logic in a file reachable from a
  Client Component's import graph — verify server/client module
  boundaries.

---

## 6. Decision Trees

### 6.1 "Does this component need to be a Client Component?"
```
Does it need onClick/onChange handlers, useState/useEffect, browser-only
APIs, or a client-side-only library?
├─ Yes → Client Component — but isolate it to the smallest subtree
│        that actually needs it.
└─ No → Keep it a Server Component.
```

### 6.2 "What rendering mode does this route need?"
```
Does the content depend on the specific requesting user or need to be
correct within seconds of a data change?
├─ Yes → Dynamic rendering.
└─ No, is periodic staleness (minutes/hours) acceptable? →
   ├─ Yes → ISR with an appropriate revalidate interval.
   └─ No, content never changes post-build → Static.
```

---

## 7. Best Practices

- Colocate `fetch` calls directly in the Server Components that need the
  data; rely on Next's automatic request memoization within a single
  render pass rather than manually threading data through many prop
  layers.
- Use `loading.tsx` and `error.tsx` route-segment conventions for
  built-in, framework-level loading/error boundaries instead of manual
  per-component handling.
- Keep Server Actions small and single-purpose, with explicit
  authorization checks at the top of each action, not assumed from
  context.
- Use `revalidatePath`/`revalidateTag` deliberately after mutations,
  scoped as narrowly as possible, rather than broad cache invalidation
  that undoes the benefit of static/ISR rendering.

---

## 8. Anti-patterns

- **Trunk-level `'use client'`.** An entire page marked client-side
  because one embedded widget needs interactivity, forcing the whole
  tree to ship as client JS.
- **Client-side data fetching for server-fetchable data.** A `useEffect`
  + `fetch` in a Client Component for data that could have been fetched
  server-side and passed down, adding an unnecessary loading spinner and
  waterfall.
- **Default `force-dynamic`.** Opting every route into dynamic rendering
  "to be safe," discarding the performance and cost benefits of
  static/ISR for content that didn't need to be dynamic.
- **Unvalidated Server Actions.** Treating a Server Action as trusted
  internal code and skipping the input validation/auth checks a REST
  endpoint would obviously need.
- **Server-only code leaking into client bundles.** Importing a
  server-only module (with secrets or heavy dependencies) into a file
  that's part of a Client Component's bundle graph.

---

## 9. Checklists

- [ ] `'use client'` boundaries pushed to the smallest necessary leaf
      subtree
- [ ] Data fetched server-side and passed down where possible
- [ ] Rendering mode (static/ISR/dynamic) deliberately chosen per route
- [ ] Every Server Action validates input and checks authorization
- [ ] `loading.tsx`/`error.tsx` conventions used for route-level states
- [ ] No server-only code reachable from client-bundled files

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Client boundary discipline | Trunk-level `'use client'` | Boundaries pushed to smallest necessary leaves |
| Rendering mode fit | Default force-dynamic everywhere | Deliberate static/ISR/dynamic choice per route |
| Data fetching | Client-side fetching for server-fetchable data | Server-fetched and passed down where possible |
| Server Action security | Unvalidated, unauthenticated actions | Full validation and auth checks on every action |

---

## 11. References

- Next.js official App Router documentation — Server/Client Components,
  caching, and Server Actions reference.
- `31-security-review` — the input-validation and authorization
  standards Server Actions must meet.
- `29-performance-engineer` — the runtime-cost lens applied to
  rendering-mode and bundle decisions.


**Imported knowledge layer** (advisory — CLAUDE.md §1.5, §7):

- `references/knowledge/stacks/nextjs.csv` — Next.js-specific
  guidelines with `Docs URL` and `Verified At` per entry. Advisory per
  CLAUDE.md §7 tier 6; this skill's rules take precedence where they
  disagree.

---

**Next in build order:** `26-react-architect`.
