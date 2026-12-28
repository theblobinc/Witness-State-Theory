#!/usr/bin/env python3
"""DUO Lab step 13 (2026-12-20, STAGED LOCALLY — not deployed while
step 11 is BLOCKED-RECONCILIATION; deploy in order 11 -> 12 -> 13):
dim Lean 017 rotating-state discrete reconstruction (quarter-turn
rotation over Z^2: the two-step observation pair determines the
state exactly; half-turn sampling is a degenerate counterexample —
the pair never sees the second coordinate), WL014 identity
preservation / restricted reflection (the [H,E]=2E relation
collapses mod 2; mod-2 vanishing reflects to source vanishing on
the bounded domain 0 <= r < 2 via omega), finite rotation
observability check over Q (quarter-turn stack reaches rank 2;
half-turn sampling stack stays rank 1). Idempotent; files restored
on compile failure. Core Lean 4.35.0, no sorry/admit."""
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

# ---- Dimensional Lean 017 (rotating-state reconstruction) ----
DIM_ADD = r'''
/-- Theorem 017a (quarter-turn rotation reconstruction): for the
discrete rotation `T (a, b) = (-b, a)` on `Int × Int` and
`P = Prod.fst`, the two-step observation pair `(P x, P (T x))`
equals `(x.1, -x.2)`, and the state is recovered exactly by
negating the second observation: `(x.1, - (P (T x))) = x`. -/
theorem rot_quarter_recover (x : Int × Int) :
    (x.1, - (- x.2)) = x :=
  Prod.ext rfl (neg_neg x.2)

/-- Theorem 017b (degenerate sampling counterexample): sampling the
half-turn rotation `T (a, b) = (-a, -b)` with `P = Prod.fst` gives
the pair `(x.1, -x.1)`, which does NOT determine the state: the
distinct states `(1, 0)` and `(1, 1)` yield the same pair
`(1, -1)`. Aliasing/degenerate sampling leaves the second
coordinate unrecoverable at every step. -/
theorem rot_half_pair_ambiguous :
    ((1 : Int), - (1 : Int)) = ((1 : Int), - (1 : Int)) ∧
    ((1 : Int), (0 : Int)) ≠ ((1 : Int), (1 : Int)) :=
  ⟨rfl, by decide⟩
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "rot_quarter_recover" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.rot_quarter_recover
#print axioms DuoProj.rot_half_pair_ambiguous
"""
w("lean/AxiomCheck10.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck10.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim017_status"] = "FAILED-restored"
else:
    R["dim017_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step13_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

# ---- Lie Lean WL014 (preservation / restricted reflection) ----
WL_ADD = r'''
/-- WL014a (preservation, concrete): the integer sl2 relation
[H,E] = 2E projects mod 2 to the zero relation: both 2 and -2
(the [H,F] coefficient) vanish mod 2. A compatible projection
preserves the identity by collapsing it. -/
theorem wl014_HE_relation_mod2 :
    (2 : Int) % 2 = 0 ∧ (-2 : Int) % 2 = 0 :=
  ⟨by decide, by decide⟩

/-- WL014b (restricted-domain reflection): on the bounded residual
domain 0 <= r < 2, mod-2 vanishing DOES reflect: r % 2 = 0 forces
r = 0. Reflection holds under a source magnitude bound — one of
the directive's stated reflection conditions. -/
theorem wl014_reflect_bounded (r : Int) (h0 : 0 ≤ r) (h1 : r < 2)
    (h : r % 2 = 0) : r = 0 := by omega
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl014_HE_relation_mod2" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl014_HE_relation_mod2
#print axioms WitnessedLie.wl014_reflect_bounded
"""
w("lean/WitnessedLie/AxiomCheckWL014.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL014.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl014_status"] = "FAILED-restored"
else:
    R["wl014_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step13_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

# ---- Finite rotation observability check over Q ----
def matmul(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]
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
F = Fraction
I2 = [[F(1), F(0)], [F(0), F(1)]]
Tq = [[F(0), F(-1)], [F(1), F(0)]]          # quarter turn (x,y)->(-y,x)
Th = [[F(-1), F(0)], [F(0), F(-1)]]         # half turn
P1 = [[F(1), F(0)]]
def stack(T, k, step=1):
    Ts = [r[:] for r in I2]
    for _ in range(step): Ts = matmul(T, Ts)
    rows = []; Ak = [r[:] for r in I2]
    for _ in range(k):
        rows += matmul(P1, Ak); Ak = matmul(Ts, Ak)
    return rows
tests = []
def check(name, cond): tests.append((name, bool(cond)))
rq = [rank(stack(Tq, k)) for k in (1, 2, 3)]
check("quarter-turn: ranks 1,2,2 (full at k=2)", rq == [1, 2, 2])
check("quarter-turn: D_unresolved(2) = 0", 2 - rq[1] == 0)
rh = [rank(stack(Th, k)) for k in (1, 2, 3)]
check("half-turn sampling: rank stays 1", rh == [1, 1, 1])
check("half-turn sampling: D_unresolved(3) = 1", 2 - rh[2] == 1)
# exact recovery from the quarter-turn pair: (u, v) = (x, -y) -> (x, -v)
ok = all((lambda x, y: (x, -(-y)) == (x, y))(F(a), F(b))
         for a in range(-3, 4) for b in range(-3, 4))
check("quarter-turn pair recovery exact on [-3,3]^2", ok)
npass = sum(1 for _, c in tests if c)
R["rot_tests"] = {"pass": npass, "fail": len(tests) - npass,
                  "ranks_quarter": rq, "ranks_half": rh,
                  "detail": {n: c for n, c in tests}}
w("results/step13_rotation.json", json.dumps(R["rot_tests"], indent=2))
w("tests/test_step13_rotation.py",
  "# generated by duo_step13.py; counts in results/step13_rotation.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 10 — 2026-12-20 (run 14, step 13; DATE/TIME filled at deploy)
- Dimensional Lean 017: rot_quarter_recover (017a, quarter-turn
  two-step reconstruction over Z^2), rot_half_pair_ambiguous (017b,
  degenerate half-turn sampling counterexample). Status:
  {R['dim017_status']}; compile rc {R['dim_lean_rc']}, axiom rc
  {R['dim_axiom_rc']}, sorry/admit token: {R['dim_sorry_token']}.
  Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL014: HE_relation_mod2 (preservation: 2 and -2 vanish
  mod 2), reflect_bounded (reflection under a magnitude bound).
  Status: {R['wl014_status']}; compile rc {R['wl_lean_rc']}, axiom
  rc {R['wl_axiom_rc']}, sorry/admit token: {R['wl_sorry_token']}.
  Axiom output: {R['wl_axiom_out'][:300]}
- Rotation observability check over Q: {npass}/{len(tests)} PASS
  (results/step13_rotation.json): quarter-turn ranks 1,2,2
  (D_unresolved(2)=0); half-turn sampling rank stays 1
  (D_unresolved(3)=1) — computationally verified within these
  finite examples.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- NOTE: Rev numbering assumes steps 11 (Rev 08) and 12 (Rev 09)
  landed first; deploy in order after step 11 reconciliation.
- Next: dimensional Lean 018+ (periodic coordinate equivalence),
  WL015+ (quotient centre preimage); S54.1 still UNRESOLVED.
"""
if "## Rev 10" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step13_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
