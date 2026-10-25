# 49-reimagine — §3 Chesterton's Fence; §7 Remove-evidence practice

## 3. Mental Models

**Chesterton's Fence, Applied to Code and Design.** Before removing or
rewriting anything non-trivial: can you state *why* it's there? If not,
find out first — check git blame/commit history and tickets for code,
check analytics/support history/stated business reasons for design —
before assuming it's dead weight. If the reason genuinely can't be
established, don't confidently remove it: mark it "purpose unclear —
requires verification" and investigate further before removal. A fence
that turns out to guard a real edge case, a compliance requirement, or
a proven conversion lift moves to Keep, not Remove, once its reason is
understood.

## 7. Best Practices

- For anything landing in Remove, search commit history/tickets/
  analytics for evidence *before* finalizing — a five-minute check beats
  discovering the removed thing was load-bearing after launch.
