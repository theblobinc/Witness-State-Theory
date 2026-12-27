#!/usr/bin/env python3
import json, pathlib, re, subprocess, zipfile
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": "454b", "fix": "Lean layer: `by decide` over forall x : Bool x Bool x Bool fails Decidable synthesis in core Lean 4.35.0; replaced with explicit finite case splits (obtain + cases on all Bool components, closed by rfl / exact pair of rfl)"}
seg_path = LAB / "lean" / "LieInvariantWitness.lean"
seg = seg_path.read_text()
repls = [
("""theorem H_central_left : forall x : V, br Hvec x = (false, false, false) := by decide""",
 """theorem H_central_left : forall x : V, br Hvec x = (false, false, false) := by
  intro x
  obtain ⟨a, b, c⟩ := x
  cases a <;> cases b <;> cases c <;> rfl"""),
("""theorem H_central_right : forall x : V, br x Hvec = (false, false, false) := by decide""",
 """theorem H_central_right : forall x : V, br x Hvec = (false, false, false) := by
  intro x
  obtain ⟨a, b, c⟩ := x
  cases a <;> cases b <;> cases c <;> rfl"""),
("""theorem bracket_in_H_line : forall x y : V,
    (br x y).1 = false ∧ (br x y).2.1 = false := by decide""",
 """theorem bracket_in_H_line : forall x y : V,
    (br x y).1 = false ∧ (br x y).2.1 = false := by
  intro x y
  obtain ⟨a, b, c⟩ := x
  obtain ⟨d, e, f⟩ := y
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;>
    exact ⟨rfl, rfl⟩"""),
("""theorem bracket_self_zero : forall x : V, br x x = (false, false, false) := by decide""",
 """theorem bracket_self_zero : forall x : V, br x x = (false, false, false) := by
  intro x
  obtain ⟨a, b, c⟩ := x
  cases a <;> cases b <;> cases c <;> rfl"""),
]
for old, new in repls:
    assert old in seg, old[:60]
    seg = seg.replace(old, new)
seg_path.write_text(seg)
theorems = re.findall(r"^theorem (\w+)", seg, re.M)
R["theorems"] = theorems
ax_path = LAB / "lean" / "LieInvariantWitnessAxioms.lean"
ax_path.write_text(seg + "\n" + "\n".join(f"#print axioms DuoProj454.{t}" for t in theorems) + "\n")

def run(cmd):
    p = subprocess.run(cmd, cwd=LAB, capture_output=True, text=True, timeout=560)
    return p.returncode, p.stdout + p.stderr

crc, cout = run([LEAN, "lean/LieInvariantWitness.lean"])
R["compile_rc"] = crc
R["compile_tail"] = cout.strip()[-800:]
arc, aout = run([LEAN, "lean/LieInvariantWitnessAxioms.lean"])
R["axiom_rc"] = arc
R["axiom_out"] = aout.strip()[-900:]
R["axiom_bad"] = [ln[:200] for ln in aout.splitlines() if "sorryAx" in ln or "error" in ln.lower()][:10]
R["ok"] = (crc == 0 and arc == 0 and not R["axiom_bad"])
recp = LAB / "results" / "step454_receipt.json"
rec = json.loads(recp.read_text())
rec.update({"compile_rc": crc, "compile_tail": R["compile_tail"], "axiom_rc": arc,
            "axiom_bad": R["axiom_bad"], "axiom_out": R["axiom_out"], "ok": R["ok"],
            "fix_454b": R["fix"]})
newrev = rec.get("new_rev", 182)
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
    f.write(f"\n## Step 454 correction (454b) — 2026-12-23 PST\n- Step 454's Lean segment failed its first compile (rc 1): `by decide` over ∀ x : Bool×Bool×Bool has no Decidable instance in core Lean 4.35.0, and the failed theorems fell back to sorryAx in the axiom file. Fixed at the Lean layer (explicit finite case splits closed by rfl): compile rc {crc}, axiom rc {arc}, bad {R['axiom_bad'][:3]}; amended results/step454_receipt.json ok={R['ok']}; Rev {newrev} zip rebuilt with the corrected segment ({R['release_bytes']} bytes). Disk {R['disk_mb']} MB.\n")
(LAB / "results/step454b_receipt.json").write_text(json.dumps(R, indent=1))
print(json.dumps(R)[:2000])
