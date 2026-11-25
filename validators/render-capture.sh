#!/usr/bin/env bash
#
# render-capture.sh — produces the screenshot set that /aesthetic-gate §22.1
# requires and that the blind judges are handed.
#
# Executable counterpart to /aesthetic-gate §22 (Browser & Interaction
# Verification) and 62-immersive-visual-qa's screenshot-testing.md. Those
# said "inspect the rendered application" and "a claim needs a screenshot
# behind it", and said it in prose — so the gate's dispatched agents were
# routinely handed source and a conversation, recorded SOURCE-DERIVED,
# capped the category at 8 or BLOCKED it, and the loop dead-ended there or
# got narrated past. The loop's evidence step was the one step nothing
# produced. This produces it.
#
# What a capture is evidence for: composition, hierarchy, headline
# wrapping, section rhythm, visual density, empty or placeholder slots and
# horizontal overflow — at the named breakpoint. What it is not evidence
# for: hover, focus, keyboard path, state changes, loading/error/empty
# states, motion timing. §22.2 still walks those by hand; the manifest
# says so, so a judge cannot read more into a PNG than it holds.
#
# Usage:
#   validators/render-capture.sh <url | html-file> [out-dir] [options]
#
#   --tablet          add 1024×1366 and 768×1024 (62's viewport matrix)
#   --mobile-app      phone matrix instead of mobile-web widths:
#                     375×812 and 430×932 at 3× (CLAUDE.md §1 mobile row).
#                     Safe areas and the keyboard-open state cannot be
#                     emulated here — the manifest lists them as by-hand.
#   --scroll N        also capture N+1 evenly spaced viewport frames at the
#                     primary desktop and phone widths, for 22-scroll-
#                     storytelling §7.7's Scroll Frame Test (Playwright only)
#   --no-reduced      skip the prefers-reduced-motion captures
#   --no-dark         skip the prefers-color-scheme: dark captures. Keep
#                     them for any site that follows the system theme:
#                     each shipped theme is scored (CLAUDE.md §1.4)
#
# Default breakpoints: 1440×900, 1280×800 (desktop) · 390×844, 375×812 @3×
# (mobile web) — §22.1's minimum set. Full-page where the renderer allows.
#
# Renderer resolution, in order:
#   1. playwright / playwright-core resolvable from the project or the
#      global npm root — full-page, reduced-motion emulation, scroll
#      frames. Launches its bundled Chromium, falling back to the
#      installed Chrome / Edge via `channel`, so no browser download is
#      required when one is already on the machine.
#   2. A headless Chrome / Chromium / Brave / Edge binary — viewport-only
#      captures, no media emulation; everything below the first screen
#      stays SOURCE-DERIVED and the manifest says so.
#   3. None — manifest.md records NO RENDERER and the script exits 3.
#      Every rendered-appearance row in the gate is then BLOCKED, not
#      inferred from markup.
#
# Output: <out-dir>/<breakpoint>[-reduced|-dark|-scroll-NNN].png and
#         <out-dir>/manifest.md — the one path to hand the agents.
#         Default out-dir: render-captures/ (SUDO_DESIGNER_CAPTURE_DIR).
#
# Exit codes:
#   0 — captured      1 — usage      2 — renderer failed      3 — no renderer
#
# Env:
#   SUDO_DESIGNER_CHROME=/path/to/browser   override the fallback binary
#   SUDO_DESIGNER_CAPTURE_DIR=dir           default out-dir

set -uo pipefail

OUT="${SUDO_DESIGNER_CAPTURE_DIR:-render-captures}"
TABLET=0; MOBILE_APP=0; SCROLL=0; REDUCED=1; DARK=1
args=()
while [[ $# -gt 0 ]]; do
  case "$1" in
    --tablet)     TABLET=1; shift ;;
    --mobile-app) MOBILE_APP=1; shift ;;
    --scroll)     SCROLL="${2:-0}"; shift 2 ;;
    --no-reduced) REDUCED=0; shift ;;
    --no-dark)    DARK=0; shift ;;
    -h|--help)    grep '^#' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    -*)           echo "render-capture: unknown option $1" >&2; exit 1 ;;
    *)            args+=("$1"); shift ;;
  esac
done
TARGET="${args[0]:-}"
[[ -n "${args[1]:-}" ]] && OUT="${args[1]}"
if [[ -z "$TARGET" ]]; then
  echo "usage: validators/render-capture.sh <url | html-file> [out-dir] [--tablet] [--mobile-app] [--scroll N] [--no-reduced] [--no-dark]" >&2
  exit 1
fi

if [[ -f "$TARGET" ]]; then
  URL="file://$(cd "$(dirname "$TARGET")" && pwd)/$(basename "$TARGET")"
else
  URL="$TARGET"
fi
mkdir -p "$OUT" || { echo "render-capture: cannot create $OUT" >&2; exit 1; }
rm -f "$OUT"/captures.tsv

# name width height dpr
BPS=("desktop-1440 1440 900 1" "desktop-1280 1280 800 1")
(( TABLET )) && BPS+=("tablet-1024 1024 1366 2" "tablet-768 768 1024 2")
if (( MOBILE_APP )); then
  BPS+=("phone-375 375 812 3" "phone-430 430 932 3")
else
  BPS+=("mobile-390 390 844 3" "mobile-375 375 812 3")
fi

RENDERER=""
NOTES=()

# --- 1. Playwright ------------------------------------------------------------
resolve_pw() {
  local root mod
  root=$(npm root -g 2>/dev/null || true)
  for mod in playwright playwright-core; do
    if NODE_PATH="${root}" node -e "require.resolve('$mod')" >/dev/null 2>&1; then
      echo "$mod"; return 0
    fi
  done
  return 1
}

run_playwright() {
  local mod="$1"
  RC_MOD="$mod" RC_URL="$URL" RC_OUT="$OUT" RC_BPS="$(printf '%s\n' "${BPS[@]}")" \
  RC_SCROLL="$SCROLL" RC_REDUCED="$REDUCED" RC_DARK="$DARK" NODE_PATH="$(npm root -g 2>/dev/null || true)" \
  node - <<'JS'
const { chromium } = require(process.env.RC_MOD);
const fs = require('fs'), path = require('path');
const url = process.env.RC_URL, out = process.env.RC_OUT;
const scroll = +process.env.RC_SCROLL || 0, reduced = process.env.RC_REDUCED === '1', dark = process.env.RC_DARK === '1';
const bps = process.env.RC_BPS.trim().split('\n').map(l => {
  const [name, w, h, dpr] = l.trim().split(/\s+/); return { name, w: +w, h: +h, dpr: +dpr };
});
const primary = b => b.name === 'desktop-1440' || b.name === 'mobile-390' || b.name === 'phone-375';
(async () => {
  let browser = null, launched = 'bundled chromium', lastErr = null;
  for (const opt of [{}, { channel: 'chrome' }, { channel: 'msedge' }]) {
    try { browser = await chromium.launch(opt); launched = opt.channel ? `channel:${opt.channel}` : launched; break; }
    catch (e) { lastErr = e; }
  }
  if (!browser) { console.error('render-capture: playwright found no launchable browser — ' + (lastErr && lastErr.message.split('\n')[0])); process.exit(2); }
  const rows = [];
  const shoot = async (bp, o) => {
    const ctx = await browser.newContext({
      viewport: { width: bp.w, height: bp.h }, deviceScaleFactor: bp.dpr,
      reducedMotion: o.reduced ? 'reduce' : 'no-preference',
      colorScheme: o.dark ? 'dark' : 'light',
      isMobile: bp.w < 500, hasTouch: bp.w < 500,
    });
    const page = await ctx.newPage();
    try { await page.goto(url, { waitUntil: 'networkidle', timeout: 60000 }); }
    catch (e) { await page.goto(url, { waitUntil: 'load', timeout: 60000 }); }
    await page.waitForTimeout(800);
    const file = `${bp.name}${o.reduced ? '-reduced' : ''}${o.dark ? '-dark' : ''}.png`;
    await page.screenshot({ path: path.join(out, file), fullPage: true });
    rows.push([file, bp.name, `${bp.w}×${bp.h}`, bp.dpr, 'full-page', (o.reduced ? 'reduce' : 'no-preference') + (o.dark ? ', dark' : ', light'), '']);
    if (o.scroll) {
      const total = await page.evaluate(() => Math.max(0, document.documentElement.scrollHeight - window.innerHeight));
      for (let i = 0; i <= o.scroll; i++) {
        const pct = Math.round(100 * i / o.scroll), y = Math.round(total * i / o.scroll);
        await page.evaluate(y => window.scrollTo(0, y), y);
        await page.waitForTimeout(400);
        const f = `${bp.name}-scroll-${String(pct).padStart(3, '0')}.png`;
        await page.screenshot({ path: path.join(out, f), fullPage: false });
        rows.push([f, bp.name, `${bp.w}×${bp.h}`, bp.dpr, 'viewport', 'no-preference', `${pct}% (${y}px of ${total}px)`]);
      }
    }
    await ctx.close();
  };
  for (const bp of bps) await shoot(bp, { scroll: primary(bp) ? scroll : 0 });
  if (reduced) for (const bp of bps.filter(primary)) await shoot(bp, { reduced: true });
  if (dark) for (const bp of bps.filter(primary)) await shoot(bp, { dark: true });
  await browser.close();
  fs.writeFileSync(path.join(out, 'captures.tsv'), rows.map(r => r.join('\t')).join('\n') + '\n');
  console.log('RENDERER=playwright (' + launched + ')');
})().catch(e => { console.error('render-capture: ' + e.message.split('\n')[0]); process.exit(2); });
JS
}

# --- 2. Headless browser binary ---------------------------------------------
find_browser() {
  local c app
  if [[ -n "${SUDO_DESIGNER_CHROME:-}" ]]; then
    [[ -x "$SUDO_DESIGNER_CHROME" ]] && { echo "$SUDO_DESIGNER_CHROME"; return 0; }
  fi
  for c in google-chrome google-chrome-stable chromium chromium-browser brave-browser microsoft-edge; do
    command -v "$c" >/dev/null 2>&1 && { command -v "$c"; return 0; }
  done
  for app in "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
             "/Applications/Chromium.app/Contents/MacOS/Chromium" \
             "/Applications/Brave Browser.app/Contents/MacOS/Brave Browser" \
             "/Applications/Microsoft Edge.app/Contents/MacOS/Microsoft Edge"; do
    [[ -x "$app" ]] && { echo "$app"; return 0; }
  done
  return 1
}

run_browser() {
  local bin="$1" bp name w h dpr profile ok=0 scheme suffix pref
  profile=$(mktemp -d 2>/dev/null || echo "/tmp/render-capture-$$")
  # Blink's preferredColorScheme: 1 = light, 0 = dark. Set explicitly:
  # left alone, headless Chrome follows the OS theme, so a "default"
  # capture on a machine in dark mode silently shows the dark theme.
  for scheme in 1 0; do
    (( scheme == 0 && DARK == 0 )) && continue
    for bp in "${BPS[@]}"; do
      read -r name w h dpr <<<"$bp"
      if (( scheme == 0 )); then
        [[ "$name" == desktop-1440 || "$name" == mobile-390 || "$name" == phone-375 ]] || continue
        suffix="-dark"; pref="dark"
      else
        suffix=""; pref="light"
      fi
      if "$bin" --headless=new --disable-gpu --hide-scrollbars --no-first-run \
           --user-data-dir="$profile" --window-size="$w,$h" \
           --blink-settings=preferredColorScheme=$scheme \
           --force-device-scale-factor="$dpr" --virtual-time-budget=5000 \
           --screenshot="$OUT/$name$suffix.png" "$URL" >/dev/null 2>&1 && [[ -s "$OUT/$name$suffix.png" ]]; then
        printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$name$suffix.png" "$name" "${w}×${h}" "$dpr" "viewport" "$pref" "" >> "$OUT/captures.tsv"
        ok=$((ok + 1))
      fi
    done
  done
  rm -rf "$profile"
  (( ok > 0 )) || return 2
  NOTES+=("Viewport-only captures (headless binary): only the first screen at each width is OBSERVED; everything below the fold stays SOURCE-DERIVED.")
  NOTES+=("No prefers-reduced-motion emulation with this renderer — §22.1's reduced-motion row is checked by hand or BLOCKED.")
  (( SCROLL > 0 )) && NOTES+=("--scroll requested but unavailable with this renderer; the Scroll Frame Test has no captured frames.")
  return 0
}

# --- Manifest ---------------------------------------------------------------
write_manifest() {
  local status="$1"
  {
    echo "# Render captures"
    echo
    echo "Target: $URL"
    echo "Captured: $(date -u +'%Y-%m-%d %H:%M UTC')"
    echo "Renderer: ${RENDERER:-NONE}"
    echo "Status: $status"
    echo "Directory: $OUT"
    echo
    if [[ -s "$OUT/captures.tsv" ]]; then
      echo "| File | Breakpoint | Viewport | DPR | Extent | Media prefs | Frame |"
      echo "|---|---|---|---|---|---|---|"
      awk -F'\t' '{printf "| %s | %s | %s | %s | %s | %s | %s |\n", $1, $2, $3, $4, $5, $6, $7}' "$OUT/captures.tsv"
      echo
    fi
    echo "## What this set is evidence for"
    echo
    echo "- OBSERVED at the named breakpoint: first-paint composition, hierarchy,"
    echo "  headline wrapping, section rhythm, visual density (34 §6.3), empty or"
    echo "  placeholder slots, horizontal overflow — full-page captures only for"
    echo "  anything below the fold."
    echo "- NOT evidence for: hover, focus, keyboard path, state changes,"
    echo "  loading / error / empty states, motion timing, scroll pacing."
    echo "  /aesthetic-gate §22.2 walks those by hand; scroll frames, where"
    echo "  present, serve 22-scroll-storytelling §7.7's Scroll Frame Test only."
    if (( MOBILE_APP )); then
      echo "- Mobile-app matrix: safe areas, the keyboard-open state, dynamic type"
      echo "  and platform navigation chrome are not emulated here — checked by"
      echo "  hand on device or simulator (12-mobile-design §5)."
    fi
    for n in "${NOTES[@]:-}"; do [[ -n "$n" ]] && echo "- $n"; done
    echo
    echo "## Handing off"
    echo
    echo "Give this directory to the dispatched agents — design-reviewer,"
    echo "genericness-detector, apple-judge, awwwards-judge. Each Reads the PNGs"
    echo "(the Read tool renders images) and records"
    echo '`Rendered output seen: Supplied screenshots` with the breakpoints above.'
    echo "A category whose rubric needs more than these captures hold stays"
    echo "SOURCE-DERIVED or BLOCKED; a capture never upgrades a hover or motion claim."
  } > "$OUT/manifest.md"
}

# --- Go -----------------------------------------------------------------------
if mod=$(resolve_pw); then
  if result=$(run_playwright "$mod"); then
    RENDERER="${result#RENDERER=}"
  else
    echo "render-capture: playwright ($mod) present but failed; trying a browser binary" >&2
  fi
fi

if [[ -z "$RENDERER" ]]; then
  if bin=$(find_browser); then
    if run_browser "$bin"; then
      RENDERER="headless binary ($bin)"
    else
      write_manifest "RENDER FAILED"
      echo "render-capture: $bin produced no captures for $URL — is the dev server up?" >&2
      exit 2
    fi
  fi
fi

if [[ -z "$RENDERER" ]]; then
  write_manifest "NO RENDERER"
  cat >&2 <<EOF
render-capture: no renderer available — nothing captured.
  Install one:  npm i -D playwright   (or any Chrome/Chromium/Brave/Edge;
  point SUDO_DESIGNER_CHROME at the binary if it is somewhere unusual).
  Until then every rendered-appearance row in /aesthetic-gate §22.1 is
  BLOCKED, not inferred from markup, and the dispatched judges report
  SOURCE-DERIVED. $OUT/manifest.md records this.
EOF
  exit 3
fi

write_manifest "CAPTURED"
echo "render-capture: $(grep -c . "$OUT/captures.tsv") capture(s) via $RENDERER → $OUT/manifest.md"
exit 0
