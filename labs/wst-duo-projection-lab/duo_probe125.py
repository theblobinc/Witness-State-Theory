#!/usr/bin/env python3
"""Probe: core-Lean list-pigeonhole variants for step 125 (Dim129)."""
import os, json, subprocess
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
os.makedirs(os.path.join(LAB, "results/probe125"), exist_ok=True)
VARIANTS = {
"v1_subperm": r'''
theorem pigeon_list (f : Nat → Nat) (N M : Nat)
    (hinj : ∀ i, i < N → ∀ j, j < N → f i = f j → i = j)
    (hb : ∀ i, i < N → f i < M) : N ≤ M := by
  have hnodup : ((List.range N).map f).Nodup := by
    apply List.Nodup.map_on _ (List.nodup_range N)
    intro x hx y hy hxy
    simp only [List.mem_range] at hx hy
    exact hinj x hx y hy hxy
  have hsub : (List.range N).map f ⊆ List.range M := by
    intro z hz
    simp only [List.mem_map, List.mem_range] at hz
    obtain ⟨i, hi, rfl⟩ := hz
    exact List.mem_range.mpr (hb i hi)
  have hle := List.Subperm.length_le (hnodup.subperm hsub)
  simpa using hle
''',
"v2_modeq": r'''
theorem modeq_bracket (p a c a' c' : Nat)
    (ha : a ≡ a' [MOD p]) (hc : c ≡ c' [MOD p]) :
    2 * a * c ≡ 2 * a' * c' [MOD p] :=
  (ha.mul hc).mul_left 2
''',
"v3_nodup_names": r'''
#check @List.Nodup.map_on
#check @List.nodup_range
#check @List.Nodup.subperm
#check @List.Subperm.length_le
#check @Nat.ModEq.mul
#check @Nat.ModEq.mul_left
''',
}
R = {}
for name, code in VARIANTS.items():
    p = os.path.join(LAB, "results/probe125", name + ".lean")
    open(p, "w").write(code)
    r = subprocess.run([LEAN, p], capture_output=True, text=True)
    R[name] = {"rc": r.returncode, "out": (r.stdout + r.stderr)[:1200]}
open(os.path.join(LAB, "results/probe125_receipt.json"), "w").write(json.dumps(R, indent=2))
print(json.dumps({k: v["rc"] for k, v in R.items()}))
for k, v in R.items():
    print(k, v["out"][:600].replace("\n", " | "))
