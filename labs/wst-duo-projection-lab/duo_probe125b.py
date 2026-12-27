#!/usr/bin/env python3
"""Probe round 2: induction pigeonhole + Nat.mul_mod/add_mod names."""
import os, json, subprocess
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
os.makedirs(os.path.join(LAB, "results/probe125"), exist_ok=True)
VARIANTS = {
"w1_names": r'''
#check @Nat.mul_mod
#check @Nat.add_mod
#check @Nat.add_mul_mod_self_right
#check @Nat.add_mul_mod_self_left
#check @List.Nodup.map_injective
''',
"w2_mulmod": r'''
theorem prod_mod (p a c a' c' : Nat) (ha : a % p = a' % p) (hc : c % p = c' % p) :
    (a * c) % p = (a' * c') % p := by
  rw [Nat.mul_mod, Nat.mul_mod, ha, hc]
''',
"w3_pigeon": r'''
theorem pigeon_aux : ∀ (N M : Nat) (f : Nat → Nat),
    (∀ i, i < N → f i < M) →
    (∀ i, i < N → ∀ j, j < N → f i = f j → i = j) → N ≤ M := by
  intro N
  induction N with
  | zero => intro M f _ _; exact Nat.zero_le M
  | succ n ih =>
    intro M f hb hinj
    by_cases hM : M = 0
    · subst hM; have := hb 0 (by omega); omega
    · obtain ⟨M', rfl⟩ : ∃ m, M = m + 1 := ⟨M - 1, by omega⟩
      -- compressed map: delete the value f n from the range
      set a := f n with ha
      let g : Nat → Nat := fun i => if f i < a then f i else f i - 1
      have hne : ∀ i, i < n → f i ≠ a := by
        intro i hi hfi
        have h1 := hinj i (by omega) n (by omega) (by rw [hfi, ha])
        omega
      have hgb : ∀ i, i < n → g i < M' := by
        intro i hi
        have hfi := hb i (by omega)
        have hne' := hne i hi
        show (if f i < a then f i else f i - 1) < M'
        by_cases hlt : f i < a
        · rw [if_pos hlt]; have haM := hb n (by omega); omega
        · rw [if_neg hlt]; omega
      have hginj : ∀ i, i < n → ∀ j, j < n → g i = g j → i = j := by
        intro i hi j hj hg
        have hfi := hb i (by omega); have hfj := hb j (by omega)
        have hnei := hne i hi; have hnej := hne j hj
        have haM := hb n (by omega)
        show i = j
        by_cases hi1 : f i < a <;> by_cases hj1 : f j < a
        · apply hinj i (by omega) j (by omega)
          have e1 : g i = f i := if_pos hi1
          have e2 : g j = f j := if_pos hj1
          omega
        · exfalso
          have e1 : g i = f i := if_pos hi1
          have e2 : g j = f j - 1 := if_neg hj1
          omega
        · exfalso
          have e1 : g i = f i - 1 := if_neg hi1
          have e2 : g j = f j := if_pos hj1
          omega
        · apply hinj i (by omega) j (by omega)
          have e1 : g i = f i - 1 := if_neg hi1
          have e2 : g j = f j - 1 := if_neg hj1
          omega
      have := ih M' g hgb hginj
      omega
''',
}
R = {}
for name, code in VARIANTS.items():
    p = os.path.join(LAB, "results/probe125", name + ".lean")
    open(p, "w").write(code)
    r = subprocess.run([LEAN, p], capture_output=True, text=True)
    R[name] = {"rc": r.returncode, "out": (r.stdout + r.stderr)[:1500]}
open(os.path.join(LAB, "results/probe125b_receipt.json"), "w").write(json.dumps(R, indent=2))
print(json.dumps({k: v["rc"] for k, v in R.items()}))
for k, v in R.items():
    print(k, v["out"][:900].replace("\n", " | "))
