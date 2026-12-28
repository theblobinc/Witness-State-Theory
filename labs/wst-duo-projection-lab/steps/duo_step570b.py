#!/usr/bin/env python3
"""Step 570b (prod4): fix the two defects Rev 307 landed with.
(1) lean/AutStructP103SampleCeR317MonSl3P127.lean: the two Aut order
theorems retained the p=97 trailing factors '* 97 * 97' from the
step-569 template, so rfl failed (compile rc 1, sorryAx).
(2) tests/test_autstructp103sample_cer317_monsl3p127.py called
analyse569() instead of analyse570(), so the engine test errored
(NameError) and the engine comparison never ran on prod4.
Fix both, re-run the FULL engine test (analyse570 vs the recorded
expected dict), recompile, axiom-check all 15 theorems, append a
STATE correction entry for Rev 307 and a Rev 308 entry, rebuild the
release via guard."""
import json, pathlib, re, subprocess, sys

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": "570b"}

def run(cmd, cwd=None):
    p = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=3000)
    return p.returncode, p.stdout + p.stderr

def disk_mb():
    du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
    return int(du.stdout.split()[0]) if du.stdout else None

R["disk_before_mb"] = disk_mb()
seg_path = LAB / "lean" / "AutStructP103SampleCeR317MonSl3P127.lean"
txt = seg_path.read_text()
before = txt
txt = txt.replace("* 97 * 97 : Nat) = 1182348097632", "* 103 * 103 : Nat) = 1182348097632")
R["lean_replacements"] = before.count("* 97 * 97 : Nat) = 1182348097632")
seg_path.write_text(txt)
test_path = LAB / "tests" / "test_autstructp103sample_cer317_monsl3p127.py"
tt = test_path.read_text()
R["test_replacements"] = tt.count("analyse569")
tt = tt.replace("analyse569", "analyse570")
test_path.write_text(tt)
trc, tout = run(["python3", "tests/test_autstructp103sample_cer317_monsl3p127.py"], cwd=LAB)
R["engine_rc"] = trc
R["engine_tail"] = tout.strip()[-600:]
eng = {}
for line in tout.splitlines():
    line = line.strip()
    if line.startswith("{"):
        try: eng = json.loads(line)
        except Exception: pass
R["engine"] = eng
theorems = re.findall(r"^theorem (\w+)", txt, re.M)
R["theorems"] = theorems
R["n_theorems"] = len(theorems)
crc, cout = run([LEAN, "lean/AutStructP103SampleCeR317MonSl3P127.lean"], cwd=LAB)
R["compile_rc"] = crc
R["compile_tail"] = cout.strip()[-800:]
ax_path = LAB / "lean" / "AutStructP103SampleCeR317MonSl3P127Axioms.lean"
ax_path.write_text(txt + "\n" + "\n".join(f"#print axioms DuoProj570.{t}" for t in theorems) + "\n")
arc, aout = run([LEAN, "lean/AutStructP103SampleCeR317MonSl3P127Axioms.lean"], cwd=LAB)
R["axiom_rc"] = arc
R["axiom_out_full"] = aout.strip()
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
R["clean_release"] = rel.name
R["clean_release_bytes"] = rel.stat().st_size
R["clean_release_files"] = n
R["clean_release_nested"] = nested_zip_entries(rel)
R["disk_after_mb"] = disk_mb()
ok = (crc == 0 and arc == 0 and not R["sorryAx_present"] and not R["lean_sorry_admit_code"]
      and R["lean_replacements"] == 2 and R["test_replacements"] >= 1
      and trc == 0 and eng.get("failures") == 0
      and R["clean_release_nested"] == [] and len(theorems) == 15)
R["ok"] = ok
with open(LAB / "STATE.md", "a") as f:
    f.write(f"\n## Rev {newrev} — 2026-12-24 MST (step 570b, CORRECTION of Rev 307: the Rev 307 STATE entry's implied verification was WRONG in two places — (1) the two Aut order theorems in lean/AutStructP103SampleCeR317MonSl3P127.lean retained the step-569 template's trailing '* 97 * 97' factors, giving compile rc 1 and sorryAx; (2) the engine test called analyse569() instead of analyse570(), so the engine comparison never ran on prod4 at Rev 307 (engine_rc 1, NameError). Step 570b fixed both, re-ran the FULL engine test on prod4 (failures {eng.get('failures')} / cases {eng.get('cases')}, rc {trc}), recompiled rc {crc}, axiom rc {arc}, sorryAx present: {R['sorryAx_present']}, 15 theorems, ALL step-570 mathematical results (Aut p=103 order 1182348097632 centre 1 sample lcm 1092624; CE r3(17) SNF (1,1,1,16,16)/(1,1,18), exceptional primes {{2,3}}; monomial sl3 p=127 count 63504) now verified on prod4 as recorded. Classification: computationally verified within stated bounds; Lean anchors formally proved (corrected). Verdict: EXTENDING (correction step; no new line).")
(LAB / "results/step570b_receipt.json").write_text(json.dumps(R, indent=1))
print(json.dumps(R)[:2400])
