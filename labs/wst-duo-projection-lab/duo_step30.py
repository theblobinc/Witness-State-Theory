#!/usr/bin/env python3
"""DUO Lab step 30 (2026-12-20): dim Lean 034 witnessed-projection
component laws (fst/snd projections of P_w; witnessed equality
iff componentwise equality — the counting/identification basis
for witnessed fibres), WL031 signed DUO reconstruction in Lean
(division-reconstruction identity a = p*(a/p) + a%p over Int,
residue bounds, negative-residue formula — the arithmetic core
of signed DUO Mod p+1 decode(encode(n)) = n). Idempotent; files
restored on compile failure. Core Lean 4.35.0, no sorry/admit."""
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
/-- Theorem 034a (witnessed first component): the numerical
layer of the witnessed projection is exactly the plain
projection. Component form of 019a, stated for counting:
states are counted by P_w exactly through the pair (P, W). -/
theorem witnessed_fst {α : Type u} {β : Type v} {γ : Type w}
    (P : α → β) (W : α → γ) (x : α) :
    (Witnessed P W x).1 = P x :=
  rfl

/-- Theorem 034b (witnessed second component): the witness
layer of the witnessed projection is exactly W. -/
theorem witnessed_snd {α : Type u} {β : Type v} {γ : Type w}
    (P : α → β) (W : α → γ) (x : α) :
    (Witnessed P W x).2 = W x :=
  rfl

/-- Theorem 034c (witnessed equality, componentwise form):
witnessed projections agree iff BOTH layers agree. This is
the exact identification criterion behind witnessed-fibre
counting: a plain fibre splits into witnessed fibres indexed
by the W-values it carries (finite form checked
computationally in step 30). -/
theorem witnessed_eq_iff {α : Type u} {β : Type v} {γ : Type w}
    (P : α → β) (W : α → γ) (a b : α) :
    Witnessed P W a = Witnessed P W b ↔ P a = P b ∧ W a = W b :=
  ⟨fun h => ⟨congrArg Prod.fst h, congrArg Prod.snd h⟩,
   fun h => by show (P a, W a) = (P b, W b); rw [h.1, h.2]⟩
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "witnessed_eq_iff" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.witnessed_fst
#print axioms DuoProj.witnessed_snd
#print axioms DuoProj.witnessed_eq_iff
"""
w("lean/AxiomCheck27.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck27.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim034_status"] = "FAILED-restored"
else:
    R["dim034_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step30_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL031a (signed reconstruction identity): every integer a
decomposes as a = p * (a / p) + a % p with Lean's Euclidean
division. This is the arithmetic core of signed DUO Mod p+1
reconstruction: quotient (cycle) and residue together
determine the source exactly, for negative a as well. -/
theorem wl031_div_add_mod (a p : Int) :
    p * (a / p) + a % p = a := by
  rw [mul_comm]; exact Int.ediv_add_emod a p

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
w("results/lie_algebra/step30_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product((0, 1), repeat=3))
def P(s): return s[0]
def W(s): return (s[1], s[2])
def Pw(s): return (P(s), W(s))
plain, wit = {}, {}
for s in states:
    plain.setdefault(P(s), []).append(s)
    wit.setdefault(Pw(s), []).append(s)
check("034a/b components: witnessed pair components are exactly P and W on all 8 binary states",
      all(Pw(s)[0] == P(s) and Pw(s)[1] == W(s) for s in states))
check("034c identification: witnessed equality iff both layers agree, on all state pairs",
      all((Pw(a) == Pw(b)) == (P(a) == P(b) and W(a) == W(b))
          for a in states for b in states))
check("witnessed counting: every plain fibre splits into witnessed fibres whose sizes sum to the plain fibre size",
      all(sum(len(v) for k, v in wit.items() if k[0] == y) == len(v)
          for y, v in plain.items()))
check("witnessed counting: full witness (x,y) makes all witnessed fibres singleton (max size 1) while plain max fibre is 4",
      max(len(v) for v in wit.values()) == 1
      and max(len(v) for v in plain.values()) == 4)
def enc(n, p):
    if n == 0: return (0, 0, 0)
    s = 1 if n > 0 else -1
    m = abs(n)
    return (s, (m - 1) // p, (m - 1) % p + 1)
def dec(e, p):
    s, c, r = e
    return 0 if s == 0 else s * (c * p + r)
check("WL031 signed DUO Mod p+1 roundtrip: decode(encode(n)) = n for n in [-200,200], p in {2,3,5,7}",
      all(dec(enc(n, p), p) == n
          for p in (2, 3, 5, 7) for n in range(-200, 201)))
check("WL031a reconstruction: a = p*(a//p) + a%p (Euclidean, floor form) for a in [-200,200], p in {2,3,5,7}",
      all(a == p * (a // p) + a % p
          for p in (2, 3, 5, 7) for a in range(-200, 201)))
check("WL031b/c: residues of signed a lie in [0,p) and (-a)%p = (p - a%p)%p on [-200,200]",
      all(0 <= a % p < p and (-a) % p == (p - a % p) % p
          for p in (2, 3, 5, 7) for a in range(-200, 201)))
npass = sum(1 for _, c in tests if c)
R["step30_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step30_checks.json", json.dumps(R["step30_tests"], indent=2))
w("tests/test_step30_checks.py",
  "# generated by duo_step30.py; counts in results/step30_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 27 — 2026-12-20 (step 30)
- Dimensional Lean 034: witnessed_fst (034a) + witnessed_snd
  (034b) + witnessed_eq_iff (034c) — witnessed equality is
  exactly componentwise equality; the identification basis
  for witnessed-fibre counting (a plain fibre splits into
  witnessed fibres indexed by its W-values). Status:
  {R['dim034_status']}; compile rc {R['dim_lean_rc']}, axiom
  rc {R['dim_axiom_rc']}, sorry/admit token:
  {R['dim_sorry_token']}. Axiom output:
  {R['dim_axiom_out'][:300]}
- Lie Lean WL031 (first beyond the directive's WL001-WL030):
  wl031_div_add_mod (signed reconstruction identity
  a = p*(a/p) + a%p over Int) + wl031_residue_bounds
  (residues in [0,p) for signed a) + wl031_neg_residue
  ((-a)%p = (p - a%p)%p) — the arithmetic core of signed DUO
  Mod p+1 reconstruction in Lean. Status: {R['wl031_status']};
  compile rc {R['wl_lean_rc']}, axiom rc {R['wl_axiom_rc']},
  sorry/admit token: {R['wl_sorry_token']}. Axiom output:
  {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step30_checks.json) — witnessed counting on the
  binary cube; signed DUO roundtrip + Euclidean
  reconstruction + residue laws on [-200,200] for
  p in {{2,3,5,7}} — computationally verified within these
  finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 035+ (observability rank form in
  Lean, or fibre-count bounds via lists), WL032+ (signed DUO
  encode/decode correctness as a defined function in Lean);
  S54.1 still UNRESOLVED.
"""
if "## Rev 27 " not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step30_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
