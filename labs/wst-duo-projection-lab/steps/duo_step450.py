#!/usr/bin/env python3
import json, pathlib, re, subprocess, zipfile
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
R = {"step": "450"}
state = (LAB/"STATE.md").read_text()
revs = [int(x) for x in re.findall(r"Rev (\d+)", state)]
newrev = max(revs)+1 if revs else 178
R["new_rev"] = newrev
# TODO audit: scan source/manuscript/docs, exclude STATE.md ledger, results, releases, .olean
pat = re.compile(r"\b(TODO|FIXME|XXX|PLACEHOLDER)\b")
hits = []
by_area = {}
for p in sorted(LAB.rglob("*")):
    if not p.is_file(): continue
    rel = str(p.relative_to(LAB))
    if rel.startswith(("releases/", "results/")) or p.suffix in {".olean", ".zip", ".pdf", ".png"}: continue
    if rel == "STATE.md": continue
    try: txt = p.read_text(errors="ignore")
    except Exception: continue
    for i, line in enumerate(txt.splitlines(), 1):
        if pat.search(line):
            area = rel.split("/")[0]
            by_area[area] = by_area.get(area, 0) + 1
            hits.append({"file": rel, "line": i, "text": line.strip()[:160]})
R["todo_total"] = len(hits)
R["todo_by_area"] = by_area
R["todo_manuscript"] = sum(1 for h in hits if h["file"].startswith("manuscript/"))
(LAB/"results/step450_todo_audit.json").write_text(json.dumps({"total": len(hits), "by_area": by_area, "hits": hits}, indent=1))
# manuscript build judged on log
man = LAB/"manuscript"
def run(cmd, cwd):
    return subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=300)
b = {"attempted": True}
try:
    p1 = run(["pdflatex", "-interaction=nonstopmode", "main.tex"], man)
    p2 = run(["pdflatex", "-interaction=nonstopmode", "main.tex"], man)
    log = (man/"main.log").read_text(errors="ignore") if (man/"main.log").exists() else ""
    errs = [l for l in log.splitlines() if l.startswith("!")]
    b.update(pass1_rc=p1.returncode, pass2_rc=p2.returncode, log_error_count=len(errs), log_errors=errs[:5], pdf_exists=(man/"main.pdf").exists(), judged_clean=(len(errs)==0 and (man/"main.pdf").exists()))
except Exception as e:
    b.update(error=str(e), judged_clean=False)
R["manuscript_build"] = b
# head v9
head = f"""## CURRENT STATE (head v9, installed step 450, 2026-12-23 PST)
- Lab: prod4 /datastore2/xavi-wg/math/wst-duo-projection-lab/ (authoritative).
- A.3 CLOSED IN FULL (step 448l): Lean Bareiss pivot count = final-form nonzero-row count (63 theorems, compile/axioms clean); engine check vs independent Fraction-RREF rank on 20,008 matrices, 0 failures (final-form = RREF-rank identification is the engine check, not a Lean theorem).
- Temporal-chain claims may cite the verified bridge for the Bareiss engine; other engines remain scoped to the ABSTRACT STACK MODEL.
- Adopted directive: A.1, A.2, A.3 CLOSED; B.4-B.10 discharged/anchored per ledger; B.11: head v9 + TODO audit (step 450: {len(hits)} placeholders lab-wide excluding STATE ledger/results/releases, {R['todo_manuscript']} in manuscript; full list results/step450_todo_audit.json) + release Rev {newrev}.
- Verdict (step 450): EXTENDING (B.11 consolidation; serves M(P,X,C) / priority temporal-reconstruction theorem).

"""
if "head v9" not in state:
    state = state.replace("# DUO Matrix Dimensional Projections Lab — STATE\n", "# DUO Matrix Dimensional Projections Lab — STATE\n\n"+head, 1)
    (LAB/"STATE.md").write_text(state)
R["head_installed"] = "head v9" in (LAB/"STATE.md").read_text()
# release zip
rel = LAB/"releases"/f"duo-projection-lab-rev{newrev}.zip"
rel.parent.mkdir(exist_ok=True)
with zipfile.ZipFile(rel, "w", zipfile.ZIP_DEFLATED) as z:
    for p in LAB.rglob("*"):
        if p.is_file() and rel != p and ".git" not in p.parts and p.suffix not in {".olean"}:
            z.write(p, p.relative_to(LAB))
R["release"] = str(rel); R["release_bytes"] = rel.stat().st_size
du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
R["disk_mb"] = du.stdout.split()[0] if du.stdout else None
with open(LAB/"STATE.md", "a") as f:
    f.write(f"\n## Rev {newrev} — 2026-12-23 PST (step 450, B.11 TODO audit)\n- TODO audit: {len(hits)} placeholders (by area {by_area}; manuscript {R['todo_manuscript']}); full list results/step450_todo_audit.json. Manuscript build judged_clean={b.get('judged_clean')}. Release: releases/duo-projection-lab-rev{newrev}.zip ({R['release_bytes']} bytes). Disk {R['disk_mb']} MB. Verdict: EXTENDING (B.11; M(P,X,C) / priority temporal-reconstruction).\n")
(LAB/"results/step450_receipt.json").write_text(json.dumps(R, indent=1))
print(json.dumps(R)[:2500])
