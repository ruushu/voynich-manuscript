#!/usr/bin/env python3
"""Beinecke MS 408 (Voynich) high-resolution image downloader.

Reads the saved IIIF v3 manifest and downloads every canvas at full native
resolution (IIIF `full/max`). Safe to re-run: existing files are skipped, so
an interrupted run resumes where it left off. Writes images/index.csv.

Source: Yale University, Beinecke Rare Book & Manuscript Library, MS 408.
Public domain. https://collections.library.yale.edu/catalog/2002046
"""
import csv
import json
import os
import re
import sys
import time
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
MANIFEST = os.path.join(ROOT, "images", "manifest.json")
OUTDIR = os.path.join(ROOT, "images", "high-res")
INDEX = os.path.join(ROOT, "images", "index.csv")
UA = "voynich-manuscript-archive/1.0 (research; +https://github.com/ruushu/voynich-manuscript)"


def label_of(canvas):
    lab = canvas.get("label", {})
    if isinstance(lab, dict):
        for v in lab.values():
            if v:
                return v[0] if isinstance(v, list) else str(v)
    return str(lab)


def service_id(body):
    svc = body.get("service")
    if not svc:
        return None
    s0 = svc[0] if isinstance(svc, list) else svc
    return s0.get("id") or s0.get("@id")


def slug(idx, label):
    m = re.fullmatch(r"(\d+)([rv])(\d*)", label.strip())
    if m:
        n = int(m.group(1))
        return f"{idx:03d}_f{n:03d}{m.group(2)}{m.group(3)}"
    s = re.sub(r"[^a-z0-9]+", "_", label.lower()).strip("_")
    return f"{idx:03d}_{s or 'page'}"


def fetch(url, dest, retries=4):
    for attempt in range(retries):
        try:
            req = urllib.request.Request(url, headers={"User-Agent": UA})
            with urllib.request.urlopen(req, timeout=120) as r:
                data = r.read()
            tmp = dest + ".part"
            with open(tmp, "wb") as f:
                f.write(data)
            os.replace(tmp, dest)
            return len(data)
        except Exception as e:
            wait = 2 ** attempt
            sys.stderr.write(f"  retry {attempt+1}/{retries} after {wait}s ({e})\n")
            time.sleep(wait)
    return -1


def main():
    os.makedirs(OUTDIR, exist_ok=True)
    manifest = json.load(open(MANIFEST, encoding="utf-8"))
    canvases = manifest["items"]
    rows = []
    total = len(canvases)
    done = skipped = 0
    for i, c in enumerate(canvases):
        body = c["items"][0]["items"][0]["body"]
        label = label_of(c)
        sid = service_id(body)
        w, h = body.get("width"), body.get("height")
        name = slug(i, label) + ".jpg"
        dest = os.path.join(OUTDIR, name)
        img_url = f"{sid}/full/max/0/default.jpg" if sid else body.get("id")
        rows.append([i, label, name, w, h, sid or "", img_url])
        if os.path.exists(dest) and os.path.getsize(dest) > 0:
            skipped += 1
            continue
        n = fetch(img_url, dest)
        if n > 0:
            done += 1
            print(f"[{i+1}/{total}] {label} -> {name} ({n//1024} KB)", flush=True)
        else:
            print(f"[{i+1}/{total}] FAILED {label} {img_url}", flush=True)
    with open(INDEX, "w", newline="", encoding="utf-8") as f:
        wr = csv.writer(f)
        wr.writerow(["canvas_index", "folio_label", "filename", "width", "height", "iiif_service", "image_url"])
        wr.writerows(rows)
    print(f"DONE downloaded={done} skipped={skipped} total={total} index={INDEX}", flush=True)


if __name__ == "__main__":
    main()
