#!/usr/bin/env python3
# SPDX-License-Identifier: MIT
"""Two-way adapter between this lab and Patrick Kelava's upstream OMA work.

Upstream surfaces:
  - github.com/patrickkelava1994-bot/rationalhodge (joint research repo)
  - github.com/lefttosolve2/open-math-agents (OMA submission PRs by the same author)

Directions (both are dry, hash-pinned, and never mutate the lab tree):
  check    Compare upstream heads/PRs against upstream/SOURCE.json and the
           latest witnesses/oma-* intake manifest; report what is new.
  intake   Download one upstream PR's Lean files into a staging directory
           with an intake-manifest.json (sha256, target, vs-lab status).
           Qualification itself stays with src/replay_oma_*.py receipts.
  export   Package staged lab drafts back into upstream layout
           (proofs/*.lean with the lab's appended #print line removed,
           verified against the intake manifest's original hashes) plus a
           submission-manifest.json. Output is a directory (and optional
           zip) for the owner/associate to submit; this script never
           submits, pushes, or claims upstream CI acceptance.
  frontier Recompute the open H-node frontier from an archived bundle's
           OMAReductions modules plus the staged drafts.

No GitHub token is used or accepted; unauthenticated API reads only.
Network failures are reported, never disguised as "no change".
"""
import argparse, hashlib, json, re, sys, urllib.error, urllib.request, zipfile
from pathlib import Path

LAB = Path(__file__).resolve().parents[1]
API = "https://api.github.com"
RATIONALHODGE = "patrickkelava1994-bot/rationalhodge"
OMA_REPO = "lefttosolve2/open-math-agents"
OMA_AUTHOR = "patrickkelava1994-bot"
GLYPHS = "123456789abcdefghijk"

def sha(b): return hashlib.sha256(b).hexdigest()

def duo(n):
    """DUO duo-meta-bijective-20/v1 token for one-origin ordinal n >= 1."""
    if n < 1: raise ValueError("DUO metadata ordinals are one-origin")
    out = ""
    while n >= 1:
        z = n - 1; out = GLYPHS[z % 20] + out; n = z // 20
    return out

def gh(path):
    req = urllib.request.Request(API + path, headers={
        "Accept": "application/vnd.github+json",
        "User-Agent": "wst-hodge-lab-oma-upstream-adapter"})
    with urllib.request.urlopen(req, timeout=30) as r:
        return json.loads(r.read())

def gh_raw(url):
    req = urllib.request.Request(url, headers={"User-Agent": "wst-hodge-lab-oma-upstream-adapter"})
    with urllib.request.urlopen(req, timeout=60) as r:
        return r.read()

def latest_manifest():
    cands = sorted((LAB / "witnesses").glob("oma-*-manifest.json"))
    if not cands: raise SystemExit("no oma intake manifest in witnesses/")
    p = cands[-1]
    return p, json.loads(p.read_text())

def frontier_manifest():
    """The frontier computation needs the manifest whose bundle carries
    the OMAReductions modules plus staged_drafts (Dec29c format); later
    bridge/repair manifests do not supersede it for this purpose."""
    best = None
    for p in sorted((LAB / "witnesses").glob("oma-*-manifest.json")):
        m = json.loads(p.read_text())
        if m.get("staged_drafts") and str(m.get("bundle", "")).endswith("lel-bundle.zip"):
            best = (p, m)
    if best is None: raise SystemExit("no frontier-capable oma manifest in witnesses/")
    return best

def all_known_hashes():
    known = {}
    for p in sorted((LAB / "witnesses").glob("oma-*-manifest.json")):
        known.update(known_hashes(json.loads(p.read_text())))
    return known

def known_hashes(manifest):
    known = {}
    for f in manifest.get("bundle_files", []):
        known[Path(f["path"]).name] = f["sha256"]
    for d in manifest.get("staged_drafts", []):
        if d.get("draft"): known[d["draft"]] = d["original_sha256"]
    return known

def extract_target(text):
    m = re.search(r"theorem OMA\.solution : (.+?)(?::=|by\b)", text, re.S)
    if m: return " ".join(m.group(1).split())
    m = re.search(r"theorem main : (.+?) :=", text, re.S)
    if m: return "reduction-main -> " + " ".join(m.group(1).split()).split("→")[-1].strip()
    return None

def cmd_check(_args):
    mp, manifest = latest_manifest()
    source = json.loads((LAB / "upstream/SOURCE.json").read_text())
    out = {"schema": "wst-hodge-oma-upstream-check/v1", "manifest": mp.name,
           "baseline_head": source.get("observed_main_head_2026_12_29"), "errors": []}
    try:
        commits = gh(f"/repos/{RATIONALHODGE}/commits?per_page=5")
        out["rationalhodge_head"] = commits[0]["sha"]
        out["rationalhodge_changed"] = out["rationalhodge_head"] != out["baseline_head"]
        out["rationalhodge_recent"] = [
            {"sha": c["sha"][:12], "date": c["commit"]["author"]["date"],
             "message": c["commit"]["message"].splitlines()[0][:80]} for c in commits]
    except Exception as e:
        out["errors"].append(f"rationalhodge: {e}")
    try:
        q = f"/search/issues?q=repo:{OMA_REPO}+author:{OMA_AUTHOR}+type:pr&sort=updated&order=desc&per_page=10"
        out["oma_prs"] = [{"number": it["number"], "state": it["state"],
                           "updated_at": it["updated_at"], "title": it["title"][:90]}
                          for it in gh(q)["items"]]
    except Exception as e:
        out["errors"].append(f"oma-prs: {e}")
    out["ok"] = not out["errors"]
    print(json.dumps(out, indent=2))
    return 0 if out["ok"] else 2

def cmd_intake(args):
    known = all_known_hashes()
    pr = gh(f"/repos/{OMA_REPO}/pulls/{args.pr}")
    files = gh(f"/repos/{OMA_REPO}/pulls/{args.pr}/files?per_page=100")
    stage = Path(args.staging).resolve(); stage.mkdir(parents=True, exist_ok=True)
    entries = []
    for i, f in enumerate(sorted((x for x in files if x["filename"].endswith(".lean")),
                                 key=lambda x: x["filename"]), start=1):
        data = gh_raw(f["raw_url"])
        dest = stage / f["filename"]; dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_bytes(data)
        h = sha(data); name = Path(f["filename"]).name
        status = "same-as-lab-manifest" if known.get(name) == h else ("differs-from-lab" if name in known else "new-to-lab")
        entries.append({"duo_ordinal": {"codec": "duo-meta-bijective-20/v1", "token": duo(i), "host_value": i},
                        "path": f["filename"], "bytes": len(data), "sha256": h,
                        "target": extract_target(data.decode(errors="ignore")), "vs_lab": status})
        print(f["filename"], status, h[:12], flush=True)
    doc = {"schema": "wst-hodge-oma-intake-staging/v1",
           "pr": f"https://github.com/{OMA_REPO}/pull/{args.pr}",
           "head_sha": pr["head"]["sha"], "head_ref": pr["head"]["ref"],
           "state": pr["state"], "files": entries,
           "note": "Staging only. Qualify with a replay script before any lab reliance; do not copy into lean/drafts unqualified."}
    (stage / "intake-manifest.json").write_text(json.dumps(doc, indent=2) + "\n")
    print("staged", len(entries), "files to", stage)
    return 0

def export_one(name, staged_bytes, original_sha):
    """Remove exactly the lab's appended audit line; verify the restore."""
    suffix = b"\n#print axioms OMA.solution\n"
    data = staged_bytes[:-len(suffix)] if staged_bytes.endswith(suffix) else staged_bytes
    restored = (original_sha is None or sha(data) == original_sha)
    return data, restored

def cmd_export(args):
    _mp, manifest = latest_manifest()
    by_draft = {d["draft"]: d for d in manifest.get("staged_drafts", []) if d.get("draft")}
    out = Path(args.out).resolve(); (out / "proofs").mkdir(parents=True, exist_ok=True)
    entries = []
    names = args.drafts or sorted(by_draft)
    for i, name in enumerate(names, start=1):
        entry = by_draft.get(name)
        if entry is None: raise SystemExit(f"draft not in intake manifest: {name}")
        staged = (LAB / "lean/drafts" / name).read_bytes()
        if sha(staged) != entry["staged_sha256"]:
            raise SystemExit(f"staged draft hash drift: {name}")
        data, restored = export_one(name, staged, entry["original_sha256"])
        if not restored: raise SystemExit(f"export restore hash mismatch: {name}")
        (out / "proofs" / name).write_bytes(data)
        entries.append({"duo_ordinal": {"codec": "duo-meta-bijective-20/v1", "token": duo(i), "host_value": i},
                        "file": "proofs/" + name, "sha256": sha(data),
                        "target": entry["target"], "upstream_layout": "proofs/",
                        "lab_draft": "lean/drafts/" + name})
        print("EXPORT", name, flush=True)
    doc = {"schema": "wst-hodge-oma-export/v1", "source_manifest": _mp.name,
           "note": "Upstream-layout export for owner/associate submission. Not submitted by this script; upstream acceptance is upstream CI's decision (Lean 4.33.1 lint), independent of this lab's 4.35.0 replay.",
           "files": entries}
    (out / "submission-manifest.json").write_text(json.dumps(doc, indent=2) + "\n")
    if args.zip:
        zpath = out.with_suffix(".zip")
        with zipfile.ZipFile(zpath, "w", zipfile.ZIP_DEFLATED) as z:
            for p in sorted(out.rglob("*")):
                if p.is_file(): z.write(p, p.relative_to(out))
        print("zip", zpath, sha(zpath.read_bytes()))
    print("exported", len(entries), "files to", out)
    return 0

def frontier(mods, proved):
    """mods: stem -> {H:[...], target}; proved: set of node strings.
    Returns (closed, open_nodes) by composition fixpoint."""
    closed = set(proved)
    changed = True
    while changed:
        changed = False
        for stem, v in mods.items():
            hyps = {f"OMA.{stem}.{h}" for h in v["H"]}
            if hyps <= closed and v["target"] not in closed:
                closed.add(v["target"]); changed = True
    allnodes = [f"OMA.{s}.{h}" for s, v in mods.items() for h in v["H"]]
    return closed, [n for n in allnodes if n not in closed]

def cmd_frontier(_args):
    _mp, manifest = frontier_manifest()
    bundle = LAB / "witnesses" / manifest["bundle"]
    mods = {}
    def add_mod(stem, t):
        m = re.search(r"theorem main : (.+?) :=", t, re.S)
        tgt = " ".join(m.group(1).split()).split("→")[-1].strip() if m else None
        mods[stem] = {"H": re.findall(r"^def (H\d+) : Prop", t, re.M), "target": tgt}
    with zipfile.ZipFile(bundle) as z:
        for n in z.namelist():
            if n.startswith("OMAReductions/") and n.endswith(".lean"):
                add_mod(Path(n).stem, z.read(n).decode(errors="ignore"))
    dec30_bundle = LAB / "witnesses/oma-dec30-rationalhodge-bundle.zip"
    if dec30_bundle.exists():
        with zipfile.ZipFile(dec30_bundle) as z:
            for n in z.namelist():
                if n.startswith("R_wp_hodge_conjecture_") and n.endswith(".lean"):
                    add_mod(Path(n).stem, z.read(n).decode(errors="ignore"))
    proved = set()
    for p in sorted((LAB / "witnesses").glob("oma-*-manifest.json")):
        for d in json.loads(p.read_text()).get("staged_drafts", []):
            if d.get("draft") and d.get("target"):
                proved.add(d["target"])
    closed, open_nodes = frontier(mods, proved)
    print(json.dumps({"h_nodes_total": sum(len(v["H"]) for v in mods.values()),
                      "proved_directly": len(proved),
                      "closed_total": len(closed),
                      "root_closed": any("S_wp_hodge_conjecture.main" in c for c in closed),
                      "open_nodes": open_nodes}, indent=2))
    return 0

def main():
    ap = argparse.ArgumentParser(description=__doc__)
    sub = ap.add_subparsers(dest="cmd", required=True)
    sub.add_parser("check")
    p = sub.add_parser("intake"); p.add_argument("--pr", type=int, required=True); p.add_argument("--staging", required=True)
    p = sub.add_parser("export"); p.add_argument("--out", required=True); p.add_argument("--zip", action="store_true"); p.add_argument("drafts", nargs="*")
    sub.add_parser("frontier")
    a = ap.parse_args()
    return {"check": cmd_check, "intake": cmd_intake, "export": cmd_export, "frontier": cmd_frontier}[a.cmd](a)

if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except (urllib.error.URLError, TimeoutError) as e:
        print(f"upstream check unavailable: {e}", file=sys.stderr)
        raise SystemExit(2)
