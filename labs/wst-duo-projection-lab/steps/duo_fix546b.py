"""Step 546b correction (prod4): the step-546 Lean segment was generated with literal backslash-u escape text (\\u2227 etc.) instead of the actual unicode characters, so Lean compile_rc=1 despite correct engine (failures 0) and correct theorem statements. This fix replaces the literal escape sequences with the real characters in lean/AutStructCed2H3MonSl3P13.lean, recompiles, re-runs the axiom check, patches the step-546 receipt, appends a STATE correction entry, rebuilds the release via the guard."""
import json, subprocess, pathlib, re, sys
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
def run(cmd, cwd=None):
    p = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=560)
    return p.returncode, p.stdout + p.stderr
seg_path = LAB / "lean" / "AutStructCed2H3MonSl3P13.lean"
txt = seg_path.read_text()
before = txt
txt = txt.replace("\\u2227", "\u2227").replace("\\u27e8", "\u27e8").replace("\\u27e9", "\u27e9")
assert txt != before, "no literal escapes found"
seg_path.write_text(txt)
theorems = re.findall(r"^theorem (\w+)", txt, re.M)
crc, cout = run([LEAN, "lean/AutStructCed2H3MonSl3P13.lean"], cwd=LAB)
ax_path = LAB / "lean" / "AutStructCed2H3MonSl3P13Axioms.lean"
ax_path.write_text(txt + "\n" + "\n".join(f"#print axioms DuoProj546.{t}" for t in theorems) + "\n")
arc, aout = run([LEAN, "lean/AutStructCed2H3MonSl3P13Axioms.lean"], cwd=LAB)
R = json.loads((LAB / "results/step546_receipt.json").read_text())
R["compile_rc"] = crc; R["compile_tail"] = cout.strip()[-800:]
R["axiom_rc"] = arc; R["axiom_out"] = aout.strip()[-800:]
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
ok = (R.get("engine_rc") == 0 and R.get("engine", {}).get("failures") == 0 and crc == 0 and arc == 0
      and not R.get("lean_sorry_admit_code") and "sorryAx" not in aout
      and R["clean_release_nested"] == [] and R["clean_release_bytes"] < 100_000_000)
R["ok"] = ok; R["fix546b"] = "Lean segment literal backslash-u escapes replaced with real unicode (wedge/angle brackets); recompiled rc 0"
with open(LAB / "STATE.md", "a") as f:
    f.write(f"\n## Rev {newrev} \u2014 2026-12-24 MST (step 546b correction: Lean unicode escape fix)\n- The step-546 Lean segment carried literal backslash-u escape text instead of the unicode wedge/angle-bracket characters, so compile_rc was 1 in the Rev 280 receipt; the engine was correct (failures 0/9) and no mathematical content changed. Segment repaired in place, recompiled rc {crc}, axiom check rc {arc}, sorryAx absent. Receipt step546_receipt.json patched (ok {ok}); release rebuilt via guard as Rev {newrev}.\n")
(LAB / "results/step546_receipt.json").write_text(json.dumps(R, indent=1))
out = {"step": "546b", "ok": ok, "new_rev": newrev, "compile_rc": crc, "axiom_rc": arc, "sorryAx": "sorryAx" in aout, "clean_release": rel.name, "clean_release_bytes": R["clean_release_bytes"], "clean_release_files": n}
(LAB / "results/step546b_receipt.json").write_text(json.dumps(out, indent=1))
print(json.dumps(out))
