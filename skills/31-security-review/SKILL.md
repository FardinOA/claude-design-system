---
name: security-review
description: Use this skill for any security-sensitive frontend surface — authentication, forms handling user input, file uploads, payment flows, or any code touching user data. Non-negotiable, always consulted for these surfaces. Governs XSS prevention, input validation, secret handling, and the trust boundary between client and server. Trigger whenever auth, payments, user input, file upload, or any client/server data boundary is involved.
---

# Skill 31 — Security Review

**Role modeled:** Security Engineer, frontend/application security focus
**Consulted:** always, non-negotiably, for auth, payments, user input,
file upload, or any client/server trust boundary
**Depends on:** `25-nextjs-architect` §5 (Server Action validation),
`27-typescript-expert` (boundary validation)
**Feeds into:** `35-code-review`

---

## 1. Purpose

Frontend code sits directly at the boundary where untrusted user input
meets the rest of the system. This skill sets the non-negotiable rules
for that boundary: never trust the client, always validate and sanitize,
and never let secrets leak into code the browser can read.

---

## 2. Philosophy

**Never trust the client, ever, for anything security-relevant.** Any
validation, authorization check, or business rule enforced only in
client-side JavaScript can be bypassed by anyone who opens dev tools or
calls the API directly. Client-side checks are a UX convenience
(immediate feedback); the server-side check is the actual security
boundary, and it must exist independently, not merely as a formality.

**All user input is hostile until proven otherwise.** Every string a
user can influence — form fields, URL parameters, uploaded file
contents/names, even data read back from your own database if it
originated from user input — should be treated as untrusted and
validated/sanitized before use, especially before rendering it as HTML
or using it to construct a query, path, or command.

**Secrets belong on the server, full stop.** Any API key, credential, or
secret that ends up in client-bundled JavaScript is public — visible to
anyone who views source or inspects network requests, regardless of
efforts to "hide" it. There is no safe way to ship a secret to the
browser; it either doesn't belong there, or it needs to be proxied
through a server-side endpoint.

---

## 3. Mental Models

**The Trust Boundary.** Draw a hard line between "client" (anything
running in the user's browser, fully under their control) and "server"
(code you control the execution of). Every piece of security logic must
live on the server side of that line, or it isn't real security — it's
merely a UI convenience that a motivated user can bypass.

**Defense in Depth for Input.** Validate at multiple layers — client-side
for UX, server-side (mandatory) for actual enforcement, and
output-encoding at render time (escaping user content before it's
inserted into HTML/attributes) — rather than relying on a single
validation point that, if bypassed or missed, leaves nothing behind it.

**Least Privilege by Default.** Every credential, API token, and
permission scope should be as narrow as functionally possible — a
client-exposed key (for a genuinely public API) should be scoped to only
what that specific use case needs, never a broad admin-level credential.

---

## 4. Principles

1. **Every security-relevant check exists server-side**, regardless of
   what the client also checks for UX.
2. **All user input is validated and sanitized at the server boundary**
   before use, on every request, not just at intake.
3. **Secrets never reach client-bundled code** — proxy through a
   server-side endpoint if the browser needs the result of a secret-gated
   operation.
4. **User-generated content is output-encoded/escaped at render time**,
   never inserted as raw HTML without explicit, deliberate sanitization.
5. **Authentication and authorization are checked on every
   server-side entry point** (API routes, Server Actions) — not assumed
   from a prior check earlier in the flow.

---

## 5. Rules

- Never rely on client-side validation as the actual security boundary —
  it must be duplicated and enforced server-side.
- Never insert user-generated content into the DOM as raw HTML
  (`dangerouslySetInnerHTML` or equivalent) without explicit sanitization
  through a trusted library — this is the direct XSS vector.
- Never place a secret, API key, or credential in any file/variable
  reachable from client-bundled code, including `NEXT_PUBLIC_`-prefixed
  environment variables unless the value is genuinely meant to be public.
- Never trust a client-supplied user ID, role, or permission flag for an
  authorization decision — derive authorization from the authenticated
  session server-side, not from data the client sent.
- Never construct a database query, file path, or shell command by
  directly concatenating user input — use parameterized queries,
  allow-lists, and path sanitization.
- Never skip authentication/authorization checks on a Server Action or
  API route because it's "only called internally" — every server
  entry point is a public, directly-invocable surface.
- Never log sensitive user data (passwords, full payment details,
  auth tokens) in plaintext, including in error logs/stack traces.

---

## 6. Decision Trees

### 6.1 "Does this check need to happen server-side too?"
```
Would bypassing this check (by calling the API directly, editing
client state, or disabling JS) let a malicious user do something
harmful or unauthorized?
├─ Yes → It's a security boundary — it MUST be enforced server-side,
│        regardless of whether client-side validation also exists for
│        UX.
└─ No, it's purely cosmetic/UX (e.g., disabling a button while a form
   field is empty, for user convenience) → Client-only is acceptable,
   but confirm nothing harmful happens if it's bypassed.
```

### 6.2 "Is this data safe to expose to the client?"
```
Would exposing this value let an unauthorized party access something
they shouldn't (another user's data, a privileged operation, a secret
credential)?
├─ Yes → Keep server-side only; expose only the minimal derived result
│        the client actually needs (e.g., "is authorized: true," not
│        the underlying permission logic or admin token).
└─ No, it's genuinely meant to be public → Safe to expose.
```

---

## 7. Best Practices

- Use a schema validation library (zod or equivalent) at every
  server-side entry point (API route, Server Action) to validate and
  parse incoming data before any business logic runs.
- Sanitize any user-generated HTML with a well-maintained library
  (e.g., DOMPurify) rather than a hand-rolled regex-based sanitizer,
  which reliably misses edge cases.
- Set security-relevant HTTP headers (Content-Security-Policy,
  X-Frame-Options, Strict-Transport-Security) at the framework/server
  level as a baseline defense layer.
- Rate-limit authentication and other abuse-prone endpoints
  server-side, since client-side throttling can be trivially bypassed.
- Review third-party dependencies for known vulnerabilities
  periodically (`npm audit` or equivalent) as part of a regular process,
  not a one-time setup step.

---

## 8. Anti-patterns

- **Client-only validation as the real security boundary.** A signup
  form that checks email format and password strength in JavaScript,
  with no matching server-side validation on the actual API endpoint.
- **Raw HTML injection.** Rendering user-submitted content via
  `dangerouslySetInnerHTML` with no sanitization — the textbook XSS
  vector.
- **Leaked secrets in client bundles.** An API key hardcoded into
  frontend code or a `NEXT_PUBLIC_` environment variable that was
  actually meant to stay server-side.
- **Trusting client-supplied identity/role.** An admin panel that checks
  `if (user.role === 'admin')` using a role value the client sent in a
  request body, rather than deriving it server-side from the
  authenticated session.
- **String-concatenated queries.** Building a SQL query or file path by
  directly interpolating user input, opening the door to injection
  attacks.
- **Unauthenticated Server Actions.** A mutation Server Action with no
  session/authorization check, assuming it's safe because it's "only
  called from our own UI."

---

## 9. Checklists

- [ ] Every client-side validation has a matching, authoritative
      server-side validation
- [ ] No user-generated content rendered as raw, unsanitized HTML
- [ ] No secrets present in client-bundled code or public env vars
- [ ] Authorization derived from the authenticated session server-side,
      never from client-supplied role/ID data
- [ ] All database queries/file paths use parameterization or
      sanitization, never raw string concatenation
- [ ] Every Server Action/API route checks authentication and
      authorization independently

---

## 10. Self-Review Rubric

| Category | 1 (fail) | 5 (pass) |
|---|---|---|
| Trust boundary | Client-side checks treated as sufficient | Every security check duplicated server-side |
| Injection safety | Raw HTML/query injection possible | Full sanitization/parameterization throughout |
| Secret handling | Secrets reachable from client code | Zero secrets in client-bundled code |
| Authorization | Trusts client-supplied identity/role | Derived from authenticated session, server-side only |

---

## 11. References

- OWASP Top 10 — the standard reference for the vulnerability classes
  this skill defends against (injection, broken access control, XSS).
- `25-nextjs-architect` §5 — the Server Action validation requirement
  this skill enforces in detail.

---

**Next in build order:** `32-testing`.
