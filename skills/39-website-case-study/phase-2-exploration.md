# 39-website-case-study — §5 exploration rule, §7 Phase 2 / Experience Map / Experience Arc, §10 Exploration checklist

## 5. Rules (excerpt — the rest are in `SKILL.md` §5)

- Never limit exploration to the hero/first viewport — the footer, empty
  states, 404 page, and form validation are where genericism and
  craft-allocation choices are most revealing (`design-philosophy`
  §6.2's craft-allocation model is exactly what to check for there).

## 7. Best Practices (excerpt)

**Phase 2 — Explore the complete surface before analyzing any of it,
strictly within what Phase 0 confirmed is inspectable.** Landing,
navigation (all states, dropdowns, mega-menus), scroll behavior, hover
and focus states, animations, forms and validation, pricing
interactions, product demonstrations, footer interactions, modal/drawer
behavior, cursor interactions, video behavior, progressive disclosure,
sticky/fixed elements, responsive behavior, dark mode if present,
loading/empty/error states, 404, auth flow if reachable, dashboard
preview, search. Record what's there without judgment yet — judgment
comes after the lenses in Phase 3. **Never claim scrolling, hovering,
clicking, dragging, a live animation, transition timing, a responsive
reflow, an interaction state, a loading state, a cursor effect, sticky
behavior, or video behavior was observed unless Phase 0 confirmed the
tooling can actually perform or capture it, or it was explicitly
supplied as evidence** — if it's unavailable, record explicitly under
`Needs human/browser verification` and still describe what the static
source/markup shows, per the Evidence Model above.

**Build the Experience Map before writing the report** — this is more
important than listing sections:

```text
Entry → First impression → Primary argument → Proof → Objection
handling → Product understanding → Conversion → Post-click experience
```

For each stage: the user's question at that moment, the website's
response, the visual mechanism, the interaction mechanism, the
emotional effect, any friction, and the evidence level.

**Overlay the Experience Arc on top of the Experience Map.** The
Experience Map is functional — stages of the actual page journey. The
Experience Arc is the emotional throughline across those same stages,
and is written as its own pass because the two don't always line up
one-to-one (a single page section can carry more than one emotional
beat, or one arc stage can span several sections):

```text
## Experience Arc

Arrival → Orientation → Curiosity → Understanding → Proof → Desire →
Confidence → Action
```

Map the site's actual sections onto these stages — but don't force a
site into this exact sequence if its evidence shows a different
narrative structure (a documentation-first developer tool, for
instance, may run Arrival → Understanding → Proof → Action with no real
"Desire" beat at all). If the shape differs, document the *actual*
structure instead of bending the site to fit this default one, and
state why the substitution happened.

## 10. Checklists (excerpt)

**Exploration checklist (before any analysis begins):**
- [ ] Observation Capability Check completed and stated (§7, Phase 0) —
      before anything else
- [ ] Landing/hero
- [ ] Navigation, all states (scrolled, mobile, dropdown/mega-menu)
- [ ] Scroll behavior and animations
- [ ] Hover, focus, and pressed states; cursor interactions
- [ ] Forms and validation states
- [ ] Pricing, FAQ, and product-demonstration interactions
- [ ] Footer, including its interactions
- [ ] Modal/drawer behavior; sticky/fixed elements; progressive
      disclosure; video behavior
- [ ] Responsive behavior across at least mobile/tablet/desktop — check
      for actual reflow (`13-responsive-design`), not just resizing
- [ ] Mobile-specific interaction — touch target sizing, thumb reach,
      what content/features were cut for small screens (`12-mobile-design`)
- [ ] Dark mode, if present
- [ ] Loading, empty, and error states
- [ ] 404 / not-found page
- [ ] Auth flow, if reachable without an account
- [ ] Search, if present
- [ ] Anything not actually observable recorded under `Needs human/
      browser verification`, never asserted
