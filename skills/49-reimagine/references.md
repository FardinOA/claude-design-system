# 49-reimagine — §12 References, and the routing diagram

## Routing diagram (from the head of `SKILL.md`)

```
                          49-reimagine
                               │
            ┌──────────┬───────┼───────┬──────────┐
         diagnose    triage  prioritize        route
                                                    │
        ┌───────────┬────────────┬─────────────────┼──────────┬───────────┐
   landing-page   dashboard   component          forms      motion   accessibility
     -design       -design     -design                                performance
                                                                          SEO
                                                                        security
```

## 12. References

- `39-website-case-study` — the counterpart skill for a site you don't
  own or can't rebuild; this skill's the one for a product you do.
- `34-design-review`, `35-code-review`, `30-accessibility-specialist`,
  `38-performance-audit`, `46-seo` — the five diagnosis lenses this
  skill's Phase 1 runs before any rebuild decision.
- `24-staff-frontend-engineer` — the architecture-shape judgment call
  behind Decision Tree 6.3's rewrite-vs-refactor branch.
- `patterns/` — the pattern library every Rebuild surface checks before
  designing from scratch, per `09-component-design`'s own discipline
  for buttons.
- `44-product-psychology`'s Trust Ledger — the mechanism behind why
  changing a critical flow carries real short-term cost even when the
  new version is genuinely better.
- `CLAUDE.md` §1 — the full routing table a rebuilt surface is routed
  through once the triage decides it needs one.

---

**Research-adjacent skill** — standalone, independent of build order,
sits above the rest of the routing table: it decides what deserves
rebuilding and in what order; the specialist skills decide how.
