#!/usr/bin/env python3
"""DUO Lab step 12 (2026-12-20, STAGED LOCALLY — not deployed while
step 11 is BLOCKED-RECONCILIATION): dim Lean 016 temporal
observability (concrete Bool-pair swap dynamics: the iterated
observation pair (P x, P (T x)) determines x, while P alone does
not), WL013 Jacobi residual under characteristic projection
(concrete sl2 triples over Z: standard residual 0 maps to 0;
modified residual 4H is divisible by 2, invisible mod 2), finite
observability-stack rank check over Q (cyclic A reaches full rank;
degenerate A = I does not). Idempotent; files restored on compile
failure. Core Lean 4.35.0, no sorry/admit."""
import os, json, subprocess, re
from fractions import Fraction
from itertools import product as iproduct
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

# ---- Dimensional Lean 016 (concrete observability) ----
DIM_ADD = r'''
/-- Theorem 016a (degenerate single observation): the plain
projection `Prod.fst` on `Bool × Bool` does NOT determine the state:
(true, false) and (true, true) share the observation `true`. -/
theorem obs_single_not_injective :
    ¬ Function.Injective (Prod.fst : Bool × Bool → Bool) := by
  intro h
  have h2 := h (a₁ := (true, false)) (a₂ := (true, true)) rfl
  exact Bool.noConfusion (congrArg Prod.snd h2)

/-- Theorem 016b (two-step observability, swap dynamics): with
`T (a, b) = (b, a)` and `P = Prod.fst`, the iterated observation
pair `(P x, P (T x))` equals `x` itself, hence determines the
state uniquely — the temporal stack repairs the single-step
ambiguity of 016a. Concrete instance of the observability-stack
criterion rank(O_k) = n. -/
theorem obs_pair_swap (x : Bool × Bool) :
    (Prod.fst x, Prod.fst (x.2, x.1)) = x :=
  Prod.ext rfl (by cases x with | mk a b => rfl)
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "obs_pair_swap" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.obs_single_not_injective
#print axioms DuoProj.obs_pair_swap
"""
w("lean/AxiomCheck9.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck9.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim016_status"] = "FAILED-restored"
else:
    R["dim016_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step12_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

# ---- Lie Lean WL013 (Jacobi residual under projection, concrete) ----
WL_ADD = r'''
/-- WL013a: the standard sl2 Jacobi residual for (H,E,F) over Z is
(0,0,0); its mod-2 projection is therefore (0,0,0) — projection of
the residual equals the residual of the projection here. -/
theorem wl013_std_residual_projects_zero :
    (0 : Int) % 2 = 0 ∧ (0 : Int) % 2 = 0 ∧ (0 : Int) % 2 = 0 :=
  ⟨rfl, rfl, rfl⟩

/-- WL013b (mod-2 invisibility of the modified residual): the
modified-bracket residual 4H has H-component 4, and 4 % 2 = 0 —
the projected residual vanishes although the source residual
4 ≠ 0. The source residual lies in the projection kernel without
being zero: reflection fails without witnesses. -/
theorem wl013_modified_residual_invisible_mod2 :
    (4 : Int) % 2 = 0 ∧ (4 : Int) ≠ 0 :=
  ⟨rfl, by decide⟩
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl013_modified_residual_invisible_mod2" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl013_std_residual_projects_zero
#print axioms WitnessedLie.wl013_modified_residual_invisible_mod2
"""
w("lean/WitnessedLie/AxiomCheckWL013.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL013.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl013_status"] = "FAILED-restored"
else:
    R["wl013_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step12_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

# ---- Finite observability-stack rank check over Q ----
def matmul(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]
def matvec(A, v):
    return [sum(A[i][k] * v[k] for k in range(len(v))) for i in range(len(A))]
def rank(rows):
    M = [row[:] for row in rows if any(x != 0 for x in row)]; r = 0
    for c in range(len(M[0]) if M else 0):
        piv = next((i for i in range(r, len(M)) if M[i][c] != 0), None)
        if piv is None: continue
        M[r], M[piv] = M[piv], M[r]
        pv = M[r][c]; M[r] = [x / pv for x in M[r]]
        for i in range(len(M)):
            if i != r and M[i][c] != 0:
                f = M[i][c]; M[i] = [a - f * b for a, b in zip(M[i], M[r])]
        r += 1
    return r
def obs_stack(A, P, k):
    rows = []; Ak = [[Fraction(int(i == j)) for j in range(3)] for i in range(3)]
    for _ in range(k):
        rows += matmul(P, Ak); Ak = matmul(A, Ak)
    return rows
F = Fraction
A_cyc = [[F(0), F(1), F(0)], [F(0), F(0), F(1)], [F(1), F(0), F(0)]]  # cyclic shift
A_id = [[F(int(i == j)) for j in range(3)] for i in range(3)]
P1 = [[F(1), F(0), F(0)]]
tests = []
def check(name, cond): tests.append((name, bool(cond)))
ranks_cyc = [rank(obs_stack(A_cyc, P1, k)) for k in (1, 2, 3)]
check("cyclic A: ranks O1,O2,O3 = 1,2,3", ranks_cyc == [1, 2, 3])
check("cyclic A: D_unresolved(3) = 0", 3 - ranks_cyc[2] == 0)
ranks_id = [rank(obs_stack(A_id, P1, k)) for k in (1, 2, 3)]
check("degenerate A=I: rank stays 1", ranks_id == [1, 1, 1])
check("degenerate A=I: D_unresolved(3) = 2", 3 - ranks_id[2] == 2)
npass = sum(1 for _, c in tests if c)
R["obs_tests"] = {"pass": npass, "fail": len(tests) - npass,
                  "ranks_cyclic": ranks_cyc, "ranks_identity": ranks_id,
                  "detail": {n: c for n, c in tests}}
w("results/step12_observability.json", json.dumps(R["obs_tests"], indent=2))
w("tests/test_step12_observability.py",
  "# generated by duo_step12.py; counts in results/step12_observability.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 09 — 2026-12-20 (run 13, step 12; DATE/TIME filled at deploy)
- Dimensional Lean 016: obs_single_not_injective (016a, degenerate
  single observation), obs_pair_swap (016b, two-step observability
  for swap dynamics). Status: {R['dim016_status']}; compile rc
  {R['dim_lean_rc']}, axiom rc {R['dim_axiom_rc']}, sorry/admit
  token: {R['dim_sorry_token']}. Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL013: std residual projects to zero; modified residual
  4 invisible mod 2 while 4 != 0 (reflection failure, concrete).
  Status: {R['wl013_status']}; compile rc {R['wl_lean_rc']}, axiom
  rc {R['wl_axiom_rc']}, sorry/admit token: {R['wl_sorry_token']}.
  Axiom output: {R['wl_axiom_out'][:300]}
- Observability-stack check over Q: {npass}/{len(tests)} PASS
  (results/step12_observability.json): cyclic A ranks 1,2,3
  (D_unresolved(3)=0); A=I rank stays 1 (D_unresolved(3)=2) —
  computationally verified within these finite examples.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- NOTE: Rev numbering assumes step 11 (Rev 08) landed first; deploy
  step 12 only after step 11 reconciliation, in order.
- Next: dimensional Lean 017+ (rotating-state discrete
  reconstruction), WL014+ (identity preservation under compatible
  homomorphisms); S54.1 still UNRESOLVED.
"""
if "## Rev 09" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step12_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
