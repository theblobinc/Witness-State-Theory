#!/usr/bin/env python3
"""Stage Patrick Kelava's UNMERGED open-math-agents PR-branch files into the
WCAS L2S corpus area, verify against the source manifest, run the census
extension (area oma-pr-branches), and write the staging manifest + follow-up
crosslab note. work_id: wcas-pr-branches-stage-20261231. Stdlib only.
Peer material: staged as corpus/reference with attribution; NOT merged into
the main OMA corpus copy; nothing executed from the staged files."""
import os, sys, json, hashlib, shutil, importlib.util

TREE = "/datastore2/xavi-wg/math/Witness-State-Theory"
SRC = TREE + "/labs/wst-hodge-lab/upstream/open-math-agents-pr-branches"
SRC_MANIFEST = TREE + "/labs/wst-hodge-lab/upstream/open-math-agents-pr-branches-MANIFEST.json"
WCAS = TREE + "/labs/wst-arithmetic-synthesis-lab"
DST = WCAS + "/l2s-corpus/oma-open-math-agents-pr-branches"
CENSUS_DIR = WCAS + "/recursive-state/l2s-census"
NOTE = WCAS + "/recursive-state/crosslab-evidence/wcas-crosslab-20261231-l2s-pr-branches.md"

def sha256(p):
    h = hashlib.sha256()
    with open(p, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()

def main():
    with open(SRC_MANIFEST) as f:
        sm = json.load(f)
    files = sm["files"]
    assert sm["file_count"] == len(files) == 14, (sm.get("file_count"), len(files))
    os.makedirs(DST + "/proofs", exist_ok=True)
    os.makedirs(DST + "/reductions", exist_ok=True)
    staged = []
    for e in files:
        rel = e["path"]
        s = os.path.join(SRC, rel)
        d = os.path.join(DST, rel)
        shutil.copyfile(s, d)
        got = sha256(d)
        assert got == e["sha256"], (rel, got, e["sha256"])
        assert os.path.getsize(d) == e["size"]
        staged.append({
            "path": rel,
            "source": "patrickkelava1994-bot/open-math-agents PR head branch (fork of lefttosolve2/open-math-agents)",
            "source_prs": e["source_prs"],
            "source_branches": e["source_branches"],
            "branch_head_shas": e["branch_head_shas"],
            "sha256": got,
            "size": e["size"],
            "status": "UNMERGED",
        })
    # provenance README from the source set, copied verbatim (attribution intact)
    shutil.copyfile(SRC + "/README.md", DST + "/README.md")
    manifest = {
        "set": "open-math-agents wp-hodge-conjecture - Patrick Kelava PR-branch files (UNMERGED) - WCAS L2S corpus staging",
        "work_id": "wcas-pr-branches-stage-20261231",
        "staged_on": "2026-12-31",
        "status": "UNMERGED - peer material staged as corpus/reference only; not in upstream main; not merged into the main OMA corpus copy (l2s-corpus/oma-open-math-agents/); authorship stays with the credited authors; nothing executed from these files",
        "upstream_fork": sm.get("upstream_fork"),
        "upstream_repo": sm.get("upstream_repo"),
        "licence": sm.get("licence", "Apache-2.0"),
        "source_set": "labs/wst-hodge-lab/upstream/open-math-agents-pr-branches/ (source manifest open-math-agents-pr-branches-MANIFEST.json, file_count 14, total_bytes 446125)",
        "source_prs": ["402823", "405404", "406851"],
        "skipped": "PR #405430 - byte-duplicate resubmission of #405404 (per source README)",
        "file_count": len(staged),
        "total_bytes": sum(x["size"] for x in staged),
        "files": staged,
    }
    with open(DST + "/MANIFEST.json", "w") as f:
        json.dump(manifest, f, indent=1)
    # census extension, same instrument as the Dec 30 l2s census
    spec = importlib.util.spec_from_file_location("l2s_census", CENSUS_DIR + "/l2s_census.py")
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    rows = []
    for dp, dn, fn in os.walk(DST):
        dn.sort()
        for fnn in sorted(fn):
            if fnn.endswith(".lean"):
                rows.append(mod.census_file(os.path.join(dp, fnn), DST))
    stems = {}
    for r in rows:
        stems.setdefault(os.path.splitext(os.path.basename(r["path"]))[0], []).append(r["path"])
    edges = intra = 0
    for r in rows:
        r["area"] = "oma-pr-branches"
        for imp in r["imports"]:
            edges += 1
            if imp.split(".")[-1] in stems:
                intra += 1
    with open(CENSUS_DIR + "/oma-pr-branches.jsonl", "w") as fh:
        for r in rows:
            fh.write(json.dumps(r) + "\n")
    kinds = {}
    tot_decl = 0
    sorry_files = []
    hdefs = 0
    for r in rows:
        tot_decl += r["n_declarations"]
        hdefs += len(r["h_hypotheses"])
        for d in r["declarations"]:
            kinds[d["kind"]] = kinds.get(d["kind"], 0) + 1
        if r["sorry"] or r["admit"]:
            sorry_files.append({"path": r["path"], "sorry": r["sorry"], "admit": r["admit"]})
    proofs = [r for r in rows if r["path"].startswith("proofs/")]
    reds = [r for r in rows if r["path"].startswith("reductions/")]
    summary = {
        "area": "oma-pr-branches",
        "work_id": "wcas-pr-branches-stage-20261231",
        "files": len(rows),
        "bytes": sum(r["bytes"] for r in rows),
        "declarations": tot_decl,
        "declaration_kinds": kinds,
        "import_edges": edges,
        "intra_set_import_edges": intra,
        "h_hypothesis_defs": hdefs,
        "sorry_files": sorry_files,
        "per_subarea": {
            "proofs": {"files": len(proofs), "bytes": sum(r["bytes"] for r in proofs),
                       "declarations": sum(r["n_declarations"] for r in proofs)},
            "reductions": {"files": len(reds), "bytes": sum(r["bytes"] for r in reds),
                           "declarations": sum(r["n_declarations"] for r in reds)},
        },
    }
    with open(CENSUS_DIR + "/oma-pr-branches-summary.json", "w") as f:
        json.dump(summary, f, indent=1)
    print(json.dumps({"staged_files": len(staged), "total_bytes": manifest["total_bytes"],
                      "manifest_sha256": sha256(DST + "/MANIFEST.json"),
                      "census": summary}, indent=1))

if __name__ == "__main__":
    main()
