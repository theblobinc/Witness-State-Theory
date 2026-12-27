#!/usr/bin/env python3
"""DUO Lab step 28 (2026-12-20): dim Lean 032 staging refinement
(P refines Q o P; identity staging refines both ways — the
Refines-level form of 030/031, giving fibre-count monotonicity
via 014c), WL029 general-modulus quotient well-definedness
(Int.mul_emod / Int.add_emod for ANY modulus n — the arithmetic
core of the abstract ideal-quotient bracket; the abstract ideal
form itself remains a recorded target, not claimed), finite
checks for both. Idempotent; files restored on compile failure.
Core Lean 4.35.0, no sorry/admit."""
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

DIM_ADD = r'''
/-- Theorem 032a (staging refines): the first stage P refines
every staged projection Q ∘ P — P-equality implies (Q ∘ P)-
equality. Combined with 014c, every staged fibre contains the
corresponding P-fibre, so finite fibre counts are monotone
non-increasing along stages (finite form checked
computationally). -/
theorem refines_staged {α : Type u} {β : Type v} {γ : Type w}
    (P : α → β) (Q : β → γ) : Refines P (Q ∘ P) :=
  fun a b h => congrArg Q h

/-- Theorem 032b (identity staging refines forward): P refines
id ∘ P — the Refines-level form of 031a. -/
theorem refines_id_stage {α : Type u} {β : Type v} (P : α → β) :
    Refines P (id ∘ P) :=
  fun _ _ h => h

/-- Theorem 032c (identity staging refines backward): id ∘ P
refines P. With 032b, identity staging is a refinement
equivalence: it merges and splits nothing. -/
theorem refines_of_id_stage {α : Type u} {β : Type v} (P : α → β) :
    Refines (id ∘ P) P :=
  fun _ _ h => h
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "refines_staged" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.refines_staged
#print axioms DuoProj.refines_id_stage
#print axioms DuoProj.refines_of_id_stage
"""
w("lean/AxiomCheck25.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck25.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim032_status"] = "FAILED-restored"
else:
    R["dim032_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step28_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL029a (quotient multiplication well-defined, general
modulus): if a ≡ a' and b ≡ b' modulo ANY integer n, then
a*b ≡ a'*b' modulo n. WL017 was the n = 2 case; this is the
general arithmetic core from which a quotient bracket built
from ring operations inherits representative independence.
Via Int.mul_emod on both sides (fixes1 have/rw form). -/
theorem wl029_mul_welldef (n a a' b b' : Int)
    (ha : a % n = a' % n) (hb : b % n = b' % n) :
    (a * b) % n = (a' * b') % n := by
  have h1 : (a * b) % n = ((a % n) * (b % n)) % n := Int.mul_emod a b n
  have h2 : (a' * b') % n = ((a' % n) * (b' % n)) % n := Int.mul_emod a' b' n
  rw [h1, h2, ha, hb]

/-- WL029b (quotient addition well-defined, general modulus):
the additive companion of WL029a, via Int.add_emod. Together
they cover the ring operations of any quotient Z/n; a bilinear
bracket's well-definedness on the quotient reduces to these
plus ideal absorption (finite-checked in step 16; the abstract
ideal-bracket theorem remains a recorded target). -/
theorem wl029_add_welldef (n a a' b b' : Int)
    (ha : a % n = a' % n) (hb : b % n = b' % n) :
    (a + b) % n = (a' + b') % n := by
  have h1 : (a + b) % n = ((a % n) + (b % n)) % n := Int.add_emod a b n
  have h2 : (a' + b') % n = ((a' % n) + (b' % n)) % n := Int.add_emod a' b' n
  rw [h1, h2, ha, hb]
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl029_mul_welldef" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl029_mul_welldef
#print axioms WitnessedLie.wl029_add_welldef
"""
w("lean/WitnessedLie/AxiomCheckWL029.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL029.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl029_status"] = "FAILED-restored"
else:
    R["wl029_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step28_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product(range(-2, 3), repeat=3))
def P(s): return (s[0], s[1])
def Q(t): return t[0]
def fibres(f):
    d = {}
    for s in states: d.setdefault(f(s), []).append(s)
    return d
fp, fs = fibres(P), fibres(lambda s: Q(P(s)))
check("staging refines (032a): every P-fibre is contained in a staged fibre, pointwise",
      all(any(set(v) <= set(w) for w in fs.values()) for v in fp.values()))
check("fibre counts monotone under staging: max staged fibre >= max P-fibre, staged fibre count <= P fibre count",
      max(len(v) for v in fs.values()) >= max(len(v) for v in fp.values())
      and len(fs) <= len(fp))
check("identity staging is a refinement equivalence (032b/c): fibre partitions identical",
      fibres(lambda s: P(s)) == fibres(lambda s: (lambda t: t)(P(s))))
check("quotient mul well-defined for moduli {2,3,5,7,-3} on [-9,9] representatives (WL029a)",
      all((a*b) % n == (a2*b2) % n
          for n in (2, 3, 5, 7, -3)
          for a in range(-9, 10) for b in range(-9, 10)
          for a2 in (a + n, a - 2*n) for b2 in (b + n, b + 3*n)))
check("quotient add well-defined for moduli {2,3,5,7,-3} on [-9,9] representatives (WL029b)",
      all((a+b) % n == (a2+b2) % n
          for n in (2, 3, 5, 7, -3)
          for a in range(-9, 10) for b in range(-9, 10)
          for a2 in (a + n, a - 2*n) for b2 in (b + n, b + 3*n)))
check("bracket-like form a*b - c*d representative-independent mod {2,3,5} on [-4,4] (built from WL029a/b operations)",
      all((a*b - c*d) % n == ((a+n)*b - c*(d-n)) % n
          for n in (2, 3, 5)
          for a, b, c, d in itertools.product(range(-4, 5), repeat=4)))
check("negative control: representative independence fails across DIFFERENT moduli (2 vs 3 give different residues for 5)",
      5 % 2 != 5 % 3)
npass = sum(1 for _, c in tests if c)
R["step28_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step28_checks.json", json.dumps(R["step28_tests"], indent=2))
w("tests/test_step28_checks.py",
  "# generated by duo_step28.py; counts in results/step28_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 25 — 2026-12-20 (step 28)
- Dimensional Lean 032: refines_staged (032a, P refines
  Q o P — staging only merges fibres), refines_id_stage
  (032b) + refines_of_id_stage (032c) (identity staging is a
  refinement equivalence). Via 014c these give finite
  fibre-count monotonicity across stages. Status:
  {R['dim032_status']}; compile rc {R['dim_lean_rc']}, axiom
  rc {R['dim_axiom_rc']}, sorry/admit token:
  {R['dim_sorry_token']}. Axiom output:
  {R['dim_axiom_out'][:300]}
- Lie Lean WL029: wl029_mul_welldef + wl029_add_welldef —
  quotient + and * representative-independent modulo ANY
  integer n (generalizes WL017's n=2 and WL026's Nat form).
  The abstract ideal-bracket well-definedness theorem remains
  a recorded target, NOT claimed. Status: {R['wl029_status']};
  compile rc {R['wl_lean_rc']}, axiom rc {R['wl_axiom_rc']},
  sorry/admit token: {R['wl_sorry_token']}. Axiom output:
  {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step28_checks.json): staged fibres contain
  P-fibres and counts are monotone; identity staging leaves
  the partition unchanged; quotient +/* representative-
  independent for moduli 2,3,5,7,-3; bracket-like form
  independent mod 2,3,5; cross-modulus negative control —
  computationally verified within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 033+ (finite fibre-count
  monotonicity in Lean via lists, or observability rank form),
  WL030+ (finite witness lower bound, matching construction —
  WL030 in the directive order); S54.1 still UNRESOLVED.
"""
if "## Rev 25 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step28_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
