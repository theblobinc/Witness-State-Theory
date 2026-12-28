#!/usr/bin/env python3
"""Step 576b (prod4): fix sample-step off-by-one in step 576 engine (analyse used sample_step=10868597235, yielding 1000 samples at p=149, while the verified local lines, the installed test, the Lean anchor and STATE head v137 all use order//1000 = 10868597234, yielding 1001 samples; prod4 engine test at Rev 317 failed 1/9 on sample size only, receipt ok=false). Patch exactly those two sample_step literals, re-run the full engine test, rebuild release via guard (new Rev supersedes 317), append STATE correction entry."""
import json, pathlib, re, subprocess, sys
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
R = {"step": "576b", "fix": "576b: patch sample_step 10868597235 -> 10868597234 (= order//1000 at p=149) in src/autstructp149sample_cer323_monsl3p157.py (Rev 317 engine test failed 1/9: sample 1000 vs expected 1001), re-run engine test, rebuild release, STATE correction entry"}
def run(cmd, cwd=None):
    p = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=1500)
    return p.returncode, p.stdout + p.stderr
def disk_mb():
    du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
    return int(du.stdout.split()[0]) if du.stdout else None
R["disk_before_mb"] = disk_mb()
eng_path = LAB / "src/autstructp149sample_cer323_monsl3p157.py"
src = eng_path.read_text()
n_stale = src.count("10868597235")
R["stale_literal_count"] = n_stale
assert n_stale == 2, n_stale
src2 = src.replace("10868597235", "10868597234")
assert "10868597235" not in src2
eng_path.write_text(src2)
R["patched"] = True
trc, tout = run(["python3", "tests/test_autstructp149sample_cer323_monsl3p157.py"], cwd=LAB)
R["engine_rc"] = trc
lines = [l for l in tout.strip().splitlines() if l.startswith("{")]
eng = json.loads(lines[-1]) if lines else {"raw_tail": tout[-1200:]}
R["engine"] = eng
(LAB / "results/step576b_autstructp149sample_cer323_monsl3p157.json").write_text(json.dumps(eng.get("summary", {}), indent=1))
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
    f.write(f"\n## Rev {newrev} \u2014 2026-12-24 MST (step 576b CORRECTION to Rev 317 / step 576)\n- Rev 317's engine test FAILED on prod4 (receipt ok=false, failures 1 / cases 9): the step-576 engine's analyse() used sample_step=10868597235 at p=149, yielding 1000 deterministic samples, while the verified local lines, the installed test expectation, the Lean sample-size anchor and STATE head v137 all use order//1000 = 10868597234, yielding 1001 samples. Every other summary field agreed exactly (order 10868597234400 both, centre 1 both, sample lcm 3307800 = 149*22200 both; CE r3(23) SNF (1,1,1,22,22)/(1,1,24); monomial sl3 p=157 count 97344 = 4*156^2), and Rev 317's Lean segment compiled rc 0 / axioms rc 0 / no sorryAx -- but the installed engine disagreed with its own test, so Rev 317 is DEFECTIVE and is superseded by this Rev {newrev}.\n- Step 576b patched exactly the two sample_step literals (count verified ==2 before replacement), re-ran the full engine test on prod4: failures {eng.get('failures')} / cases {eng.get('cases')}, rc {trc}. Release rebuilt via the guard as {rel.name}. Classification: computationally verified within stated bounds (same bounds as step 576). Verdict: EXTENDING.\n")
(LAB / "results/step576b_receipt.json").write_text(json.dumps(R, indent=1))
print(json.dumps(R)[:2000])
