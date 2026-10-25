# Skill 02 — Design Tokens — §10 Examples

## 10. Examples

**Bad (token-system leak):**
```css
.card {
  padding: 18px;
  border-radius: 7px;
  box-shadow: 0 2px 6px rgba(0,0,0,0.12);
  color: #374151;
}
```
Every value here is arbitrary — none traces to a scale, nothing here
survives a rebrand or dark-mode pass without manual rework.

**Good (token-driven):**
```css
.card {
  padding: var(--spacing-component-padding-md);   /* 16px */
  border-radius: var(--radius-md);                /* 8px  */
  box-shadow: var(--shadow-sm);
  color: var(--color-text-secondary);
}
```
Every value is a semantic token. Rebrand, dark mode, and density changes
are all achieved by editing the token layer — this file never changes.
