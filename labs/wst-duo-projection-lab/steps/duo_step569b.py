#!/usr/bin/env python3
"""Step 569b (prod4): fix the three conjunction theorems in
lean/AutStructP97SampleCeR316MonSl3P113.lean whose unicode operators
(\\u2227, \\u27e8, \\u27e9) landed as literal identifiers in step 569
(compile rc 1, sorryAx on autstruct_p97_agree / sample_p97_size /
ce_r316_snf). Replace the literal sequences with the real characters,
recompile, axiom-check all 15 theorems, append a STATE correction
entry for Rev 305 and a Rev 306 entry, rebuild the release via guard.
Engine results of step 569 are untouched (failures 0 / cases 9)."""
import json, pathlib, re, subprocess, sys

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": "569b"}

def run(cmd, cwd=None):
    p = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=1500)
    return p.returncode, p.stdout + p.stderr

def disk_mb():
    du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
    return int(du.stdout.split()[0]) if du.stdout else None

R["disk_before_mb"] = disk_mb()
seg_path = LAB / "lean" / "AutStructP97SampleCeR316MonSl3P113.lean"
txt = seg_path.read_text()
before = txt
for a, b in [(r"\u2227", "∧"), (r"\u27e8", "⟨"), (r"\u27e9", "⟩"),
             ("u2227", "∧"), ("u27e8", "⟨"), ("u27e9", "⟩")]:
    txt = txt.replace(a, b)
R["replacements_made"] = (txt != before)
R["remaining_bad"] = ("u2227" in txt) or ("u27e8" in txt) or ("u27e9" in txt) or (r"\u2227" in txt)
seg_path.write_text(txt)
theorems = re.findall(r"^theorem (\w+)", txt, re.M)
R["theorems"] = theorems
R["n_theorems"] = len(theorems)
crc, cout = run([LEAN, "lean/AutStructP97SampleCeR316MonSl3P113.lean"], cwd=LAB)
R["compile_rc"] = crc
R["compile_tail"] = cout.strip()[-800:]
ax_path = LAB / "lean" / "AutStructP97SampleCeR316MonSl3P113Axioms.lean"
ax_path.write_text(txt + "\n" + "\n".join(f"#print axioms DuoProj569.{t}" for t in theorems) + "\n")
arc, aout = run([LEAN, "lean/AutStructP97SampleCeR316MonSl3P113Axioms.lean"], cwd=LAB)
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
      and R["replacements_made"] and not R["remaining_bad"]
      and R["clean_release_nested"] == [] and len(theorems) == 15)
R["ok"] = ok
with open(LAB / "STATE.md", "a") as f:
    f.write(f"\n## Rev {newrev} — 2026-12-24 MST (step 569b, CORRECTION of Rev 305: the Rev 305 STATE entry's 'sorryAx absent' claim was WRONG — step 569's Lean segment landed with literal u2227/u27e8/u27e9 identifiers in place of the unicode conjunction/bracket characters in three theorems (autstruct_p97_agree, sample_p97_size, ce_r316_snf), giving compile rc 1 and sorryAx on exactly those three; the other 12 theorems were axiom-clean and the engine was failures 0 / cases 9 throughout. Step 569b replaced the literal sequences with the real characters in lean/AutStructP97SampleCeR316MonSl3P113.lean, recompiled rc {crc}, axiom rc {arc}, sorryAx present: {R['sorryAx_present']}, 15 theorems. All step-569 mathematical results (Aut p=97, CE r3(16), monomial sl3 p=113) stand as recorded at Rev 305. Classification: formally proved (Lean anchors, corrected). Verdict: EXTENDING (correction step; no new line).")
(LAB / "results/step569b_receipt.json").write_text(json.dumps(R, indent=1))
print(json.dumps(R)[:2400])
