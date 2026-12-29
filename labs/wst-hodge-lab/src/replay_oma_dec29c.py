#!/usr/bin/env python3
"""Replay the archived OMA Dec29c (lel) bundle against the staged lab drafts.

Rebuilds S + all OMAReductions modules from witnesses/oma-dec29c-lel-bundle.zip
(hash-pinned in witnesses/oma-dec29c-manifest.json), audits every reduction
`main` theorem, then compiles each staged proof draft in lean/drafts/ and
audits `OMA.solution`. The root statement S.main is admitted (sorry) by
design; a module qualifies only if its audited theorem does NOT depend on
sorryAx or any nonstandard axiom. Run from any cwd with a built Lean 4.35.0
Mathlib project, e.g.:
  python3 src/replay_oma_dec29c.py --project ../../campaign/wst435/proj435 \
    --lake ~/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lake \
    --receipt /tmp/oma-dec29c-replay-check.json
"""
import argparse, hashlib, json, os, re, subprocess, time, zipfile
from pathlib import Path

LAB = Path(__file__).resolve().parents[1]
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
S_SHA = "6954a057e3d9887865477bcf824615de844795b7ee87f69b761aa3e11f847ced"
BUNDLE = LAB / "witnesses/oma-dec29c-lel-bundle.zip"
MANIFEST = LAB / "witnesses/oma-dec29c-manifest.json"

def sha(b): return hashlib.sha256(b).hexdigest()

def topo(deps):
    order, seen, temp = [], set(), set()
    def visit(m):
        if m in seen: return
        if m in temp: raise SystemExit(f"import cycle at {m}")
        temp.add(m)
        for d in sorted(deps.get(m, ())): visit(d)
        temp.discard(m); seen.add(m); order.append(m)
    for m in sorted(deps): visit(m)
    return order

def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--project", type=Path, required=True)
    ap.add_argument("--lake", required=True)
    ap.add_argument("--receipt", type=Path, required=True)
    ap.add_argument("--build", type=Path, default=None, help="persistent build dir (default: temp under /tmp)")
    ap.add_argument("--timeout", type=int, default=900)
    ap.add_argument("--only-leaves", nargs="*", default=None)
    a = ap.parse_args()
    manifest = json.loads(MANIFEST.read_text())
    bundle_files = {f["path"]: f for f in manifest["bundle_files"]}
    if sha(BUNDLE.read_bytes()) != manifest["bundle_sha256"]:
        raise SystemExit("bundle hash mismatch vs manifest")
    project = a.project.resolve()
    lean_path = subprocess.check_output([a.lake, "env", "printenv", "LEAN_PATH"], cwd=project, text=True).strip()
    version = subprocess.check_output([a.lake, "env", "lean", "--version"], cwd=project, text=True).strip()
    assert "version 4.35.0" in version, version
    lean = subprocess.check_output([a.lake, "env", "which", "lean"], cwd=project, text=True).strip()
    import tempfile
    tmp_ctx = tempfile.TemporaryDirectory(prefix="wst-oma-dec29c-") if a.build is None else None
    build = Path(tmp_ctx.name) if tmp_ctx else a.build.resolve()
    build.mkdir(parents=True, exist_ok=True)
    env = dict(os.environ); env["LEAN_PATH"] = str(build) + os.pathsep + lean_path

    def run_lean(args, timeout):
        t = time.monotonic()
        try:
            p = subprocess.run([lean, *map(str, args)], cwd=build, env=env, capture_output=True, text=True, timeout=timeout)
            return {"exit_code": p.returncode, "seconds": round(time.monotonic()-t, 1), "output": (p.stdout + p.stderr)[-8000:]}
        except subprocess.TimeoutExpired:
            return {"exit_code": 124, "seconds": round(time.monotonic()-t, 1), "output": "TIMEOUT"}

    receipt = {"schema": "wst-hodge-oma-dec29c-replay/v1", "toolchain": version,
               "bundle_sha256": manifest["bundle_sha256"], "root_is_admitted": True,
               "dependencies": [], "main_audits": [], "leaves": []}
    with zipfile.ZipFile(BUNDLE) as z:
        s_data = z.read("OMAStatements/S_wp_hodge_conjecture.lean")
        assert sha(s_data) == S_SHA
        (build / "OMAStatements").mkdir(parents=True, exist_ok=True)
        (build / "OMAStatements/S_wp_hodge_conjecture.lean").write_bytes(s_data)
        dep_names = [n for n in z.namelist() if n.startswith("OMAReductions/") and n.endswith(".lean")]
        for n in dep_names:
            data = z.read(n)
            assert sha(data) == bundle_files[n]["sha256"], n
            (build / n).parent.mkdir(parents=True, exist_ok=True)
            (build / n).write_bytes(data)
    deps, hashes = {}, {}
    for n in dep_names:
        data = (build / n).read_bytes(); hashes[Path(n).stem] = sha(data)
        deps[Path(n).stem] = set(re.findall(r"^import\s+OMAReductions\.(\S+)", data.decode(), re.M))
    queue = [Path("OMAStatements/S_wp_hodge_conjecture.lean")] + [Path("OMAReductions") / (m + ".lean") for m in topo(deps)]
    for rel in queue:
        src = build / rel
        r = run_lean(["-o", src.with_suffix(".olean"), src], a.timeout)
        receipt["dependencies"].append({"module": str(rel), "sha256": sha(src.read_bytes()), **r})
        print("DEP", rel, r["exit_code"], flush=True)
        a.receipt.write_text(json.dumps(receipt, indent=2) + "\n")
        if r["exit_code"]: return 1
    audit_dir = build / "audit-mains"; audit_dir.mkdir(exist_ok=True)
    for rel in queue[1:]:
        stem, target = rel.stem, f"OMA.{rel.stem}.main"
        staged = (build / rel).read_bytes() + f"\n#print axioms {target}\n".encode()
        f = audit_dir / rel.name; f.write_bytes(staged)
        r = run_lean([f], a.timeout)
        reports = re.findall(r"'" + re.escape(target) + r"' depends on axioms: \[([^\]]*)\]", r["output"])
        no_ax = f"'{target}' does not depend on any axioms" in r["output"]
        ok = r["exit_code"] == 0 and (bool(reports) or no_ax) and all(set(x.strip() for x in x2.split(",") if x.strip()) <= ALLOWED for x2 in reports)
        receipt["main_audits"].append({"module": stem, "target": target, "axiom_audit_pass": ok, "axiom_reports": reports, **r})
        print("MAIN", stem, r["exit_code"], ok, flush=True)
        a.receipt.write_text(json.dumps(receipt, indent=2) + "\n")
        if not ok: return 1
    for entry in manifest["staged_drafts"]:
        name = entry.get("draft")
        if not name:
            continue  # duplicate_not_staged manifest record
        if a.only_leaves is not None and not any(s in name for s in a.only_leaves):
            continue
        src = LAB / "lean/drafts" / name
        data = src.read_bytes()
        assert sha(data) == entry["staged_sha256"], f"staged draft hash mismatch: {name}"
        r = run_lean([src], a.timeout)
        reports = re.findall(r"'OMA\.solution' depends on axioms: \[([^\]]*)\]", r["output"])
        no_ax = "'OMA.solution' does not depend on any axioms" in r["output"]
        ok = r["exit_code"] == 0 and (bool(reports) or no_ax) and all(set(x.strip() for x in x2.split(",") if x.strip()) <= ALLOWED for x2 in reports)
        receipt["leaves"].append({"leaf": name, "target": entry["target"], "staged_sha256": sha(data),
                                   "axiom_audit_pass": ok, "axiom_reports": reports, "qualified": ok, **r})
        print("LEAF", name, r["exit_code"], ok, flush=True)
        a.receipt.write_text(json.dumps(receipt, indent=2) + "\n")
    receipt["all_qualified"] = bool(receipt["leaves"]) and all(l["qualified"] for l in receipt["leaves"]) and all(m["axiom_audit_pass"] for m in receipt["main_audits"])
    a.receipt.write_text(json.dumps(receipt, indent=2) + "\n")
    if tmp_ctx: tmp_ctx.cleanup()
    return 0 if receipt["all_qualified"] else 1

if __name__ == "__main__":
    raise SystemExit(main())

