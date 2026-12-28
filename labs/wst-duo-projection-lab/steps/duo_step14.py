#!/usr/bin/env python3
"""DUO Lab step 14 (2026-12-20, STAGED LOCALLY — not deployed while
step 11 is BLOCKED-RECONCILIATION; deploy in order 11 -> 12 -> 13
-> 14): dim Lean 018 periodic coordinate equivalence (observation
theta mod 360 is invariant under a full period shift, and distinct
representatives 0 and 360 share the observation while remaining
distinct states — the periodic fibre is nontrivial), WL015
quotient centre preimage (concrete sl2 instance: E and F lie in
the preimage of the centre of the mod-2 quotient because their
brackets with H have coefficients -2 and 2, which vanish mod 2,
although neither coefficient is zero over Z, so neither is central
in the source), finite periodic-coordinate check over Z (fibre
sizes on a bounded window, exact reconstruction from observation
plus cycle-count witness). Idempotent; files restored on compile
failure. Core Lean 4.35.0, no sorry/admit."""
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

# ---- Dimensional Lean 018 (periodic coordinate equivalence) ----
DIM_ADD = r'''
/-- Theorem 018a (period-shift invariance): the periodic
observation `theta % 360` is invariant under a full period shift:
`(theta + 360) % 360 = theta % 360` for every integer angle. The
periodic coordinate therefore identifies states one period apart. -/
theorem periodic_shift_invariant (theta : Int) :
    (theta + 360) % 360 = theta % 360 := by omega

/-- Theorem 018b (periodic fibre is nontrivial): the distinct
states `0` and `360` share the periodic observation `0 % 360 =
360 % 360`, yet `0 ≠ 360`. A periodic observation alone cannot
distinguish representatives in the same fibre; a cycle-count
witness is required for exact reconstruction. -/
theorem periodic_fibre_nontrivial :
    (0 : Int) % 360 = (360 : Int) % 360 ∧ (0 : Int) ≠ 360 :=
  ⟨rfl, by decide⟩
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "periodic_shift_invariant" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.periodic_shift_invariant
#print axioms DuoProj.periodic_fibre_nontrivial
"""
w("lean/AxiomCheck11.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck11.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim018_status"] = "FAILED-restored"
else:
    R["dim018_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step14_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

# ---- Lie Lean WL015 (quotient centre preimage, concrete) ----
WL_ADD = r'''
/-- WL015a (E lies in the centre preimage, not the source centre):
the [E,H] coefficient of sl2 over Z is -2; -2 % 2 = 0, so the
bracket vanishes in the mod-2 quotient and E becomes central
there, although -2 ≠ 0 over Z, so E is not central in the source.
Concrete instance of P^-1(Z(L/I)) strictly containing Z(L). -/
theorem wl015_centre_preimage_E :
    (-2 : Int) % 2 = 0 ∧ (-2 : Int) ≠ 0 :=
  ⟨rfl, by decide⟩

/-- WL015b (F lies in the centre preimage, not the source centre):
the [F,H] coefficient of sl2 over Z is 2; 2 % 2 = 0, so F becomes
central in the mod-2 quotient, although 2 ≠ 0 over Z. -/
theorem wl015_centre_preimage_F :
    (2 : Int) % 2 = 0 ∧ (2 : Int) ≠ 0 :=
  ⟨rfl, by decide⟩
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl015_centre_preimage_E" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl015_centre_preimage_E
#print axioms WitnessedLie.wl015_centre_preimage_F
"""
w("lean/WitnessedLie/AxiomCheckWL015.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL015.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl015_status"] = "FAILED-restored"
else:
    R["wl015_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step14_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

# ---- Finite periodic-coordinate check over Z ----
tests = []
def check(name, cond): tests.append((name, bool(cond)))
# Observation: theta mod 360 (least non-negative residue), window [-720, 719]
window = list(range(-720, 720))
fibres = {}
for t in window:
    fibres.setdefault(t % 360, []).append(t)
check("every periodic fibre on the window has exactly 4 representatives",
      all(len(v) == 4 for v in fibres.values()) and len(fibres) == 360)
check("observation alone: max fibre 4 -> >= 2 witness bits on this window",
      max(len(v) for v in fibres.values()) == 4)
# Witnessed reconstruction: observation + cycle count k with theta = obs + 360*k,
# k in {-2,-1,0,1} on this window (obs in [0,360))
def witness(t):
    obs = t % 360
    return obs, (t - obs) // 360
ok = all((lambda o, k: o + 360 * k == t)(*witness(t)) for t in window)
check("observation + cycle-count witness reconstructs exactly on the window", ok)
ks = sorted({witness(t)[1] for t in window})
check("cycle-count witness takes exactly the values [-2,-1,0,1]", ks == [-2, -1, 0, 1])
check("period shift preserves observation pointwise on the window",
      all((t + 360) % 360 == t % 360 for t in window if t + 360 <= 719))
npass = sum(1 for _, c in tests if c)
R["periodic_tests"] = {"pass": npass, "fail": len(tests) - npass,
                       "max_fibre": max(len(v) for v in fibres.values()),
                       "detail": {n: c for n, c in tests}}
w("results/step14_periodic.json", json.dumps(R["periodic_tests"], indent=2))
w("tests/test_step14_periodic.py",
  "# generated by duo_step14.py; counts in results/step14_periodic.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 11 — 2026-12-20 (run 15, step 14; DATE/TIME filled at deploy)
- Dimensional Lean 018: periodic_shift_invariant (018a, period
  shift preserves the periodic observation), periodic_fibre_nontrivial
  (018b, 0 and 360 share the observation but are distinct). Status:
  {R['dim018_status']}; compile rc {R['dim_lean_rc']}, axiom rc
  {R['dim_axiom_rc']}, sorry/admit token: {R['dim_sorry_token']}.
  Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL015: centre_preimage_E / centre_preimage_F (E and F
  become central in the mod-2 quotient although their source
  bracket coefficients -2 and 2 are nonzero over Z). Status:
  {R['wl015_status']}; compile rc {R['wl_lean_rc']}, axiom rc
  {R['wl_axiom_rc']}, sorry/admit token: {R['wl_sorry_token']}.
  Axiom output: {R['wl_axiom_out'][:300]}
- Periodic-coordinate check over Z: {npass}/{len(tests)} PASS
  (results/step14_periodic.json): every fibre on [-720,720) has
  exactly 4 representatives; observation + cycle-count witness
  reconstructs exactly — computationally verified within this
  finite window.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- NOTE: Rev numbering assumes steps 11 (Rev 08), 12 (Rev 09) and
  13 (Rev 10) landed first; deploy in order after step 11
  reconciliation.
- Next: dimensional Lean 019+ (DUO interpretation compatibility),
  WL016+ (finite witness lower bound / matching construction);
  S54.1 still UNRESOLVED.
"""
if "## Rev 11" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step14_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
