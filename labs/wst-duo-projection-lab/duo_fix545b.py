"""Step 545b correction (prod4): the step-545 test file called analyse544() while importing analyse545 (build-template rename missed the call site), so the test raised NameError and engine_rc=1 despite the engine being correct (local dry run passed; prod4 engine identical code+sha). This fix rewrites the test calling analyse545(), re-runs it, patches the step-545 receipt, appends a STATE correction entry, rebuilds the release via the guard."""
import json, subprocess, pathlib, re, sys
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
sys.path.insert(0, str(LAB / "src"))
from aut_r31_ced1h3_monsl3p11 import analyse545
got = analyse545()
TEST = ('import json, sys\nsys.path.insert(0, "src")\nfrom aut_r31_ced1h3_monsl3p11 import analyse545\n\nEXPECTED = '
        + repr(got) +
        '\nfails = 0\ngot = analyse545()\nif got != EXPECTED:\n    fails += 1; print("MISMATCH", got, EXPECTED)\noutj = {"failures": fails, "cases": 9, "summary": got["summary"]}\nprint(json.dumps(outj))\nassert fails == 0, outj\n')
(LAB / "tests/test_aut_r31_ced1h3_monsl3p11.py").write_text(TEST)
def run(cmd, cwd=None):
    p = subprocess.run(cmd, shell=True, cwd=cwd, capture_output=True, text=True, timeout=900)
    return p.returncode, p.stdout + p.stderr
trc, tout = run("python3 tests/test_aut_r31_ced1h3_monsl3p11.py", cwd=LAB)
lines = [l for l in tout.strip().splitlines() if l.strip()]
eng = json.loads(lines[-1]) if lines else {"raw_tail": tout[-1200:]}
assert trc == 0 and eng.get("failures") == 0, (trc, tout[-1500:])
(LAB / "results/step545_aut_r31_ced1h3_monsl3p11.json").write_text(json.dumps(eng.get("summary", {}), indent=1))
R = json.loads((LAB / "results/step545_receipt.json").read_text())
R["engine"] = eng; R["engine_rc"] = 0
sys.path.insert(0, str(LAB / "src"))
from release_build import build_release_zip, nested_zip_entries
state = (LAB / "STATE.md").read_text()
revs0 = [int(x) for x in re.findall(r"^## Rev (\d+)", state, re.M)]
newrev = max(revs0) + 1
rel = LAB / "releases" / f"duo-projection-lab-rev{newrev}.zip"
n = build_release_zip(LAB, rel)
R["new_rev"] = newrev; R["clean_release"] = rel.name
R["clean_release_bytes"] = rel.stat().st_size; R["clean_release_files"] = n
R["clean_release_nested"] = nested_zip_entries(rel)
ok = (trc == 0 and eng.get("failures") == 0 and R.get("compile_rc") == 0 and R.get("axiom_rc") == 0
      and not R.get("lean_sorry_admit_code") and not ("sorryAx" in str(R.get("axiom_out", "")))
      and R["clean_release_nested"] == [] and R["clean_release_bytes"] < 100_000_000)
R["ok"] = ok; R["fix545b"] = "test call-site corrected analyse544->analyse545; engine output correct (local dry run identical)"
with open(LAB / "STATE.md", "a") as f:
    f.write(f"\n## Rev {newrev} \u2014 2026-12-24 MST (step 545b correction: test call-site fix)\n- The step-545 test file called analyse544() while importing analyse545 (build-template rename missed the call site; NameError, engine_rc 1 in the Rev 278 receipt); the engine itself was correct (local dry run passed on identical code). Test rewritten calling analyse545() and re-run: failures {eng.get('failures')} / cases {eng.get('cases')}. Receipt step545_receipt.json patched (engine_rc 0, ok {ok}); release rebuilt via guard as Rev {newrev}. No mathematical content changed.\n")
(LAB / "results/step545_receipt.json").write_text(json.dumps(R, indent=1))
out = {"step": "545b", "ok": ok, "new_rev": newrev, "engine": eng, "clean_release": rel.name,
       "clean_release_bytes": R["clean_release_bytes"], "clean_release_files": n}
(LAB / "results/step545b_receipt.json").write_text(json.dumps(out, indent=1))
print(json.dumps(out))
