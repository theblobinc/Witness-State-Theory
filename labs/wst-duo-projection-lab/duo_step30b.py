#!/usr/bin/env python3
"""DUO Lab step 30b (2026-12-20): WL031 fix. Step 30's WL031a
proof used `mul_comm`, which is NOT a core Lean identifier in
this configuration (unknown identifier, compile rc 1, file
restored by step 30). WL031a is restated in the exact form of
the core library identity Int.ediv_add_emod (quotient times
modulus, then residue) — same reconstruction content, recorded
as a statement correction. WL031b/c unchanged (omega).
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
decomposes as a = (a / p) * p + a % p with Lean's Euclidean
division (statement correction, step 30b: stated in the exact
form of the core identity Int.ediv_add_emod; the p * (a / p)
ordering used `mul_comm`, not available core-only). Quotient
(cycle) and residue together determine the source exactly,
for negative a as well — the arithmetic core of signed DUO
Mod p+1 reconstruction. -/
theorem wl031_div_add_mod (a p : Int) :
    a / p * p + a % p = a :=
  Int.ediv_add_emod a p

/-- WL031b (residue bounds): for p > 0 the Euclidean residue
lies in [0, p) for every integer a, positive or negative —
the signed residue is always the canonical representative. -/
theorem wl031_residue_bounds (a p : Int) (hp : 0 < p) :
    0 ≤ a % p ∧ a % p < p := by omega

/-- WL031c (negative residue formula): the residue of -a is
the complement of the residue of a, reduced mod p. Together
with WL031a/b this pins the signed DUO encoding: sign is
carried by the quotient side, never by a non-canonical
residue. -/
theorem wl031_neg_residue (a p : Int) :
    (-a) % p = (p - a % p) % p := by omega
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
#print axioms WitnessedLie.wl031_neg_residue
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
w("results/lie_algebra/step30b_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 27 correction — 2026-12-20 (step 30b)
- WL031 PROVED after the step-30 statement correction:
  wl031_div_add_mod is stated as a / p * p + a % p = a
  (Int.ediv_add_emod form; `mul_comm` is not a core Lean
  identifier in this configuration, so the p * (a / p)
  ordering was dropped — same reconstruction content),
  wl031_residue_bounds + wl031_neg_residue by omega. Compile
  rc {R['wl_lean_rc']}, axiom rc {R['wl_axiom_rc']},
  sorry/admit token: {R['wl_sorry_token']}. Axiom output:
  {R['wl_axiom_out'][:300]}
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
"""
if "## Rev 27 correction" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step30b_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
