#!/usr/bin/env python3
"""DUO Lab probe (2026-12-20): #check candidate core Lean names
for the WL031 reconstruction/residue lemmas after steps 30/30b
found mul_comm and Int.ediv_add_emod are NOT core constants and
omega cannot bound % with a variable modulus. Read-only w.r.t.
the lab's theorem files; writes only the probe + its output."""
import os, json, subprocess
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
PROBE = r'''
#check @Int.ediv_add_emod
#check @Int.div_add_mod
#check @Int.mul_ediv_add_emod
#check @Int.emod_nonneg
#check @Int.emod_lt_of_pos
#check @Int.emod_lt
#check @Int.neg_emod
#check @Int.emod_add_ediv
#check @Int.add_mul_ediv_right
#check @Nat.div_add_mod
#check @Nat.mod_lt
#check @Int.mul_comm
#check @Int.add_comm
theorem probe_nat_div_add_mod (a p : Nat) : a / p * p + a % p = a :=
  Nat.div_add_mod a p
theorem probe_nat_mod_lt (a p : Nat) (hp : 0 < p) : a % p < p :=
  Nat.mod_lt a hp
'''
p = os.path.join(LAB, "lean/ProbeWL031.lean")
open(p, "w").write(PROBE)
r = subprocess.run([LEAN, "lean/ProbeWL031.lean"], cwd=LAB, capture_output=True, text=True)
out = r.stdout + r.stderr
open(os.path.join(LAB, "results/probe_wl031_output.txt"), "w").write(f"rc={r.returncode}\n{out}\n")
print(json.dumps({"probe_rc": r.returncode, "out": out[:3500]}, default=str))
