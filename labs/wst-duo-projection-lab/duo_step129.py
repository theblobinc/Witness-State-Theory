#!/usr/bin/env python3
"""DUO Lab step 129 (2026-12-21, ANCHORED): concrete Lean rank
sequences for named observability systems (swap2, cyclic3,
identity3, quarter-turn), connecting step 128's abstract rank form
to computed stacks; dim133 + WL129. Idempotent; restored on failure.
Core Lean 4.35.0, no sorry/admit."""
import os, json, subprocess, re
from fractions import Fraction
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
    prev = json.loads(rd("results/step128_receipt.json"))
    R["step128_dim132_status_verified"] = prev.get("dim132_status")
    R["step128_wl128_status_verified"] = prev.get("wl128_status")
except Exception as e:
    R["step128_receipt_read_error"] = str(e)

DIM_ADD = r'''
/-- Concrete observability rank sequences (step 129). The closed
    forms below are the exact ranks of the observability stacks
    O_k = [P; PA; ...; PA^(k-1)] of the named systems, computed
    exactly over Q in results/step129_checks.json (swap2 and the
    quarter-turn reach full rank at depth 2; the 3-cycle and the
    nilpotent shift reach it at depth 3; identity dynamics with a
    rank-1 observation never gain rank). k counts stack blocks
    starting at 0: r k is the rank after k+1 blocks. Match-based
    definitions (definitionally reducing) because core-Lean omega
    treats Nat.min as opaque -- recorded from the first step-129
    run's errors. -/
def rankSwap2 : Nat -> Nat
  | 0 => 1
  | _ + 1 => 2
def rankCyc3 : Nat -> Nat
  | 0 => 1
  | 1 => 2
  | _ + 2 => 3
def rankId3 (_k : Nat) : Nat := 1
def rankZero (n _k : Nat) : Nat := 0

/-- Theorem 133a (swap2 rank sequence is monotone). -/
theorem rankSwap2_mono (k : Nat) : rankSwap2 k <= rankSwap2 (k + 1) := by
  cases k with
  | zero => decide
  | succ _k => show (2 : Nat) <= 2; exact Nat.le_refl 2

/-- Theorem 133b (swap2 fully reconstructs from depth 2 on:
    D_unresolved = 0 for k >= 1, and D = 1 at depth 1). -/
theorem rankSwap2_unresolved_succ (k : Nat) :
    dUnresolved 2 (rankSwap2 (k + 1)) = 0 :=
  rfl
theorem rankSwap2_unresolved_zero :
    dUnresolved 2 (rankSwap2 0) = 1 := by
  decide

/-- Theorem 133c (cyclic3 rank sequence is monotone and reaches
    full rank at depth 3). -/
theorem rankCyc3_mono (k : Nat) : rankCyc3 k <= rankCyc3 (k + 1) := by
  cases k with
  | zero => decide
  | succ k => cases k with
    | zero => decide
    | succ _k => show (3 : Nat) <= 3; exact Nat.le_refl 3
theorem rankCyc3_unresolved_two :
    dUnresolved 3 (rankCyc3 2) = 0 := by
  decide
theorem rankCyc3_unresolved_one :
    dUnresolved 3 (rankCyc3 1) = 1 := by
  decide

/-- Theorem 133d (identity dynamics, rank-1 observation: the
    unresolved count never drops -- degenerate sampling made
    concrete; no supplementary temporal depth helps). -/
theorem rankId3_unresolved (k : Nat) :
    dUnresolved 3 (rankId3 k) = 2 :=
  rfl

/-- Theorem 133e (zero observation: nothing is ever resolved). -/
theorem rankZero_unresolved (n k : Nat) :
    dUnresolved n (rankZero n k) = n := by
  unfold rankZero dUnresolved; omega

/-- Theorem 133f (the concrete sequences satisfy step 128's
    abstract hypotheses, so its conclusions instantiate: swap2's
    unresolved count is antitone by the general theorem). -/
theorem rankSwap2_unresolved_antitone (k : Nat) :
    dUnresolved 2 (rankSwap2 (k + 1)) <= dUnresolved 2 (rankSwap2 k) :=
  obs_unresolved_antitone_seq 2 rankSwap2 rankSwap2_mono k
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "rankSwap2_mono" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.rankSwap2_mono
#print axioms DuoProj.rankSwap2_unresolved_succ
#print axioms DuoProj.rankSwap2_unresolved_zero
#print axioms DuoProj.rankCyc3_mono
#print axioms DuoProj.rankCyc3_unresolved_two
#print axioms DuoProj.rankId3_unresolved
#print axioms DuoProj.rankZero_unresolved
#print axioms DuoProj.rankSwap2_unresolved_antitone
"""
w("lean/AxiomCheck133.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck133.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim133_status"] = "FAILED-restored"
else:
    R["dim133_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:1000]
R["dim_lean_err"] = out[:900]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step129_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL129 concrete rank sequences, Lie-side mirror (wlDUnresolved).
    Match-based definitions, as in the dimensional file. -/
def wlRankSwap2 : Nat -> Nat
  | 0 => 1
  | _ + 1 => 2
def wlRankId3 (_k : Nat) : Nat := 1

/-- WL129a (swap2 monotone, Lie side). -/
theorem wl129_swap2_mono (k : Nat) : wlRankSwap2 k <= wlRankSwap2 (k + 1) := by
  cases k with
  | zero => decide
  | succ _k => show (2 : Nat) <= 2; exact Nat.le_refl 2

/-- WL129b (swap2 unresolved vanishes from depth 2 on). -/
theorem wl129_swap2_unresolved_succ (k : Nat) :
    wlDUnresolved 2 (wlRankSwap2 (k + 1)) = 0 :=
  rfl

/-- WL129c (identity3 unresolved constant 2). -/
theorem wl129_id3_unresolved (k : Nat) :
    wlDUnresolved 3 (wlRankId3 k) = 2 :=
  rfl
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl129_swap2_mono" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl129_swap2_mono
#print axioms WitnessedLie.wl129_swap2_unresolved_succ
#print axioms WitnessedLie.wl129_id3_unresolved
"""
w("lean/WitnessedLie/AxiomCheckWL129.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL129.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl129_status"] = "FAILED-restored"
else:
    R["wl129_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:1000]
R["wl_lean_err"] = lout[:900]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step129_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
def rank(rows, n):
    M = [row[:] for row in rows]; r_ = 0
    for c in range(n):
        piv = next((i for i in range(r_, len(M)) if M[i][c] != 0), None)
        if piv is None: continue
        M[r_], M[piv] = M[piv], M[r_]
        pv = M[r_][c]
        M[r_] = [v / pv for v in M[r_]]
        for i in range(len(M)):
            if i != r_ and M[i][c] != 0:
                f = M[i][c]; M[i] = [a - f * b for a, b in zip(M[i], M[r_])]
        r_ += 1
        if r_ == len(M): break
    return r_
def stack_ranks(A, P, kmax):
    n = len(A)
    def mm(X, Y): return [[sum(X[i][t] * Y[t][j] for t in range(n)) for j in range(n)] for i in range(len(X))]
    rows = []; Ak = [[Fraction(1 if i == j else 0) for j in range(n)] for i in range(n)]
    seq = []
    for k in range(kmax):
        rows = rows + [row[:] for row in mm(P, Ak)]
        seq.append(rank(rows, n))
        Ak = mm(A, Ak)
    return seq
F = Fraction
swap2 = stack_ranks([[F(0),F(1)],[F(1),F(0)]], [[F(1),F(0)]], 5)
check("concrete (1) swap2 stack ranks = min(2,k+1) = [1,2,2,2,2]", swap2 == [min(2, k+1) for k in range(5)])
quarter = stack_ranks([[F(0),F(-1)],[F(1),F(0)]], [[F(1),F(0)]], 5)
check("concrete (2) quarter-turn stack ranks = min(2,k+1)", quarter == [min(2, k+1) for k in range(5)])
cyc3 = stack_ranks([[F(0),F(1),F(0)],[F(0),F(0),F(1)],[F(1),F(0),F(0)]], [[F(1),F(0),F(0)]], 5)
check("concrete (3) 3-cycle stack ranks = min(3,k+1) = [1,2,3,3,3]", cyc3 == [min(3, k+1) for k in range(5)])
shift3 = stack_ranks([[F(0),F(1),F(0)],[F(0),F(0),F(1)],[F(0),F(0),F(0)]], [[F(1),F(0),F(0)]], 5)
check("concrete (4) nilpotent shift3 stack ranks = min(3,k+1)", shift3 == [min(3, k+1) for k in range(5)])
id3 = stack_ranks([[F(1 if i==j else 0) for j in range(3)] for i in range(3)], [[F(1),F(0),F(0)]], 5)
check("concrete (5) identity3 stack ranks constant 1 (D=2 at every depth)", id3 == [1]*5)
zero3 = stack_ranks([[F(0),F(1),F(0)],[F(0),F(0),F(1)],[F(1),F(0),F(0)]], [[F(0),F(0),F(0)]], 4)
check("concrete (6) zero observation stack ranks constant 0 (D=n)", zero3 == [0]*4)
full2 = stack_ranks([[F(0),F(1)],[F(1),F(0)]], [[F(1),F(0)],[F(0),F(1)]], 3)
check("concrete (7) full observation (P=I) stack rank = n from depth 1", full2 == [2]*3)
check("concrete (8) closed forms reproduce D: swap2 D=[1,0,0], cyc3 D=[2,1,0], id3 D=[2,2,2]",
      [2-s for s in swap2[:3]] == [1,0,0] and [3-s for s in cyc3[:3]] == [2,1,0] and [3-s for s in id3[:3]] == [2,2,2])
npass = sum(1 for _, c in tests if c)
R["step129_tests"] = {"pass": npass, "fail": len(tests) - npass, "detail": {n: c for n, c in tests}}
w("results/step129_checks.json", json.dumps(R["step129_tests"], indent=2))
w("tests/test_step129_checks.py",
  "# generated by duo_step129.py; counts in results/step129_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 126 (correction) — 2026-12-21 (step 129 fixed2: concrete Lean rank sequences for named systems; WL129)
- Verdict: ANCHORED — priority temporal-reconstruction theorem:
  step 128's named next item, connecting the abstract rank form
  to concrete systems. (First step-129 run FAILED-restored: core-Lean omega treats Nat.min as opaque; the second re-run additionally found decide rejects free-variable goals; this fixed2 re-run uses rfl/show proofs on the match-based definitions.) The closed-form rank sequences of named
  observability stacks are now Lean definitions, their
  monotonicity and D_unresolved values are proved, and step
  128's general theorem is instantiated on them (133f). A fully
  general Lean matrix-rank definition remains a recorded target,
  NOT claimed: the closed forms are tied to the systems by the
  exact rational computations below.
- Step-128 verification: dim132 {R.get('step128_dim132_status_verified')},
  wl128 {R.get('step128_wl128_status_verified')} (receipt read
  back at the start of this run).
- Dimensional Lean 133: rankSwap2/rankCyc3/rankId3/rankZero
  definitions + rankSwap2_mono + rankSwap2_unresolved_succ/_zero
  + rankCyc3_mono + rankCyc3_unresolved_two/_one +
  rankId3_unresolved (degenerate: D stays 2 at every depth) +
  rankZero_unresolved + rankSwap2_unresolved_antitone (via
  step 128). Status: {R['dim133_status']}; compile rc
  {R['dim_lean_rc']}, axiom rc {R['dim_axiom_rc']}, sorry token:
  {R['dim_sorry_token']}. Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL129: wlRankSwap2/wlRankId3 + wl129_swap2_mono +
  wl129_swap2_unresolved_succ + wl129_id3_unresolved.
  Status: {R['wl129_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry token: {R['wl_sorry_token']}.
  Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS (results/step129_checks.json)
  — exact rational stack ranks over Q for swap2, quarter-turn,
  3-cycle, nilpotent shift3, identity3, zero observation and
  full observation match the Lean closed forms pointwise.
  Computationally verified within stated bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: a general Lean matrix/stack rank definition (row-list
  encoding with proved monotonicity), or the abstract ideal
  form of the centre preimage; S54.1 still UNRESOLVED.
"""
if "step 129 fixed2:" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step129_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
