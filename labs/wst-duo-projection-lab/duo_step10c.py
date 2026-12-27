#!/usr/bin/env python3
"""DUO Lab step 10c: fix WL011. Step 10's omega proof failed on the
nonlinear term c*p (omega is linear arithmetic). Re-prove with core
Nat lemmas: Nat.add_mul_mod_self_left + Nat.mod_eq_of_lt for residue;
Nat.add_right_cancel + Nat.mul_right_cancel for cycle recovery.
Idempotent; file restored on failure."""
import os, json, subprocess, re
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
MATH = "/datastore2/xavi-wg/math"
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {}
def w(rel, text):
    p = os.path.join(LAB, rel); os.makedirs(os.path.dirname(p), exist_ok=True)
    open(p, "w").write(text)
def rd(rel): return open(os.path.join(LAB, rel)).read()
def lean_run(rel):
    r = subprocess.run([LEAN, rel], cwd=LAB, capture_output=True, text=True)
    return r.returncode, (r.stdout + r.stderr)

WL_ADD = r'''
/-- WL011a: DUO Mod p+1 residue recovery, general p: for `0 < p` and
`r < p`, the residue of the DUO encoding `c * p + r` is exactly `r`.
(omega failed (nonlinear c*p); step-10b used add_mul_mod_self_left
with the wrong factor order (its modulus is the product's FIRST
factor). Proved here by commuting c*p to p*c first.) -/
theorem wl011_duo_residue (p c r : Nat) (hp : 0 < p) (hr : r < p) :
    (c * p + r) % p = r := by
  rw [Nat.mul_comm c p, Nat.add_comm (p * c) r,
      Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hr]

/-- WL011b: cycle recovery: equal DUO encodings with the same residue
and `0 < p` have equal cycles (exact reconstruction of `c` from the
value and the residue). -/
theorem wl011_duo_cycle_recovery (p c₁ c₂ r : Nat) (hp : 0 < p)
    (h : c₁ * p + r = c₂ * p + r) : c₁ = c₂ :=
  Nat.mul_right_cancel hp (Nat.add_right_cancel h)
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl011_duo_residue" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl011_duo_residue
#print axioms WitnessedLie.wl011_duo_cycle_recovery
"""
w("lean/WitnessedLie/AxiomCheckWL011.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL011.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl011_status"] = "FAILED-restored"
else:
    R["wl011_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:800]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step10c_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 07 correction 2 — 2026-12-20 ~09:47 PCT (run 10, step 10c)
- WL011 attempts: step 10 omega FAILED (nonlinear c*p); step 10b
  add_mul_mod_self_left FAILED (modulus is the product's first factor,
  pattern mismatch); WL011b cycle recovery PROVED in 10b (propext).
- WL011a re-proved in 10c by commuting c*p to p*c before applying
  add_mul_mod_self_left + mod_eq_of_lt. Status:
  {R['wl011_status']}; compile rc {R['wl_lean_rc']}, axiom rc
  {R['wl_axiom_rc']}, sorry/admit token: {R['wl_sorry_token']}.
  Axiom output: {R['wl_axiom_out'][:300]}
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
"""
if "Rev 07 correction 2" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step10c_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
