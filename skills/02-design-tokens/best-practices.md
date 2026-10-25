# Skill 02 — Design Tokens — §8 Best Practices

## 8. Best Practices

- Store tokens as the actual source of truth (e.g., a `tokens.json` or CSS
  custom properties file) that Tailwind config, code, and design tools all
  read from — not as documentation that code quietly drifts away from.
- Define both light and dark values for every semantic color token at the
  same time you create it, even if dark mode isn't launching yet.
- Keep the primitive color ramps generated programmatically (HSL steps)
  rather than picked by eye stop-by-stop, so the ramp stays perceptually
  even.
- Name semantic tokens by role and context (`surface-raised`,
  `text-on-brand`) not by appearance (`dark-blue-text`) — appearance-based
  names break the moment the value changes.
- Audit for token drift periodically: grep the codebase for raw hex
  values, raw px values in inline styles, and arbitrary Tailwind bracket
  values (`[13px]`, `[#3b82f6]`) — each hit is a system leak.
- When a rebrand or theme change happens, the test of a healthy token
  system is that it's achievable by editing the token file alone, with
  zero component code changes.
- Author each `shadow-*` token as a layered stack (contact stop + ambient
  stop) with a faint brand-hue tint, and tie any on-interaction elevation
  change to the state it represents — see §5.5. Craft guidance, not an
  enforced value; the token still resolves to one reference in components.
