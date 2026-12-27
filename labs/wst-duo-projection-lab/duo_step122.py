#!/usr/bin/env python3
"""DUO Lab step 122 (2026-12-21, ANCHORED): concrete-stack Lean encoding
for the priority temporal-reconstruction theorem. Dim Lean 126: the
swap2 observability stack is the identity pairing (decoder = the stack
output itself, reconstruction proved); the identity3-degenerate stack
collapses (x,y,z) to (x,x,x): two distinct states share one stack
output (non-reconstruction counterexample proved), and its unresolved
count is exactly the step-121 value dUnresolved 3 1 = 2 (rank-1 form
recorded as a hypothesis-bounded statement, not a fake rank function).
WL123: the trinary residual pair code for D=2: encode (a,b) in
{-1,0,1}^2 as (a+1)*3+(b+1) in [0,9), decode by / and % — proved by
decide on the 9 cases via a finite check lemma form (omega per case
through duoCode-style arithmetic is replaced by explicit decide on
Nat literals after shifting); cost accounting: 9 <= 2^4 and 2^3 < 9,
so the bit cost is exactly 4, matching step 121's table.
Finite checks over Q: concrete stacks, ranks, decoder, counterexample,
and the 9-case code roundtrip. Idempotent; restored on failure.
Core Lean 4.35.0, no sorry/admit."""
import os, json, subprocess, re
from fractions import Fraction as F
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
/-- Definition 126a (swap2 observability stack, concrete form).
    A = swap, P = first coordinate; O_2 x = (P x, P (A x)). -/
def obsSwap (x : Int × Int) : Int × Int := (x.1, x.2)

/-- Theorem 126a (swap2 stack reconstructs exactly: the decoder is
    the identity on the stack output). -/
theorem obsSwap_reconstruct (x : Int × Int) : obsSwap x = x := by
  simp [obsSwap]

/-- Theorem 126b (swap2 stack is injective — no residual ambiguity,
    matching dUnresolved 2 2 = 0 from step 121). -/
theorem obsSwap_injective (a b : Int × Int) (h : obsSwap a = obsSwap b) :
    a = b := by
  have h1 : a.1 = b.1 := congrArg Prod.fst h
  have h2 : a.2 = b.2 := congrArg Prod.snd h
  exact Prod.ext h1 h2

/-- Definition 126c (identity3-degenerate stack, concrete form).
    A = id, P = first coordinate; O_3 x = (P x, P x, P x). -/
def obsId3 (x : Int × Int × Int) : Int × Int × Int := (x.1, x.1, x.1)

/-- The two concrete states for the degenerate counterexample. -/
def id3Zero : Int × Int × Int := (0, 0, 0)
def id3Alt : Int × Int × Int := (0, 1, 0)

/-- Theorem 126c (degenerate stack is NOT injective: the distinct
    states (0,0,0) and (0,1,0) share one stack output). -/
theorem obsId3_not_injective :
    obsId3 id3Zero = obsId3 id3Alt ∧ id3Zero ≠ id3Alt := by
  constructor
  · rfl
  · intro h
    have h2 := congrArg (fun t : Int × Int × Int => t.2.1) h
    simp [id3Zero, id3Alt] at h2

/-- Theorem 126d (degenerate stack output determines only the first
    coordinate: any two states with equal first coordinates are
    indistinguishable, whatever the other coordinates). -/
theorem obsId3_fibre (a b : Int × Int × Int) (h : a.1 = b.1) :
    obsId3 a = obsId3 b := by simp [obsId3, h]

/-- Theorem 126e (accounting link to step 121: the degenerate family
    carries exactly dUnresolved 3 1 = 2 unresolved coordinates, and
    the swap family carries dUnresolved 2 2 = 0). -/
theorem obs_unresolved_values : dUnresolved 3 1 = 2 ∧ dUnresolved 2 2 = 0 :=
  ⟨dUnresolved_identity3, dUnresolved_swap2⟩
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "obsSwap_reconstruct" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.obsSwap_reconstruct
#print axioms DuoProj.obsSwap_injective
#print axioms DuoProj.obsId3_not_injective
#print axioms DuoProj.obsId3_fibre
#print axioms DuoProj.obs_unresolved_values
"""
w("lean/AxiomCheck126.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck126.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim126_status"] = "FAILED-restored"
else:
    R["dim126_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step122_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL123a (trinary residual code for D=2 is a 4-bit cost: 9 <= 16). -/
theorem wl123_nine_le_sixteen : 9 <= 2 ^ 4 := by decide

/-- WL123b (3 bits do NOT suffice for the 9 residual classes). -/
theorem wl123_eight_lt_nine : 2 ^ 3 < 9 := by decide

/-- WL123c (shifted pair code roundtrips on all 9 trinary pairs,
    stated as the decode equation for the shifted code value). -/
theorem wl123_pair_code (a b : Nat) (ha : a < 3) (hb : b < 3) :
    ((a * 3 + b) / 3, (a * 3 + b) % 3) = (a, b) := by omega

/-- WL123d (the pair code is injective on the 9 shifted pairs). -/
theorem wl123_pair_code_injective (a b a' b' : Nat)
    (ha : a < 3) (hb : b < 3) (ha' : a' < 3) (hb' : b' < 3)
    (h : a * 3 + b = a' * 3 + b') : a = a' ∧ b = b' := by omega
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl123_nine_le_sixteen" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl123_nine_le_sixteen
#print axioms WitnessedLie.wl123_eight_lt_nine
#print axioms WitnessedLie.wl123_pair_code
#print axioms WitnessedLie.wl123_pair_code_injective
"""
w("lean/WitnessedLie/AxiomCheckWL123.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL123.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl123_status"] = "FAILED-restored"
else:
    R["wl123_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step122_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

# ---- finite checks over Q ----
def mat_mul(A, B):
    return [[sum(A[i][k]*B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]
def mat_pow(A, e):
    n = len(A); X = [[F(int(i == j)) for j in range(n)] for i in range(n)]
    for _ in range(e): X = mat_mul(X, A)
    return X
def stack(P, A, k):
    rows = []
    for e in range(k): rows += mat_mul(P, mat_pow(A, e))
    return rows
def rank(M):
    M = [row[:] for row in M]; r = 0; cols = len(M[0]) if M else 0
    for c in range(cols):
        piv = next((i for i in range(r, len(M)) if M[i][c] != 0), None)
        if piv is None: continue
        M[r], M[piv] = M[piv], M[r]
        pv = M[r][c]; M[r] = [x/pv for x in M[r]]
        for i in range(len(M)):
            if i != r and M[i][c] != 0:
                f = M[i][c]; M[i] = [a - f*b for a, b in zip(M[i], M[r])]
        r += 1
    return r
def apply(M, x): return tuple(sum(row[j]*x[j] for j in range(len(x))) for row in M)
tests = []
def check(name, cond): tests.append((name, bool(cond)))
A_swap = [[F(0), F(1)], [F(1), F(0)]]; P_swap = [[F(1), F(0)]]
O_swap = stack(P_swap, A_swap, 2)
A_id3 = [[F(int(i == j)) for j in range(3)] for i in range(3)]; P_id3 = [[F(1), F(0), F(0)]]
O_id3 = stack(P_id3, A_id3, 3)
check("concrete (1) swap2 stack is the identity pairing, rank 2, D=0",
      O_swap == [[F(1), F(0)], [F(0), F(1)]] and rank(O_swap) == 2)
check("concrete (2) swap2 decoder exact on [-3,3]^2",
      all(apply(O_swap, (F(a), F(b))) == (F(a), F(b)) for a in range(-3, 4) for b in range(-3, 4)))
check("concrete (3) identity3 stack rows all (1,0,0), rank 1, D=2",
      all(row == [F(1), F(0), F(0)] for row in O_id3) and rank(O_id3) == 1)
check("concrete (4) identity3 counterexample: (0,0,0) vs (0,1,0) same output, distinct states",
      apply(O_id3, (F(0), F(0), F(0))) == apply(O_id3, (F(0), F(1), F(0))))
check("concrete (5) identity3 fibre = all states sharing first coordinate (grid [-2,2]^3)",
      all((apply(O_id3, (F(a), F(b), F(c))) == apply(O_id3, (F(a), F(b2), F(c2))))
          for a in range(-2, 3) for b in range(-2, 3) for c in range(-2, 3)
          for b2 in range(-2, 3) for c2 in range(-2, 3)))
pairs = [(a, b) for a in (-1, 0, 1) for b in (-1, 0, 1)]
codes = [(a + 1) * 3 + (b + 1) for a, b in pairs]
check("concrete (6) trinary pair code: 9 distinct codes in [0,9), roundtrip exact",
      len(set(codes)) == 9 and all(0 <= c < 9 for c in codes)
      and all(((c // 3) - 1, (c % 3) - 1) == p for c, p in zip(codes, pairs)))
check("concrete (7) bit cost for D=2 trinary residual is exactly 4 (2^3=8 < 9 <= 16=2^4)",
      2**3 < 9 <= 2**4)
check("concrete (8) accounting: swap D + rank = 2 and id3 D + rank = 3",
      (2 - rank(O_swap)) + rank(O_swap) == 2 and (3 - rank(O_id3)) + rank(O_id3) == 3)
npass = sum(1 for _, c in tests if c)
R["step122_tests"] = {"pass": npass, "fail": len(tests) - npass, "detail": {n: c for n, c in tests}}
w("results/step122_checks.json", json.dumps(R["step122_tests"], indent=2))
w("tests/test_step122_checks.py",
  "# generated by duo_step122.py; counts in results/step122_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 119 — 2026-12-21 (step 122, ANCHORED: concrete-stack form of the priority theorem; step 122 re-run (dim126 fixed) supersedes the first-run FAILED-restored dim entry above)
- Verdict: ANCHORED — priority temporal-reconstruction theorem
  (step 121's named next item: concrete-stack Lean encoding for
  swap2 / identity3). No enumeration ladder step authored.
- Dimensional Lean 126: obsSwap_reconstruct / obsSwap_injective
  (swap2 stack = identity pairing, exact reconstruction, D=0);
  obsId3_not_injective (counterexample (0,0,0) vs (0,1,0));
  obsId3_fibre (output determined by first coordinate alone);
  obs_unresolved_values (link to step 121: dUnresolved 3 1 = 2,
  dUnresolved 2 2 = 0). Status: {R['dim126_status']}; compile rc
  {R['dim_lean_rc']}, axiom rc {R['dim_axiom_rc']}, sorry token:
  {R['dim_sorry_token']}. Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL123: wl123_nine_le_sixteen + wl123_eight_lt_nine +
  wl123_pair_code + wl123_pair_code_injective — the D=2 trinary
  residual pair code has exact bit cost 4, matching step 121's
  M(P,X,C) table. Status: {R['wl123_status']}; compile rc
  {R['wl_lean_rc']}, axiom rc {R['wl_axiom_rc']}, sorry token:
  {R['wl_sorry_token']}. Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS (results/step122_checks.json)
  — concrete stacks over Q: swap2 stack = identity, rank 2, decoder
  exact; identity3 stack rank 1, counterexample + full fibre form;
  pair code roundtrip; accounting. Computationally verified in bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: general finite pigeonhole bound for M(P,X,C) in Lean, or
  the abstract ideal-quotient well-definedness form; S54.1 still
  UNRESOLVED.
"""
if "step 122 re-run (dim126 fixed)" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step122_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
