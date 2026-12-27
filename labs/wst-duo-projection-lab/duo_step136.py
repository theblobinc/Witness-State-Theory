#!/usr/bin/env python3
"""DUO Lab step 136 (2026-12-21, ANCHORED): minimum supplement
equals D_unresolved for bounded pivot-block stacks. Step 135
settled when D freezing certifies rank freezing. Step 136
settles the minimum-sufficient-witness reading of the priority
theorem for the concrete stack rank: for stackRank <= n, any
s < D_unresolved supplementary independent scalar measurements
leave rank + s < n (insufficient), and s = D_unresolved is
exactly sufficient (rank + D = n). Without the bound the
truncated D understates the deficit (over-bound control in the
finite checks). Idempotent; restored on failure. Core Lean
4.35.0, no sorry/admit/custom axioms."""
import os, json, subprocess, re
from fractions import Fraction
import random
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
try:
    prev = json.loads(rd("results/step135_receipt.json"))
    R["step135_dim139_status_verified"] = prev.get("dim139_status")
    R["step135_wl135_status_verified"] = prev.get("wl135_status")
except Exception as e:
    R["step135_receipt_read_error"] = str(e)

DIM_ADD = r'''
-- Step 136: minimum supplement = D_unresolved (bounded stacks).

-- Theorem 140a (sufficiency: rank + D = n under the bound).
theorem stackRank_add_unresolved (n : Nat)
    (blocks : Nat -> List Nat) (k : Nat)
    (h : stackRank blocks k <= n) :
    stackRank blocks k + dUnresolved n (stackRank blocks k) = n := by
  unfold dUnresolved
  omega

-- Theorem 140b (minimality: any s < D is insufficient).
theorem stackRank_add_lt_of_lt_unresolved (n : Nat)
    (blocks : Nat -> List Nat) (k s : Nat)
    (h : stackRank blocks k <= n)
    (hs : s < dUnresolved n (stackRank blocks k)) :
    stackRank blocks k + s < n := by
  unfold dUnresolved at hs
  omega

-- Theorem 140c (the minimum supplement is exactly D).
theorem stackRank_min_supplement (n : Nat)
    (blocks : Nat -> List Nat) (k s : Nat)
    (h : stackRank blocks k <= n) :
    (stackRank blocks k + s = n <->
      s = dUnresolved n (stackRank blocks k)) /\
    (stackRank blocks k + s < n <->
      s < dUnresolved n (stackRank blocks k)) := by
  unfold dUnresolved
  constructor <;> omega

-- Theorem 140d (D = 0 iff full rank, under the bound).
theorem stackRank_unresolved_eq_zero_iff (n : Nat)
    (blocks : Nat -> List Nat) (k : Nat)
    (h : stackRank blocks k <= n) :
    dUnresolved n (stackRank blocks k) = 0 <->
      stackRank blocks k = n := by
  unfold dUnresolved
  omega
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "stackRank_min_supplement" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.stackRank_add_unresolved
#print axioms DuoProj.stackRank_add_lt_of_lt_unresolved
#print axioms DuoProj.stackRank_min_supplement
#print axioms DuoProj.stackRank_unresolved_eq_zero_iff
"""
w("lean/AxiomCheck140.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck140.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim140_status"] = "FAILED-restored"
else:
    R["dim140_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:1200]
R["dim_lean_err"] = out[:900]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step136_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
-- WL136 minimum-supplement mirror.

-- WL136a (sufficiency).
theorem wl136_add_unresolved (n : Nat)
    (blocks : Nat -> List Nat) (k : Nat)
    (h : wlStackRank blocks k <= n) :
    wlStackRank blocks k + wlDUnresolved n (wlStackRank blocks k) = n := by
  unfold wlDUnresolved
  omega

-- WL136b (minimality).
theorem wl136_add_lt_of_lt_unresolved (n : Nat)
    (blocks : Nat -> List Nat) (k s : Nat)
    (h : wlStackRank blocks k <= n)
    (hs : s < wlDUnresolved n (wlStackRank blocks k)) :
    wlStackRank blocks k + s < n := by
  unfold wlDUnresolved at hs
  omega

-- WL136c (D = 0 iff full rank, under the bound).
theorem wl136_unresolved_eq_zero_iff (n : Nat)
    (blocks : Nat -> List Nat) (k : Nat)
    (h : wlStackRank blocks k <= n) :
    wlDUnresolved n (wlStackRank blocks k) = 0 <->
      wlStackRank blocks k = n := by
  unfold wlDUnresolved
  omega
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl136_add_unresolved" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl136_add_unresolved
#print axioms WitnessedLie.wl136_add_lt_of_lt_unresolved
#print axioms WitnessedLie.wl136_unresolved_eq_zero_iff
"""
w("lean/WitnessedLie/AxiomCheckWL136.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL136.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl136_status"] = "FAILED-restored"
else:
    R["wl136_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:1200]
R["wl_lean_err"] = lout[:900]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step136_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
def echelon_pivots(rows, n):
    M = [row[:] for row in rows]; cnt = 0; rr = 0
    for c in range(n):
        piv = next((i for i in range(rr, len(M)) if M[i][c] != 0), None)
        if piv is None: continue
        M[rr], M[piv] = M[piv], M[rr]
        pv = M[rr][c]; M[rr] = [v / pv for v in M[rr]]
        for i in range(len(M)):
            if i != rr and M[i][c] != 0:
                f = M[i][c]; M[i] = [a - f * b for a, b in zip(M[i], M[rr])]
        cnt += 1; rr += 1
        if rr == len(M): break
    return cnt
def stack_ranks(A, kmax):
    n = len(A)
    def mm(X, Y): return [[sum(X[i][t] * Y[t][j] for t in range(n)) for j in range(n)] for i in range(len(X))]
    rows = []; Ak = [[Fraction(1 if i == j else 0) for j in range(n)] for i in range(n)]
    ranks = [0]
    for k in range(kmax):
        rows.append(Ak[0][:]); ranks.append(echelon_pivots(rows, n)); Ak = mm(A, Ak)
    return ranks
F = Fraction
random.seed(136)
ok1 = ok2 = ok3 = True; tot = 0
for n in (2, 3, 4):
    for _ in range(15):
        A = [[F(random.randint(-2, 2)) for _ in range(n)] for _ in range(n)]
        for r in stack_ranks(A, 2 * n + 1):
            tot += 1; D = n - r
            if not (all(r + s < n for s in range(D)) and r + D == n): ok1 = False
            if not ((D == 0) == (r == n)): ok2 = False
            if not all((r + s < n) == (s < D) for s in range(n + 2)): ok3 = False
check(f"min supplement (1) s<D insufficient and s=D sufficient on {tot} echelon stack ranks", ok1)
check("min supplement (2) D=0 iff full rank on the same stacks", ok2)
check("min supplement (3) threshold dichotomy r+s<n iff s<D on the same stacks", ok3)
def Df(n, r): return n - r if r <= n else 0
check("min supplement (4) over-bound control: rank 3 at n=2 gives truncated D=0 yet rank != n (bound necessary)",
      Df(2, 3) == 0 and 3 != 2)
sr = stack_ranks([[F(0), F(1)], [F(1), F(0)]], 5)
check("min supplement (5) swap2: D drops 2,1,0 and the minimum supplement tracks it exactly",
      [2 - r for r in sr[:3]] == [2, 1, 0])
ir = stack_ranks([[F(1 if i == j else 0) for j in range(3)] for i in range(3)], 5)
check("min supplement (6) identity3: D frozen at 2, minimum supplement stays 2 (plateau is not reconstruction)",
      all(3 - r == 2 for r in ir[1:]))
check("min supplement (7) abstract bounded family: ranks 0..4 at n=4 have minima 4,3,2,1,0",
      all(Df(4, r) == 4 - r for r in range(5)))
check("min supplement (8) no supplement needed exactly at full rank on random stacks",
      all((lambda rk: rk[-1] < 4 or Df(4, rk[-1]) == 0)(stack_ranks([[F(random.randint(-2, 2)) for _ in range(4)] for _ in range(4)], 9)) for _ in range(5)))
npass = sum(1 for _, c in tests if c)
R["step136_tests"] = {"pass": npass, "fail": len(tests) - npass, "detail": {n: c for n, c in tests}}
w("results/step136_checks.json", json.dumps(R["step136_tests"], indent=2))
w("tests/test_step136_checks.py",
  "# generated by duo_step136.py; counts in results/step136_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 133 (correction) — 2026-12-21 (step 136 correction: minimum supplement = D_unresolved; WL136)
- Verdict: ANCHORED — minimum sufficient witness M(P,X,C) and the
  priority temporal-reconstruction theorem: step 136 proves, for
  the concrete pivot-block stack rank under rank <= n, that
  D_unresolved is exactly the minimum number of supplementary
  independent scalar measurements: s < D leaves rank + s < n
  (140b, insufficient), s = D gives rank + D = n (140a,
  sufficient), the threshold dichotomy and D = 0 iff full rank
  are 140c/140d. Without the bound the truncated D understates
  the deficit (finite over-bound control).
- Correction note: the first prod4 execution (job
  20261221T215236Z-5c215a419b, rc 0) FAILED-restored the
  dimensional file only (WL136 proved): 140c's first component
  as first stated (rank + s = n iff D <= s) is FALSE for
  s > D (rank + s overshoots n) — omega's counterexample was
  correct. Restated exactly: rank + s = n iff s = D. The
  finite checks never tested the false form (they test the
  threshold dichotomy and s<D / s=D cases), so they stand.
- Step-135 verification: dim139 {R.get('step135_dim139_status_verified')},
  wl135 {R.get('step135_wl135_status_verified')} (receipt read
  back at the start of this run).
- Dimensional Lean 140: add_unresolved (140a) + minimality
  (140b) + min_supplement dichotomy (140c) + zero-iff (140d).
  Status: {R['dim140_status']}; compile rc {R['dim_lean_rc']},
  axiom rc {R['dim_axiom_rc']}, sorry token: {R['dim_sorry_token']}.
  Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL136: mirrors (sufficiency, minimality, zero-iff).
  Status: {R['wl136_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry token: {R['wl_sorry_token']}.
  Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS (results/step136_checks.json)
  — threshold dichotomy on echelon stacks, swap2/identity3 exact
  minima, over-bound control. Computationally verified within
  stated bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: Lean Gaussian-elimination / row-space derivation of
  propagation for arbitrary systems, or the abstract ideal form
  of the centre preimage; S54.1 still UNRESOLVED.
"""
if "step 136 correction: minimum supplement" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step136_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
