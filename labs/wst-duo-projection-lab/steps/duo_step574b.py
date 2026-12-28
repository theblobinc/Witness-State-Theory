#!/usr/bin/env python3
"""Step 574b (prod4): fix stale Line-C key in step 574 engine (summary read lineC["139"] after the dict was rekeyed to "149"; prod4 engine test at Rev 313 raised KeyError '139', receipt ok=false). Patch exactly that one key, re-run the full engine test, rebuild release via guard (new Rev supersedes 313), append STATE correction entry."""
import json, pathlib, re, subprocess, sys
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
R = {"step": "574b", "fix": "574b: patch stale lineC[\"139\"] key -> lineC[\"149\"] in src/autstructp131sample_cer321_monsl3p149.py (Rev 313 engine test KeyError), re-run engine test, rebuild release, STATE correction entry"}
def run(cmd, cwd=None):
    p = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=1500)
    return p.returncode, p.stdout + p.stderr
def disk_mb():
    du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
    return int(du.stdout.split()[0]) if du.stdout else None
R["disk_before_mb"] = disk_mb()
eng_path = LAB / "src/autstructp131sample_cer321_monsl3p149.py"
src = eng_path.read_text()
n_stale = src.count('lineC["139"]["count"]')
R["stale_key_count"] = n_stale
assert n_stale == 1, n_stale
src2 = src.replace('lineC["139"]["count"]', 'lineC["149"]["count"]')
assert 'lineC["139"]' not in src2
eng_path.write_text(src2)
R["patched"] = True
trc, tout = run(["python3", "tests/test_autstructp131sample_cer321_monsl3p149.py"], cwd=LAB)
R["engine_rc"] = trc
lines = [l for l in tout.strip().splitlines() if l.startswith("{")]
eng = json.loads(lines[-1]) if lines else {"raw_tail": tout[-1200:]}
R["engine"] = eng
(LAB / "results/step574b_autstructp131sample_cer321_monsl3p149.json").write_text(json.dumps(eng.get("summary", {}), indent=1))
sys.path.insert(0, str(LAB / "src"))
from release_build import build_release_zip, nested_zip_entries
state0 = (LAB / "STATE.md").read_text()
revs0 = [int(x) for x in re.findall(r"Rev (\d+)", state0)]
newrev = max(revs0) + 1 if revs0 else 200
R["new_rev"] = newrev
rel = LAB / "releases" / f"duo-projection-lab-rev{newrev}.zip"
n = build_release_zip(LAB, rel)
R["clean_release"] = rel.name
R["clean_release_bytes"] = rel.stat().st_size
R["clean_release_files"] = n
R["clean_release_nested"] = nested_zip_entries(rel)
R["disk_after_mb"] = disk_mb()
ok = (trc == 0 and eng.get("failures") == 0 and R["clean_release_nested"] == [] and R["clean_release_bytes"] < 100_000_000)
R["ok"] = ok
with open(LAB / "STATE.md", "a") as f:
    f.write(f"\n## Rev {newrev} \u2014 2026-12-24 MST (step 574b CORRECTION to Rev 313 / step 574)\n- Rev 313's engine test FAILED on prod4 (receipt ok=false): the step-574 engine's summary construction read lineC[\"139\"][\"count\"] after the Line-C dict had been rekeyed to \"149\" -- a stale-key defect introduced in the local step transform; analyse574() raised KeyError '139'. The step-574 VALUES were and are correct (verified locally in three parallel lines: Aut p=131 order 5015041402800 both, centre 1 both, sample lcm 2247960 both; CE r3(21) SNF (1,1,1,20,20)/(1,1,22) with collapsed-algebra cross-validation; monomial sl3 p=149 count 87616 = 4*148^2), and Rev 313's Lean segment compiled rc 0 / axioms rc 0 / no sorryAx -- but the installed engine could not run, so Rev 313 is DEFECTIVE and is superseded by this Rev {newrev}.\n- Step 574b patched exactly the one stale key (count verified ==1 before replacement), re-ran the full engine test on prod4: failures {eng.get('failures')} / cases {eng.get('cases')}, rc {trc}. Release rebuilt via the guard as {rel.name}. Classification: computationally verified within stated bounds (same bounds as step 574). Verdict: EXTENDING.\n")
(LAB / "results/step574b_receipt.json").write_text(json.dumps(R, indent=1))
print(json.dumps(R)[:2000])
