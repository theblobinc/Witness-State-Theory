#!/usr/bin/env python3
"""Replay the OMA Dec30 rationalhodge intake against staged lab drafts.

Dependencies: S + the 21 Dec29c OMAReductions modules come from
witnesses/oma-dec29c-lel-bundle.zip; the 4 new Dec30 reduction modules
come from witnesses/oma-dec30-rationalhodge-bundle.zip (both hash-pinned
by their manifests). Audits the 4 new reduction `main` theorems, then
compiles each Dec30 staged draft and audits `OMA.solution`. Standard
axioms only; no heartbeat override. The big Dec30 leaves and the bridge
modules are intentionally not replayed as qualified leaves (see
docs/OMA_DEC30_RATIONALHODGE_INTAKE.md).
  python3 src/replay_oma_dec30.py --project ../../campaign/wst435/proj435 \
    --lake ~/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lake \
    --receipt /tmp/oma-dec30-replay-check.json
"""
import argparse, hashlib, json, os, re, subprocess, time, zipfile
from pathlib import Path

LAB = Path(__file__).resolve().parents[1]
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
S_SHA = "6954a057e3d9887865477bcf824615de844795b7ee87f69b761aa3e11f847ced"
BUNDLE29 = LAB / "witnesses/oma-dec29c-lel-bundle.zip"
MANIFEST29 = LAB / "witnesses/oma-dec29c-manifest.json"
BUNDLE30 = LAB / "witnesses/oma-dec30-rationalhodge-bundle.zip"
MANIFEST30 = LAB / "witnesses/oma-dec30-manifest.json"
NEW_REDUCTIONS = [
    "R_wp_hodge_conjecture_R2_H3_R3_H3_R1_H2_R1",
    "R_wp_hodge_conjecture_R3_H2_R1_H2_R1_H2_R1",
    "R_wp_hodge_conjecture_R3_H2_R1_H3_R2_H2_R1_H1_R1_H1_R1",
    "R_wp_hodge_conjecture_R3_H2_R1_H3_R2_H2_R1_H2_R1_H1_R1",
]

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

def audit_ok(out, target):
    reps = re.findall(r"'" + re.escape(target) + r"' depends on axioms: \[([^\]]*)\]", out)
    noax = f"'{target}' does not depend on any axioms" in out
    ok = (bool(reps) or noax) and all(
        set(x.strip() for x in s.split(",") if x.strip()) <= ALLOWED for s in reps)
    return ok, reps

def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--project", type=Path, required=True)
    ap.add_argument("--lake", required=True)
    ap.add_argument("--receipt", type=Path, required=True)
    ap.add_argument("--build", type=Path, default=None)
    ap.add_argument("--timeout", type=int, default=900)
    a = ap.parse_args()
    m29 = json.loads(MANIFEST29.read_text()); m30 = json.loads(MANIFEST30.read_text())
    assert sha(BUNDLE29.read_bytes()) == m29["bundle_sha256"]
    assert sha(BUNDLE30.read_bytes()) == m30["bundle_sha256"]
    bf29 = {f["path"]: f for f in m29["bundle_files"]}
    bf30 = {f["path"]: f for f in m30["bundle_files"]}
    project = a.project.resolve()
    lean_path = subprocess.check_output([a.lake, "env", "printenv", "LEAN_PATH"], cwd=project, text=True).strip()
    version = subprocess.check_output([a.lake, "env", "lean", "--version"], cwd=project, text=True).strip()
    assert "version 4.35.0" in version, version
    lean = subprocess.check_output([a.lake, "env", "which", "lean"], cwd=project, text=True).strip()
    import tempfile
    tmp = tempfile.TemporaryDirectory(prefix="wst-oma-dec30-") if a.build is None else None
    build = Path(tmp.name) if tmp else a.build.resolve(); build.mkdir(parents=True, exist_ok=True)
    env = dict(os.environ); env["LEAN_PATH"] = str(build) + os.pathsep + lean_path
    def run(args, timeout):
        t = time.monotonic()
        try:
            p = subprocess.run([lean, *map(str, args)], cwd=build, env=env, capture_output=True, text=True, timeout=timeout)
            return {"exit_code": p.returncode, "seconds": round(time.monotonic()-t, 1), "output": (p.stdout+p.stderr)[-8000:]}
        except subprocess.TimeoutExpired:
            return {"exit_code": 124, "seconds": round(time.monotonic()-t, 1), "output": "TIMEOUT"}
    receipt = {"schema": "wst-hodge-oma-dec30-replay/v1", "toolchain": version,
               "dependencies": [], "main_audits": [], "leaves": []}
    def save(): a.receipt.write_text(json.dumps(receipt, indent=2) + "\n")
    with zipfile.ZipFile(BUNDLE29) as z:
        s = z.read("OMAStatements/S_wp_hodge_conjecture.lean"); assert sha(s) == S_SHA
        (build / "OMAStatements").mkdir(parents=True, exist_ok=True)
        (build / "OMAStatements/S_wp_hodge_conjecture.lean").write_bytes(s)
        for n in z.namelist():
            if n.startswith("OMAReductions/") and n.endswith(".lean"):
                d = z.read(n); assert sha(d) == bf29[n]["sha256"], n
                (build / n).parent.mkdir(parents=True, exist_ok=True); (build / n).write_bytes(d)
    with zipfile.ZipFile(BUNDLE30) as z:
        for stem in NEW_REDUCTIONS:
            d = z.read(stem + ".lean"); assert sha(d) == bf30[stem + ".lean"]["sha256"], stem
            (build / "OMAReductions" / (stem + ".lean")).write_bytes(d)
    deps = {}
    for p in sorted((build / "OMAReductions").glob("*.lean")):
        deps[p.stem] = set(re.findall(r"^import\s+OMAReductions\.(\S+)", p.read_text(errors="ignore"), re.M))
    queue = [Path("OMAStatements/S_wp_hodge_conjecture.lean")] + [Path("OMAReductions")/(m+".lean") for m in topo(deps)]
    for rel in queue:
        src = build / rel; r = run(["-o", src.with_suffix(".olean"), src], a.timeout)
        receipt["dependencies"].append({"module": str(rel), "sha256": sha(src.read_bytes()), **r}); save()
        print("DEP", rel, r["exit_code"], flush=True)
        if r["exit_code"]: return 1
    ad = build / "audit-mains"; ad.mkdir(exist_ok=True)
    for stem in NEW_REDUCTIONS:
        target = f"OMA.{stem}.main"
        f = ad / (stem + ".lean")
        f.write_bytes((build / "OMAReductions" / (stem + ".lean")).read_bytes() + f"\n#print axioms {target}\n".encode())
        r = run([f], a.timeout); ok, reps = audit_ok(r["output"], target); ok = ok and r["exit_code"] == 0
        receipt["main_audits"].append({"module": stem, "target": target, "axiom_audit_pass": ok, "axiom_reports": reps, **r}); save()
        print("MAIN", stem, r["exit_code"], ok, flush=True)
        if not ok: return 1
    drafts = list(m30["staged_drafts"])
    repair_manifest = LAB / "witnesses/oma-dec30-repair-manifest.json"
    if repair_manifest.exists():
        drafts += json.loads(repair_manifest.read_text())["staged_drafts"]
    for entry in drafts:
        name = entry["draft"]; src = LAB / "lean/drafts" / name; data = src.read_bytes()
        assert sha(data) == entry["staged_sha256"], name
        r = run([src], a.timeout); ok, reps = audit_ok(r["output"], "OMA.solution"); ok = ok and r["exit_code"] == 0
        receipt["leaves"].append({"leaf": name, "target": entry["target"], "staged_sha256": sha(data),
                                   "axiom_audit_pass": ok, "axiom_reports": reps, "qualified": ok, **r}); save()
        print("LEAF", name, r["exit_code"], ok, flush=True)
    receipt["all_qualified"] = bool(receipt["leaves"]) and all(x["qualified"] for x in receipt["leaves"]) and all(x["axiom_audit_pass"] for x in receipt["main_audits"])
    save()
    if tmp: tmp.cleanup()
    return 0 if receipt["all_qualified"] else 1

if __name__ == "__main__":
    raise SystemExit(main())
