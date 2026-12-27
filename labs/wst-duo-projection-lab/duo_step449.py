#!/usr/bin/env python3
import json, pathlib, re, subprocess, zipfile, os
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
R = {"step": "449"}
# verify 448l receipt
rec448 = json.loads((LAB/"results/step448l_receipt.json").read_text())
R["r448_compile_rc"]=rec448.get("compile_rc"); R["r448_axiom_rc"]=rec448.get("axiom_rc")
R["r448_engine_tests"]=rec448.get("engine_tests"); R["r448_engine_fails"]=rec448.get("engine_fails")
state = (LAB/"STATE.md").read_text()
revs = [int(x) for x in re.findall(r"Rev (\d+)", state)]
newrev = max(revs)+1 if revs else 159
R["new_rev"]=newrev
head = f"""## CURRENT STATE (head v8, installed step 449, 2026-12-23 PST)
- Lab: prod4 /datastore2/xavi-wg/math/wst-duo-projection-lab/ (authoritative).
- A.3 CLOSED IN FULL (step 448l, job 20261223T231504Z-f16dff327b rc 0): Lean bareissPivotsGE_length_eq_rankBareiss — Bareiss pivot count = final-form nonzero-row count (63 theorems, compile rc 0, axiom inspection clean, no sorryAx). Engine check: pivot count = final-form rows = independent Fraction-RREF rank on 20,008 matrices, 0 failures. Scope honesty: the final-form = RREF-rank identification is the engine check, not a Lean theorem.
- Temporal-chain claims may now cite the verified bridge for the Bareiss engine (supersedes head v7 scoping for that engine); claims about other engines remain scoped to the ABSTRACT STACK MODEL until their own bridge is verified.
- Adopted directive: A.1, A.2, A.3 all CLOSED; B.4-B.10 discharged/anchored per ledger; B.11 consolidation is this step (head v8 + manuscript wording + release Rev {newrev}).
- Verdict (step 449): EXTENDING (B.11 consolidation; serves M(P,X,C) / priority temporal-reconstruction theorem).

"""
if "head v8" not in state:
    state = state.replace("# DUO Matrix Dimensional Projections Lab — STATE\n", "# DUO Matrix Dimensional Projections Lab — STATE\n\n"+head, 1)
    (LAB/"STATE.md").write_text(state)
R["head_installed"] = "head v8" in (LAB/"STATE.md").read_text()
# manuscript wording patch
patched=[]
for tex in (LAB/"manuscript").rglob("*.tex"):
    t=tex.read_text(errors="ignore")
    orig=t
    t=t.replace("scoped to the abstract stack model", "supported for the Bareiss engine by the verified pivot-count bridge (step 448l); other engines remain scoped to the abstract stack model")
    t=t.replace("ABSTRACT STACK MODEL", "ABSTRACT STACK MODEL (Bareiss engine excepted: bridge verified, step 448l)")
    if t!=orig:
        tex.write_text(t); patched.append(str(tex.relative_to(LAB)))
R["manuscript_patched"]=patched
# manuscript build judged on log
man=LAB/"manuscript"
def run(cmd, cwd):
    return subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=300)
b={"attempted":True}
try:
    p1=run(["pdflatex","-interaction=nonstopmode","main.tex"], man)
    p2=run(["pdflatex","-interaction=nonstopmode","main.tex"], man)
    log=(man/"main.log").read_text(errors="ignore") if (man/"main.log").exists() else ""
    errs=[l for l in log.splitlines() if l.startswith("!")]
    b.update(pass1_rc=p1.returncode, pass2_rc=p2.returncode, log_error_count=len(errs), log_errors=errs[:5], pdf_exists=(man/"main.pdf").exists(), judged_clean=(len(errs)==0 and (man/"main.pdf").exists()))
except Exception as e:
    b.update(error=str(e), judged_clean=False)
R["manuscript_build"]=b
# release zip
rel=LAB/"releases"/f"duo-projection-lab-rev{newrev}.zip"
rel.parent.mkdir(exist_ok=True)
skip={".git"}
with zipfile.ZipFile(rel,"w",zipfile.ZIP_DEFLATED) as z:
    for p in LAB.rglob("*"):
        if p.is_file() and rel!=p and not any(s in p.parts for s in skip) and p.suffix not in {".olean"}:
            z.write(p, p.relative_to(LAB))
R["release"]=str(rel); R["release_bytes"]=rel.stat().st_size
# disk
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True)
R["disk_mb"]=du.stdout.split()[0] if du.stdout else None
# ledger entry
with open(LAB/"STATE.md","a") as f:
    f.write(f"\n## Rev {newrev} — 2026-12-23 PST (step 449, B.11 follow-on)\n- Head v8 installed: A.3 closed in full (448l); temporal claims unscoped for the Bareiss engine with scope honesty retained. Manuscript patched files: {patched}; build judged_clean={b.get('judged_clean')}. Release: releases/duo-projection-lab-rev{newrev}.zip ({R['release_bytes']} bytes). Disk {R['disk_mb']} MB. Verdict: EXTENDING (B.11; M(P,X,C) / priority temporal-reconstruction).\n")
(LAB/"results/step449_receipt.json").write_text(json.dumps(R,indent=1))
print(json.dumps(R)[:2500])
