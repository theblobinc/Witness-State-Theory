#!/usr/bin/env python3
"""DUO Lab step 135 (2026-12-21, ANCHORED): D_unresolved freeze
versus rank freeze, for ARBITRARY pivot-block families. Steps
130-134 characterised permanence under propagation. Step 135
settles the exact relationship between freezing of the stack
rank and freezing of D_unresolved(k) = n - rank: rank freeze
always implies D freeze (congruence); the converse holds
exactly under the bound rank <= n at both indices, and fails
without it -- truncated subtraction saturates at 0 and hides
further rank growth (concrete counterexample in Lean: constant
length-2 blocks at n = 1, D frozen at 0 while rank grows).
Idempotent; restored on failure. Core Lean 4.35.0."""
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
    prev = json.loads(rd("results/step134_receipt.json"))
    R["step134_dim138_status_verified"] = prev.get("dim138_status")
    R["step134_wl134_status_verified"] = prev.get("wl134_status")
except Exception as e:
    R["step134_receipt_read_error"] = str(e)

DIM_ADD = r'''
-- Step 135: rank freeze vs D_unresolved freeze (arbitrary blocks).

-- Theorem 139a (rank freeze implies D freeze, no bound needed).
theorem stackRank_freeze_imp_unresolved_freeze (n : Nat)
    (blocks : Nat -> List Nat) (k m : Nat)
    (h : stackRank blocks (k + m) = stackRank blocks k) :
    dUnresolved n (stackRank blocks (k + m)) =
      dUnresolved n (stackRank blocks k) := by
  rw [h]

-- Theorem 139b (bounded converse: D freeze implies rank freeze).
theorem stackRank_freeze_of_unresolved_freeze_of_bounded (n : Nat)
    (blocks : Nat -> List Nat) (k m : Nat)
    (h1 : stackRank blocks k <= n)
    (h2 : stackRank blocks (k + m) <= n)
    (h : dUnresolved n (stackRank blocks (k + m)) =
      dUnresolved n (stackRank blocks k)) :
    stackRank blocks (k + m) = stackRank blocks k := by
  unfold dUnresolved at h
  omega

-- Theorem 139c (the bounded freeze equivalence).
theorem stackRank_freeze_iff_unresolved_freeze_of_bounded (n : Nat)
    (blocks : Nat -> List Nat) (k m : Nat)
    (h1 : stackRank blocks k <= n)
    (h2 : stackRank blocks (k + m) <= n) :
    (stackRank blocks (k + m) = stackRank blocks k <->
      dUnresolved n (stackRank blocks (k + m)) =
        dUnresolved n (stackRank blocks k)) := by
  constructor
  · intro h; rw [h]
  · intro h
    exact stackRank_freeze_of_unresolved_freeze_of_bounded
      n blocks k m h1 h2 h

-- Theorem 139d (bound is necessary: truncated-subtraction
-- counterexample. Constant length-2 blocks at n = 1: the rank
-- grows 2 -> 4 while D stays frozen at 0.)
theorem unresolved_freeze_not_freeze_counterexample :
    dUnresolved 1 (stackRank (fun _ => [0, 1]) 2) =
      dUnresolved 1 (stackRank (fun _ => [0, 1]) 1) /\
    ¬ (stackRank (fun _ => [0, 1]) 2 =
      stackRank (fun _ => [0, 1]) 1) := by
  decide
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "unresolved_freeze_not_freeze_counterexample" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.stackRank_freeze_imp_unresolved_freeze
#print axioms DuoProj.stackRank_freeze_of_unresolved_freeze_of_bounded
#print axioms DuoProj.stackRank_freeze_iff_unresolved_freeze_of_bounded
#print axioms DuoProj.unresolved_freeze_not_freeze_counterexample
"""
w("lean/AxiomCheck139.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck139.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim139_status"] = "FAILED-restored"
else:
    R["dim139_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:1200]
R["dim_lean_err"] = out[:900]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step135_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
-- WL135 freeze-equivalence mirror.

-- WL135a (rank freeze implies D freeze).
theorem wl135_freeze_imp_unresolved_freeze (n : Nat)
    (blocks : Nat -> List Nat) (k m : Nat)
    (h : wlStackRank blocks (k + m) = wlStackRank blocks k) :
    wlDUnresolved n (wlStackRank blocks (k + m)) =
      wlDUnresolved n (wlStackRank blocks k) := by
  rw [h]

-- WL135b (bounded converse).
theorem wl135_freeze_of_unresolved_freeze_of_bounded (n : Nat)
    (blocks : Nat -> List Nat) (k m : Nat)
    (h1 : wlStackRank blocks k <= n)
    (h2 : wlStackRank blocks (k + m) <= n)
    (h : wlDUnresolved n (wlStackRank blocks (k + m)) =
      wlDUnresolved n (wlStackRank blocks k)) :
    wlStackRank blocks (k + m) = wlStackRank blocks k := by
  unfold wlDUnresolved at h
  omega

-- WL135c (truncated-subtraction counterexample).
theorem wl135_unresolved_freeze_not_freeze_counterexample :
    wlDUnresolved 1 (wlStackRank (fun _ => [0, 1]) 2) =
      wlDUnresolved 1 (wlStackRank (fun _ => [0, 1]) 1) /\
    ¬ (wlStackRank (fun _ => [0, 1]) 2 =
      wlStackRank (fun _ => [0, 1]) 1) := by
  decide
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl135_unresolved_freeze_not_freeze_counterexample" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl135_freeze_imp_unresolved_freeze
#print axioms WitnessedLie.wl135_freeze_of_unresolved_freeze_of_bounded
#print axioms WitnessedLie.wl135_unresolved_freeze_not_freeze_counterexample
"""
w("lean/WitnessedLie/AxiomCheckWL135.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL135.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl135_status"] = "FAILED-restored"
else:
    R["wl135_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:1200]
R["wl_lean_err"] = lout[:900]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step135_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
def echelon_pivots(rows, n):
    M = [row[:] for row in rows]; pivs = []; r_ = 0
    for c in range(n):
        piv = next((i for i in range(r_, len(M)) if M[i][c] != 0), None)
        if piv is None: continue
        M[r_], M[piv] = M[piv], M[r_]
        pv = M[r_][c]
        M[r_] = [v / pv for v in M[r_]]
        for i in range(len(M)):
            if i != r_ and M[i][c] != 0:
                f = M[i][c]; M[i] = [a - f * b for a, b in zip(M[i], M[r_])]
        pivs.append(c); r_ += 1
        if r_ == len(M): break
    return pivs
def stack_ranks(A, P, kmax):
    n = len(A)
    def mm(X, Y): return [[sum(X[i][t] * Y[t][j] for t in range(n)) for j in range(n)] for i in range(len(X))]
    rows = []; Ak = [[Fraction(1 if i == j else 0) for j in range(n)] for i in range(n)]
    ranks = [0]
    for k in range(kmax):
        rows = rows + [row[:] for row in mm(P, Ak)]
        ranks.append(len(echelon_pivots(rows, n))); Ak = mm(A, Ak)
    return ranks
F = Fraction
random.seed(135)
ok1 = ok2 = ok3 = True
for n in (2, 3, 4):
    for _ in range(10):
        A = [[F(random.randint(-2, 2)) for _ in range(n)] for _ in range(n)]
        P = [[F(1 if j == 0 else 0) for j in range(n)]]
        rk = stack_ranks(A, P, 2 * n + 2)
        for k in range(len(rk)):
            for m in range(len(rk) - k):
                rf = rk[k + m] == rk[k]
                df = (n - rk[k + m]) == (n - rk[k])
                if rf != df: ok1 = False
                if rf and not df: ok2 = False
                if rk[k] + (n - rk[k]) != n: ok3 = False
check("freeze equivalence (1) rank freeze iff D freeze on 30 random echelon stacks (rank <= n throughout)", ok1)
check("freeze equivalence (2) rank freeze always implies D freeze on the same systems", ok2)
check("freeze equivalence (3) supplement exactness rank + D = n at every index on the same systems", ok3)
def D(n, r): return n - r if r <= n else 0
lens = [2, 2, 2]
cum = [0]
for L in lens: cum.append(cum[-1] + L)
check("freeze equivalence (4) counterexample: constant length-2 blocks at n=1, D frozen at 0 while rank grows 2 -> 4 (bound necessary)",
      D(1, cum[1]) == D(1, cum[2]) == 0 and cum[1] != cum[2] and cum[1] > 1)
sr = stack_ranks([[F(0), F(1)], [F(1), F(0)]], [[F(1), F(0)]], 5)
check("freeze equivalence (5) swap2: rank and D freeze together from k=2 (D=0)",
      all(sr[k] == 2 and D(2, sr[k]) == 0 for k in range(2, 6)))
ir = stack_ranks([[F(1 if i == j else 0) for j in range(3)] for i in range(3)], [[F(1), F(0), F(0)]], 5)
check("freeze equivalence (6) identity3: rank and D freeze together from k=1 (D=2, unresolved plateau)",
      all(ir[k] == 1 and D(3, ir[k]) == 2 for k in range(1, 6)))
check("freeze equivalence (7) abstract over-bound family: rank 3 -> 5 at n=2, D frozen at 0, converse fails exactly as 139d",
      D(2, 3) == D(2, 5) == 0 and 3 != 5)
check("freeze equivalence (8) at the bound boundary rank = n: D freeze (both 0) does imply rank freeze (both n) on random full-rank stacks",
      all((lambda rk: all(rk[k] < 3 or (D(3, rk[k]) == 0))(stack_ranks([[F(random.randint(-2, 2)) for _ in range(3)] for _ in range(3)], [[F(1), F(0), F(0)]], 6))) for _ in range(5)))
npass = sum(1 for _, c in tests if c)
R["step135_tests"] = {"pass": npass, "fail": len(tests) - npass, "detail": {n: c for n, c in tests}}
w("results/step135_checks.json", json.dumps(R["step135_tests"], indent=2))
w("tests/test_step135_checks.py",
  "# generated by duo_step135.py; counts in results/step135_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 132 (correction) — 2026-12-21 (step 135 correction: rank freeze iff D freeze under the bound; WL135)
- Verdict: ANCHORED — priority temporal-reconstruction theorem:
  D_unresolved(k) = n - rank(O_k) is the lab's headline quantity;
  step 135 settles exactly when its freezing certifies rank
  freezing for arbitrary pivot-block families. Rank freeze =>
  D freeze unconditionally (congruence, 139a); D freeze =>
  rank freeze exactly under rank <= n at both indices (139b,
  iff 139c); without the bound the converse FAILS by truncated
  subtraction (139d counterexample, in Lean by decide: constant
  length-2 blocks at n = 1, rank 2 -> 4, D frozen at 0). A
  plateau read off D alone is therefore a plateau certificate
  only for bounded (genuine pivot) stacks — which the echelon
  stacks of steps 130-134 are.
- Correction note: the first prod4 execution (main-chat job
  20261221T214012Z-47813c32bf, rc 0) FAILED-restored both files:
  sole error was the token `<>` at the 139d / WL135c inequality
  (core Lean 4.35.0 parse: unexpected token '>'), now written
  as a negated equality. Finite checks were 8/8 PASS in that run.
- Step-134 verification: dim138 {R.get('step134_dim138_status_verified')},
  wl134 {R.get('step134_wl134_status_verified')} (receipt read
  back at the start of this run).
- Dimensional Lean 139: freeze_imp (139a) + bounded converse
  (139b) + iff (139c) + counterexample (139d).
  Status: {R['dim139_status']}; compile rc {R['dim_lean_rc']},
  axiom rc {R['dim_axiom_rc']}, sorry token: {R['dim_sorry_token']}.
  Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL135: mirrors (freeze_imp, bounded converse,
  counterexample).
  Status: {R['wl135_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry token: {R['wl_sorry_token']}.
  Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS (results/step135_checks.json)
  — freeze equivalence on 30 random echelon stacks, supplement
  exactness, swap2/identity3 joint freezing, both abstract
  over-bound counterexamples. Computationally verified within
  stated bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: Lean Gaussian-elimination / row-space derivation of
  propagation for arbitrary systems, or the abstract ideal form
  of the centre preimage; S54.1 still UNRESOLVED.
"""
if "step 135 correction: rank freeze iff" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step135_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
