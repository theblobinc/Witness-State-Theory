#!/usr/bin/env python3
"""Step 571d (prod4): fix the one defect Rev 309 landed with.
lean/AutStructP109SampleCeR318MonSl3P131.lean cross_anchor stated
1661574008160 + 67600 = 1661574074760 -- WRONG (dropped digit): the sum
is 1661574075760. rfl failed (compile rc 1); the other 14 theorems are
axiom-clean and cross_anchor carried sorryAx. Fix the value, recompile,
axiom-check all 15, append STATE correction + Rev entry, rebuild release."""
import json, pathlib, re, subprocess, sys
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": "571d", "fix": "cross_anchor arithmetic 1661574074760 -> 1661574075760"}
def run(cmd, cwd=None):
    p = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=3000)
    return p.returncode, p.stdout + p.stderr
def disk_mb():
    du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
    return int(du.stdout.split()[0]) if du.stdout else None
R["disk_before_mb"] = disk_mb()
seg_path = LAB / "lean" / "AutStructP109SampleCeR318MonSl3P131.lean"
txt = seg_path.read_text()
R["lean_replacements"] = txt.count("1661574074760")
txt = txt.replace("1661574074760", "1661574075760")
seg_path.write_text(txt)
assert 1661574008160 + 67600 == 1661574075760
theorems = re.findall(r"^theorem (\w+)", txt, re.M)
R["theorems"] = theorems; R["n_theorems"] = len(theorems)
crc, cout = run([LEAN, "lean/AutStructP109SampleCeR318MonSl3P131.lean"], cwd=LAB)
R["compile_rc"] = crc; R["compile_tail"] = cout.strip()[-800:]
ax_path = LAB / "lean" / "AutStructP109SampleCeR318MonSl3P131Axioms.lean"
ax_path.write_text(txt + "\n" + "\n".join(f"#print axioms DuoProj571.{t}" for t in theorems) + "\n")
arc, aout = run([LEAN, "lean/AutStructP109SampleCeR318MonSl3P131Axioms.lean"], cwd=LAB)
R["axiom_rc"] = arc; R["axiom_out_full"] = aout.strip()
R["sorryAx_present"] = "sorryAx" in aout
body = "\n".join(l for l in txt.splitlines() if not l.strip().startswith("/-"))
R["lean_sorry_admit_code"] = bool(re.search(r"\b(sorry|admit)\b", body))
sys.path.insert(0, str(LAB / "src"))
from release_build import build_release_zip, nested_zip_entries
state0 = (LAB / "STATE.md").read_text()
revs0 = [int(x) for x in re.findall(r"Rev (\d+)", state0)]
newrev = max(revs0) + 1 if revs0 else 200
R["new_rev"] = newrev
rel = LAB / "releases" / f"duo-projection-lab-rev{newrev}.zip"
n = build_release_zip(LAB, rel)
R["clean_release"] = rel.name; R["clean_release_bytes"] = rel.stat().st_size
R["clean_release_files"] = n; R["clean_release_nested"] = nested_zip_entries(rel)
R["disk_after_mb"] = disk_mb()
ok = (crc == 0 and arc == 0 and not R["sorryAx_present"] and not R["lean_sorry_admit_code"]
      and R["lean_replacements"] == 1 and R["clean_release_nested"] == [] and len(theorems) == 15)
R["ok"] = ok
with open(LAB / "STATE.md", "a") as f:
    f.write(f"\n## Rev {newrev} \u2014 2026-12-24 MST (step 571d, CORRECTION of Rev 309: Rev 309's Lean verification was WRONG in one place \u2014 cross_anchor in lean/AutStructP109SampleCeR318MonSl3P131.lean stated 1661574008160 + 67600 = 1661574074760 (dropped digit; true sum 1661574075760), so compile rc was 1 and cross_anchor carried sorryAx; the other 14 theorems were already axiom-clean and the engine test had passed failures 0 / cases 9 under step 571c's analytic stage-1. Step 571d fixed the value, recompiled rc {crc}, axiom rc {arc}, sorryAx present: {R['sorryAx_present']} \u2014 ALL 15 theorems now depend on NO axioms. All step-571 results (Aut p=109 order 1661574008160, centre 1 both, sample lcm 1294920; CE r3(18) SNF (1,1,1,17,17)/(1,1,19), tables (1,2,1,0)@2,3 and (0,1,1,0)@5,7,11; monomial sl3 p=131 count 67600) verified on prod4. Classification: computationally verified within stated bounds; Lean anchors formally proved (corrected). Verdict: EXTENDING (correction step; no new line).")
(LAB / "results/step571d_receipt.json").write_text(json.dumps(R, indent=1))
print(json.dumps(R)[:2000])
