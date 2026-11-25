#!/usr/bin/env python3
"""
reference-collect.py — file references you picked (Pinterest, Behance,
Dribbble, or any site) into the inspiration inbox with attribution, ready
for /inspiration-add.

This is a collector, not a crawler. It never walks search results, feeds,
boards or profiles, and it never sends an automated request to Pinterest,
Behance or Dribbble: Pinterest's robots.txt disallows every generic bot,
Behance's disallows AI agents, and all three forbid scraping in their
terms. Those sites go through your own browser instead:

  1. bookmarklet   print the bookmarklet to install once
  2. (browse)      on a pin / project / shot you like, click it; it saves
                   ref-<site>-<id>.json. Right-click the image → Save
                   image as… into the same folder, keeping its filename.
  3. import DIR    pair each JSON with its image and file both into the
                   inbox

  url URL ...      for other public pages (a live site, a studio's case
                   study): fetch the page's share image directly, one
                   request per page, only where robots.txt allows

Images stay the author's work. They are stored for private analysis only
and never copied into a build.

Options: --out DIR (default: user-tier inbox) · --note TEXT (url mode)
Stdlib only. Exit 0 when every input was handled (filed or skipped with a
reason), 1 on usage errors.
"""
import argparse, json, os, re, shutil, sys, time, urllib.error, urllib.parse, urllib.request
from datetime import datetime, timezone
from html.parser import HTMLParser

HERE = os.path.dirname(os.path.abspath(__file__))
UA = "sudo-designer-reference-collect/1.0 (personal reference collector)"
DELAY_SECONDS = 4.0                     # between requests to one host
TIMEOUT = 20
MAX_BYTES = 15 * 1024 * 1024
PAIR_WINDOW_SECONDS = 15 * 60           # image saved within 15 min of its JSON
IMAGE_EXT = {".jpg", ".jpeg", ".png", ".webp", ".gif", ".avif"}
NO_AUTOMATED = re.compile(r"(^|\.)(pinterest\.[a-z.]+|pin\.it|pinimg\.com|behance\.net|"
                          r"dribbble\.com|adobe\.io)$")
DEFAULT_OUT = os.path.expanduser(
    os.environ.get("SUDO_DESIGNER_INSPIRATION_HOME", "~/.claude/sudo-designer/inspiration")
) + "/_inbox"
RIGHTS = ("Author's work. Stored for private design analysis only; never copy, "
          "ship or redistribute it.")

_last_hit = {}
_robots_cache = {}


def slugify(s, n=60):
    s = re.sub(r"[^a-z0-9]+", "-", (s or "").lower()).strip("-")
    return s[:n].rstrip("-") or "ref"


def now():
    return datetime.now(timezone.utc).isoformat(timespec="seconds")


# --- network: polite, robots-checked, never to the three no-automation hosts ---

def polite_get(url, accept="text/html"):
    host = urllib.parse.urlsplit(url).netloc
    wait = DELAY_SECONDS - (time.time() - _last_hit.get(host, 0))
    if wait > 0:
        time.sleep(wait)
    req = urllib.request.Request(url, headers={"User-Agent": UA, "Accept": accept})
    try:
        with urllib.request.urlopen(req, timeout=TIMEOUT) as r:
            _last_hit[host] = time.time()
            return r.status, r.headers.get("Content-Type", ""), r.read(MAX_BYTES + 1), r.geturl()
    except urllib.error.HTTPError as e:
        _last_hit[host] = time.time()
        return e.code, "", b"", url
    except (urllib.error.URLError, TimeoutError, OSError) as e:
        return 0, str(e), b"", url


def _robots_groups(text):
    groups, agents, rules, seen_rule = [], [], [], False
    for raw in text.splitlines():
        line = raw.split("#", 1)[0].strip()
        if ":" not in line:
            continue
        key, val = (s.strip() for s in line.split(":", 1))
        key = key.lower()
        if key == "user-agent":
            if seen_rule:
                groups.append((agents, rules))
                agents, rules, seen_rule = [], [], False
            agents.append(val.lower())
        elif key in ("allow", "disallow"):
            seen_rule = True
            rules.append((key, val))
    if agents:
        groups.append((agents, rules))
    return groups


def _rule_regex(path):
    anchored = path.endswith("$")
    body = re.escape(path[:-1] if anchored else path).replace(r"\*", ".*")
    return re.compile("^" + body + ("$" if anchored else ""))


def may_fetch(url):
    """(allowed, reason). Python's robotparser ignores * and $; this does not."""
    parts = urllib.parse.urlsplit(url)
    if parts.scheme not in ("http", "https"):
        return False, "not an http(s) URL"
    if NO_AUTOMATED.search(parts.hostname or ""):
        return False, ("no automated requests to this site; use the bookmarklet "
                       "and save the image yourself")
    base = f"{parts.scheme}://{parts.netloc}"
    if base not in _robots_cache:
        status, _, data, _ = polite_get(base + "/robots.txt", accept="text/plain")
        if status == 0 or status >= 500:
            _robots_cache[base] = None
        elif status >= 400:
            _robots_cache[base] = []
        else:
            _robots_cache[base] = _robots_groups(data.decode("utf-8", "replace"))
    groups = _robots_cache[base]
    if groups is None:
        return False, "robots.txt unreachable, so not fetched"
    ua = UA.split("/")[0].lower()
    chosen = [r for a, r in groups if any(x != "*" and x in ua for x in a)] or \
             [r for a, r in groups if "*" in a]
    target = (parts.path or "/") + ("?" + parts.query if parts.query else "")
    best = None                          # longest match wins; Allow wins a tie
    for kind, path in (rule for g in chosen for rule in g):
        if path and _rule_regex(path).match(target):
            key = (len(path), kind == "allow")
            if best is None or key > best[0]:
                best = (key, kind, path)
    if best and best[1] == "disallow":
        return False, f"robots.txt Disallow: {best[2]}"
    return True, ""


def fetch_image(url, folder):
    ok, why = may_fetch(url)
    if not ok:
        return "", why
    st, ctype, data, _ = polite_get(url, accept="image/*")
    ctype = ctype.split(";")[0]
    if st != 200 or not ctype.startswith("image/") or len(data) > MAX_BYTES:
        return "", f"image fetch failed: HTTP {st} {ctype}".strip()
    ext = {"image/jpeg": "jpg", "image/png": "png", "image/webp": "webp",
           "image/gif": "gif", "image/avif": "avif"}.get(ctype, "img")
    name = f"preview.{ext}"
    with open(os.path.join(folder, name), "wb") as f:
        f.write(data)
    return name, ""


def write_entry(out_dir, meta, image_src=None):
    path = urllib.parse.urlsplit(meta.get("url", "")).path or ""
    item = re.search(r"\d{4,}", path)
    slug = slugify(meta.get("site"), 20)
    if item:
        slug += "-" + item.group(0)
    elif path.strip("/"):
        slug += "-" + slugify(path, 30)
    if meta.get("title"):
        slug += "-" + slugify(meta["title"], 40)
    folder = os.path.join(out_dir, slug)
    os.makedirs(folder, exist_ok=True)
    if image_src:
        name = "preview" + os.path.splitext(image_src)[1].lower()
        shutil.copy2(image_src, os.path.join(folder, name))
        meta["preview_file"] = name
    elif meta.get("image_url") and not meta.get("preview_file"):
        name, why = fetch_image(meta["image_url"], folder)
        meta["preview_file"] = name
        if why:
            meta["preview_missing"] = why
    meta.setdefault("rights", RIGHTS)
    meta["status"] = "inbox: not yet analyzed by /inspiration-add"
    with open(os.path.join(folder, "meta.json"), "w") as f:
        json.dump(meta, f, indent=2, ensure_ascii=False)
    return folder


# --- subcommands ---

def cmd_bookmarklet(_a):
    src = open(os.path.join(HERE, "reference-bookmarklet.js")).read()
    body = re.sub(r"^\s*//.*$", "", src, flags=re.M)
    body = re.sub(r"\s*\n\s*", " ", body).strip()
    print("Create a browser bookmark and paste this as its URL:\n")
    print("javascript:" + urllib.parse.quote(body, safe="(){}[];,:=!?'+-*/.&|<>_\"@\\$"))
    return 0


def cmd_import(a):
    d = os.path.expanduser(a.dir)
    files = [os.path.join(d, f) for f in os.listdir(d)]
    refs = sorted(f for f in files if re.match(r"ref-.*\.json$", os.path.basename(f)))
    images = {f for f in files if os.path.splitext(f)[1].lower() in IMAGE_EXT}
    if not refs:
        print(f"No ref-*.json files in {d}. Click the bookmarklet on a page first.")
        return 0
    filed = 0
    for r in refs:
        meta = json.load(open(r))
        img = None
        # 1. the browser kept the CDN filename: match it
        base = os.path.basename(urllib.parse.urlsplit(meta.get("image_url", "")).path)
        stem = os.path.splitext(base)[0]
        for f in sorted(images):
            if base and (os.path.basename(f) == base or os.path.splitext(os.path.basename(f))[0] == stem):
                img = f
                break
        # 2. otherwise: the one image saved closest in time to the JSON
        if not img:
            t = os.path.getmtime(r)
            near = sorted((abs(os.path.getmtime(f) - t), f) for f in images)
            near = [f for dt, f in near if dt <= PAIR_WINDOW_SECONDS]
            if len(near) == 1 or (len(near) > 1 and
                                  abs(os.path.getmtime(near[0]) - t) * 3 <
                                  abs(os.path.getmtime(near[1]) - t)):
                img = near[0]
                meta["pairing"] = "by save time (filename did not match); check it"
        if img:
            images.discard(img)
        folder = write_entry(a.out, meta, img)
        filed += 1
        state = "image " + ("paired" if img else
                            ("fetched" if meta.get("preview_file") else
                             "MISSING: " + meta.get("preview_missing", "no image_url")))
        print(f"FILED {meta.get('url')}\n      {folder}  ({state})")
    for f in sorted(images):
        print(f"UNPAIRED {f}\n      no ref-*.json for it; its source is unknown, so it was not filed")
    print(f"\n{filed} filed to {a.out}")
    return 0


class MetaParser(HTMLParser):
    def __init__(self):
        super().__init__()
        self.meta, self.title, self._t = {}, "", False

    def handle_starttag(self, tag, attrs):
        at = dict(attrs)
        if tag == "meta":
            k = (at.get("property") or at.get("name") or "").lower()
            if k and at.get("content") and k not in self.meta:
                self.meta[k] = at["content"].strip()
        self._t = tag == "title" or self._t

    def handle_endtag(self, tag):
        if tag == "title":
            self._t = False

    def handle_data(self, data):
        if self._t:
            self.title += data


def cmd_url(a):
    urls = list(a.urls)
    if a.file:
        urls += [l.strip() for l in open(a.file) if l.strip() and not l.lstrip().startswith("#")]
    if not urls:
        print("give at least one URL, or --file", file=sys.stderr)
        return 1
    filed = 0
    for u in dict.fromkeys(urls):
        ok, why = may_fetch(u)
        if not ok:
            print(f"SKIP  {u}\n      {why}")
            continue
        st, ctype, html, final = polite_get(u)
        if st != 200 or "html" not in ctype:
            print(f"SKIP  {u}\n      HTTP {st} {ctype}".rstrip())
            continue
        p = MetaParser()
        p.feed(html.decode("utf-8", "replace"))
        m = p.meta
        img = m.get("og:image") or m.get("twitter:image") or ""
        meta = {
            "url": u, "final_url": final,
            "site": (urllib.parse.urlsplit(final).hostname or "").removeprefix("www."),
            "title": m.get("og:title") or p.title.strip(),
            "author": m.get("author") or m.get("article:author") or m.get("twitter:creator") or "",
            "description": m.get("og:description") or m.get("description") or "",
            "image_url": urllib.parse.urljoin(final, img) if img else "",
            "saved_at": now(), "note": a.note,
        }
        folder = write_entry(a.out, meta)
        filed += 1
        extra = "" if meta.get("preview_file") else \
            f"  (no image: {meta.get('preview_missing', 'page has no share image')}; add a screenshot)"
        print(f"FILED {u}\n      {folder}{extra}")
    print(f"\n{filed} filed to {a.out}")
    return 0


def main():
    ap = argparse.ArgumentParser(description="File picked references into the inspiration inbox.")
    ap.add_argument("--out", default=DEFAULT_OUT, help=f"inbox folder (default {DEFAULT_OUT})")
    sub = ap.add_subparsers(dest="cmd", required=True)
    sub.add_parser("bookmarklet", help="print the bookmarklet to install")
    pi = sub.add_parser("import", help="file bookmarklet JSONs + saved images from a folder")
    pi.add_argument("dir")
    pu = sub.add_parser("url", help="fetch other public pages directly (robots.txt permitting)")
    pu.add_argument("urls", nargs="*")
    pu.add_argument("--file", help="one URL per line, # comments ok")
    pu.add_argument("--note", default="", help="what you like about it")
    a = ap.parse_args()
    a.out = os.path.expanduser(a.out)
    os.makedirs(a.out, exist_ok=True)
    return {"bookmarklet": cmd_bookmarklet, "import": cmd_import, "url": cmd_url}[a.cmd](a)


if __name__ == "__main__":
    sys.exit(main())
