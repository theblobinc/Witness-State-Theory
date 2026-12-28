#!/usr/bin/env python3
"""Probe round 3: pigeonhole v2 (cases M, inline lambda) + mul_mod fix."""
import os, json, subprocess
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
os.makedirs(os.path.join(LAB, "results/probe125"), exist_ok=True)
VARIANTS = {
"x1_mulmod": r'''
theorem prod_mod (p a c a' c' : Nat) (ha : a % p = a' % p) (hc : c % p = c' % p) :
    (a * c) % p = (a' * c') % p := by
  have e1 : (a * c) % p = ((a % p) * (c % p)) % p := Nat.mul_mod a c p
  have e2 : (a' * c') % p = ((a' % p) * (c' % p)) % p := Nat.mul_mod a' c' p
  rw [e1, e2, ha, hc]
''',
"x2_pigeon": r'''
theorem pigeon_aux : ∀ (N M : Nat) (f : Nat → Nat),
    (∀ i, i < N → f i < M) →
    (∀ i, i < N → ∀ j, j < N → f i = f j → i = j) → N ≤ M := by
  intro N
  induction N with
  | zero => intro M f _ _; exact Nat.zero_le M
  | succ n ih =>
    intro M f hb hinj
    cases M with
    | zero => have h0 := hb 0 (by omega); omega
    | succ M' =>
      have hne : ∀ i, i < n → f i ≠ f n := by
        intro i hi hfi
        have h1 := hinj i (by omega) n (by omega) hfi
        omega
      have hgb : ∀ i, i < n → (if f i < f n then f i else f i - 1) < M' := by
        intro i hi
        have hfi := hb i (by omega)
        have hne' := hne i hi
        have han := hb n (by omega)
        by_cases hlt : f i < f n
        · rw [if_pos hlt]; omega
        · rw [if_neg hlt]; omega
      have hginj : ∀ i, i < n → ∀ j, j < n →
          (if f i < f n then f i else f i - 1) =
          (if f j < f n then f j else f j - 1) → i = j := by
        intro i hi j hj hg
        have hfi := hb i (by omega); have hfj := hb j (by omega)
        have hnei := hne i hi; have hnej := hne j hj
        have han := hb n (by omega)
        by_cases hi1 : f i < f n <;> by_cases hj1 : f j < f n
        · apply hinj i (by omega) j (by omega)
          rw [if_pos hi1] at hg; rw [if_pos hj1] at hg; exact hg
        · exfalso; rw [if_pos hi1] at hg; rw [if_neg hj1] at hg; omega
        · exfalso; rw [if_neg hi1] at hg; rw [if_pos hj1] at hg; omega
        · apply hinj i (by omega) j (by omega)
          rw [if_neg hi1] at hg; rw [if_neg hj1] at hg; omega
      have hle := ih M' (fun i => if f i < f n then f i else f i - 1) hgb hginj
      omega
''',
}
R = {}
for name, code in VARIANTS.items():
    p = os.path.join(LAB, "results/probe125", name + ".lean")
    open(p, "w").write(code)
    r = subprocess.run([LEAN, p], capture_output=True, text=True)
    R[name] = {"rc": r.returncode, "out": (r.stdout + r.stderr)[:1000]}
open(os.path.join(LAB, "results/probe125c_receipt.json"), "w").write(json.dumps(R, indent=2))
print(json.dumps({k: v["rc"] for k, v in R.items()}))
for k, v in R.items():
    print(k, v["out"][:700].replace("\n", " | "))
