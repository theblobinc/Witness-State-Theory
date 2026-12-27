#!/usr/bin/env python3
import json, pathlib, re, subprocess, zipfile
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": "453b", "fix": "Lean layer: effDim_le_length cons case via by_cases+simp+omega (simp_all made no progress); lt_of_le_of_lt replaced by omega (unknown identifier in core Lean 4.35.0)"}
seg_path = LAB / "lean" / "NumericalObservability.lean"
seg = seg_path.read_text()
old1 = """    simp only [effDim, List.length_cons]
    split <;> simp_all <;> omega"""
new1 = """    have h := ih tol
    simp only [effDim, List.length_cons]
    by_cases h2 : tol < s <;> simp [h2] <;> omega"""
assert old1 in seg
seg = seg.replace(old1, new1)
old2 = "        have : t1 < s := lt_of_le_of_lt h this"
new2 = "        have : t1 < s := by omega"
assert old2 in seg
seg = seg.replace(old2, new2)
seg_path.write_text(seg)
theorems = re.findall(r"^theorem (\w+)", seg, re.M)
R["theorems"] = theorems
ax_path = LAB / "lean" / "NumericalObservabilityAxioms.lean"
ax_path.write_text(seg + "\n" + "\n".join(f"#print axioms DuoProj453.{t}" for t in theorems) + "\n")

def run(cmd):
    p = subprocess.run(cmd, cwd=LAB, capture_output=True, text=True, timeout=560)
    return p.returncode, p.stdout + p.stderr

crc, cout = run([LEAN, "lean/NumericalObservability.lean"])
R["compile_rc"] = crc
R["compile_tail"] = cout.strip()[-800:]
arc, aout = run([LEAN, "lean/NumericalObservabilityAxioms.lean"])
R["axiom_rc"] = arc
R["axiom_out"] = aout.strip()[-900:]
R["axiom_bad"] = [ln[:200] for ln in aout.splitlines() if "sorryAx" in ln or "error" in ln.lower()][:10]
R["ok"] = (crc == 0 and arc == 0 and not R["axiom_bad"])
recp = LAB / "results" / "step453_receipt.json"
rec = json.loads(recp.read_text())
rec.update({"compile_rc": crc, "compile_tail": R["compile_tail"], "axiom_rc": arc,
            "axiom_bad": R["axiom_bad"], "axiom_out": R["axiom_out"], "ok": R["ok"],
            "fix_453b": R["fix"]})
# rebuild release so the corrected Lean ships in the current Rev zip
newrev = rec.get("new_rev", 181)
rel = LAB / "releases" / f"duo-projection-lab-rev{newrev}.zip"
with zipfile.ZipFile(rel, "w", zipfile.ZIP_DEFLATED) as z:
    for p in LAB.rglob("*"):
        if p.is_file() and rel != p and ".git" not in p.parts and p.suffix not in {".olean"}:
            z.write(p, p.relative_to(LAB))
rec["release_bytes"] = rel.stat().st_size
R["release_bytes"] = rec["release_bytes"]
recp.write_text(json.dumps(rec, indent=1))
du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
R["disk_mb"] = du.stdout.split()[0] if du.stdout else None
with open(LAB / "STATE.md", "a") as f:
    f.write(f"\n## Step 453 correction (453b) — 2026-12-23 PST\n- Step 453's Lean segment failed its first compile (rc 1): effDim_le_length's `split <;> simp_all` made no progress in one branch, and `lt_of_le_of_lt` is not a core-Lean 4.35.0 identifier. Fixed at the Lean layer (by_cases + simp + omega; omega for the transitivity step): compile rc {crc}, axiom rc {arc}, bad {R['axiom_bad'][:3]}; amended results/step453_receipt.json ok={R['ok']}; Rev {newrev} zip rebuilt with the corrected segment ({R['release_bytes']} bytes). Disk {R['disk_mb']} MB.\n")
(LAB / "results/step453b_receipt.json").write_text(json.dumps(R, indent=1))
print(json.dumps(R)[:2000])
