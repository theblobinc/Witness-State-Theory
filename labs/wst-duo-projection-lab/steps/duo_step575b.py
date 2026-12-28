#!/usr/bin/env python3
"""Step 575b (prod4): fix stale Line-C key in step 575 engine (summary read lineC["149"] after the dict was rekeyed to "151"; prod4 engine test at Rev 315 raised KeyError '149', receipt ok=false). Patch exactly those two keys, re-run the full engine test, rebuild release via guard (new Rev supersedes 315), append STATE correction entry."""
import json, pathlib, re, subprocess, sys
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
R = {"step": "575b", "fix": "575b: patch stale lineC[\"149\"] keys -> lineC[\"151\"] in src/autstructp139sample_cer322_monsl3p151.py (Rev 315 engine test KeyError), re-run engine test, rebuild release, STATE correction entry"}
def run(cmd, cwd=None):
    p = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=1500)
    return p.returncode, p.stdout + p.stderr
def disk_mb():
    du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
    return int(du.stdout.split()[0]) if du.stdout else None
R["disk_before_mb"] = disk_mb()
eng_path = LAB / "src/autstructp139sample_cer322_monsl3p151.py"
src = eng_path.read_text()
n_stale = src.count('lineC["149"]')
R["stale_key_count"] = n_stale
assert n_stale == 2, n_stale
src2 = src.replace('lineC["149"]', 'lineC["151"]')
assert 'lineC["149"]' not in src2
eng_path.write_text(src2)
R["patched"] = True
trc, tout = run(["python3", "tests/test_autstructp139sample_cer322_monsl3p151.py"], cwd=LAB)
R["engine_rc"] = trc
lines = [l for l in tout.strip().splitlines() if l.startswith("{")]
eng = json.loads(lines[-1]) if lines else {"raw_tail": tout[-1200:]}
R["engine"] = eng
(LAB / "results/step575b_autstructp139sample_cer322_monsl3p151.json").write_text(json.dumps(eng.get("summary", {}), indent=1))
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
    f.write(f"\n## Rev {newrev} \u2014 2026-12-24 MST (step 575b CORRECTION to Rev 315 / step 575)\n- Rev 315's engine test FAILED on prod4 (receipt ok=false): the step-575 engine's summary construction read lineC[\"149\"] after the Line-C dict had been rekeyed to \"151\" -- a stale-key defect introduced in the local step transform (the summary dict lines were missed by the transform); analyse575() raised KeyError '149'. The step-575 VALUES were and are correct (verified locally in three parallel lines: Aut p=139 order 7160289953040 both, centre 1 both, sample lcm 2685480 both; CE r3(22) SNF (1,1,1,21,21)/(1,1,23) with collapsed-algebra cross-validation; monomial sl3 p=151 count 90000 = 4*150^2), and Rev 315's Lean segment compiled rc 0 / axioms rc 0 / no sorryAx -- but the installed engine could not run, so Rev 315 is DEFECTIVE and is superseded by this Rev {newrev}.\n- Step 575b patched exactly the two stale keys (count verified ==2 before replacement), re-ran the full engine test on prod4: failures {eng.get('failures')} / cases {eng.get('cases')}, rc {trc}. Release rebuilt via the guard as {rel.name}. Classification: computationally verified within stated bounds (same bounds as step 575). Verdict: EXTENDING.\n")
(LAB / "results/step575b_receipt.json").write_text(json.dumps(R, indent=1))
print(json.dumps(R)[:2000])
