#!/usr/bin/env python3
"""DUO Lab step 30c (2026-12-20): WL031 on probe-verified core
names (probe job 20261220T195151Z-a2e67d4051,
results/probe_wl031_output.txt): Int.mul_ediv_add_emod :
b * (a / b) + a % b = a; Int.emod_nonneg; Int.emod_lt_of_pos.
Int.neg_emod is an if/natAbs form, so the negative-residue
complement formula is NOT taken into Lean here (it remains
finite-verified in Python, step 30 checks); WL031c/d cover
signed residues via bounds + reconstruction at -a. Also
corrects step 30b's STATE entry, whose static text wrongly
said PROVED while its receipt was FAILED-restored.
Idempotent; file restored on compile failure."""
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
/-- WL031a (signed reconstruction identity): every integer a
decomposes as a = p * (a / p) + a % p with Euclidean division
(core identity Int.mul_ediv_add_emod, name verified by the
step-30 probe; Int.ediv_add_emod does not exist core-only).
Quotient (cycle) and residue together determine the source
exactly, for negative a as well — the arithmetic core of
signed DUO Mod p+1 reconstruction. -/
theorem wl031_div_add_mod (a p : Int) :
    p * (a / p) + a % p = a :=
  Int.mul_ediv_add_emod a p

/-- WL031b (residue bounds): for p > 0 the Euclidean residue
lies in [0, p) for every integer a (core Int.emod_nonneg +
Int.emod_lt_of_pos, names verified by the step-30 probe;
omega cannot bound % with a variable modulus). -/
theorem wl031_residue_bounds (a p : Int) (hp : 0 < p) :
    0 ≤ a % p ∧ a % p < p :=
  ⟨Int.emod_nonneg a (by omega : p ≠ 0), Int.emod_lt_of_pos a hp⟩

/-- WL031c (signed residue bounds): the residue of -a also
lies in [0, p) — sign never produces a non-canonical residue.
(The exact complement formula (-a) % p = (p - a % p) % p is
finite-verified computationally in step 30; its Lean form
needs Int.neg_emod's if/natAbs case split and remains a
target, NOT claimed here.) -/
theorem wl031_neg_residue_bounds (a p : Int) (hp : 0 < p) :
    0 ≤ (-a) % p ∧ (-a) % p < p :=
  ⟨Int.emod_nonneg (-a) (by omega : p ≠ 0), Int.emod_lt_of_pos (-a) hp⟩

/-- WL031d (negative reconstruction): the reconstruction
identity holds at -a as well: quotient and residue of a
negative source still determine it exactly. -/
theorem wl031_neg_div_add_mod (a p : Int) :
    p * ((-a) / p) + (-a) % p = -a :=
  Int.mul_ediv_add_emod (-a) p
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl031_div_add_mod" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl031_div_add_mod
#print axioms WitnessedLie.wl031_residue_bounds
#print axioms WitnessedLie.wl031_neg_residue_bounds
#print axioms WitnessedLie.wl031_neg_div_add_mod
"""
w("lean/WitnessedLie/AxiomCheckWL031.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL031.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl031_status"] = "FAILED-restored"
else:
    R["wl031_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step30c_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 27 correction 2 — 2026-12-20 (step 30c)
- CORRECTION OF RECORD: step 30b's STATE entry ("Rev 27
  correction") said WL031 was PROVED; that text was static
  and WRONG — step 30b's own receipt was FAILED-restored
  (Int.ediv_add_emod is not a core constant; omega cannot
  bound % with a variable modulus). WL031 was UNRESOLVED
  after 30b. The 30b entry stands in the log as a recorded
  error; this entry supersedes it.
- WL031 (this step, probe-verified core names from
  results/probe_wl031_output.txt): wl031_div_add_mod
  (Int.mul_ediv_add_emod), wl031_residue_bounds
  (Int.emod_nonneg + Int.emod_lt_of_pos),
  wl031_neg_residue_bounds, wl031_neg_div_add_mod. Status:
  {R['wl031_status']}; compile rc {R['wl_lean_rc']}, axiom
  rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output:
  {R['wl_axiom_out'][:300]}
- The negative-residue complement formula remains
  finite-verified only (step 30 Python checks); its Lean
  form via Int.neg_emod is a target, NOT claimed.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 035+ (observability rank form, or
  fibre-count bounds via lists), WL032+ (signed DUO
  encode/decode as defined functions in Lean); S54.1 still
  UNRESOLVED.
"""
if "## Rev 27 correction 2" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step30c_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
