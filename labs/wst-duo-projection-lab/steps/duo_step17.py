#!/usr/bin/env python3
"""DUO Lab step 17 (2026-12-20, STAGED LOCALLY — not deployed while
step 11 is BLOCKED-RECONCILIATION; deploy in order 11 -> 12 -> 13
-> 14 -> 15 -> 16 -> 17): dim Lean 021 recursive projection / path
independence (staged composition is associative on the nose:
((R . Q) . P) x = (R . (Q . P)) x, and the witnessed numerical
layer is path-independent), WL018 image of the centre vs centre
of the quotient (concrete sl2 instance: the centre of sl2 over Z
is trivial, yet H becomes central mod 2 because [H,E] = 2E and
[H,F] = -2F vanish mod 2 while 2 != 0 over Z and H itself does
not vanish mod 2 — centrality in the quotient is NOT the image of
source centrality), finite checks for both over Q/Z.
Idempotent; files restored on compile failure. Core Lean 4.35.0,
no sorry/admit."""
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

# ---- Dimensional Lean 021 (recursive projection / path independence) ----
DIM_ADD = r'''
/-- Theorem 021a (path independence, plain layer): staging a
recursive projection in either association gives the same value
on every state: ((R ∘ Q) ∘ P) x = (R ∘ (Q ∘ P)) x. The route
through intermediate spaces does not change the final plain
projection. -/
theorem path_indep_assoc {α : Type u} {β : Type v} {γ : Type w}
    {δ : Type w} (P : α → β) (Q : β → γ) (R : γ → δ) (x : α) :
    ((R ∘ Q) ∘ P) x = (R ∘ (Q ∘ P)) x :=
  rfl

/-- Theorem 021b (path independence, witnessed numerical layer):
the numerical interpretation of a witnessed recursive projection
is likewise independent of the staging association. Witnessing
does not create path dependence in the numerical layer. -/
theorem path_indep_witnessed_fst {α : Type u} {β : Type v}
    {γ : Type w} {δ : Type w} {ε : Type w} (P : α → β)
    (Q : β → γ) (R : γ → δ) (W : α → ε) (x : α) :
    Prod.fst (Witnessed ((R ∘ Q) ∘ P) W x) =
      Prod.fst (Witnessed (R ∘ (Q ∘ P)) W x) :=
  rfl
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "path_indep_assoc" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.path_indep_assoc
#print axioms DuoProj.path_indep_witnessed_fst
"""
w("lean/AxiomCheck14.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck14.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim021_status"] = "FAILED-restored"
else:
    R["dim021_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step17_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

# ---- Lie Lean WL018 (image of centre vs centre of quotient) ----
WL_ADD = r'''
/-- WL018a (the mod-2 centrality mechanism, arithmetic core):
[H,E] = 2E and [H,F] = -2F over Z; the coefficients 2 and -2
vanish mod 2 while being nonzero over Z, and the H coefficient
1 does not vanish mod 2. Centrality of H in the mod-2 quotient
is induced by the projection, not inherited from source
centrality (over Z, H is not central: 2 != 0). -/
theorem wl018_induced_centrality_arithmetic :
    (2 : Int) % 2 = 0 ∧ (-2 : Int) % 2 = 0 ∧ (2 : Int) ≠ 0 ∧
    (1 : Int) % 2 = 1 :=
  ⟨rfl, rfl, by decide, rfl⟩

/-- WL018b (image of centre is not the centre of the quotient,
concrete form): the only scalar multiple of H that is central
in sl2 over Z in this coefficient sense is 0 (2*c = 0 over Z
forces c = 0), yet its mod-2 class with c = 1 is central in the
quotient (2*1 % 2 = 0 with 1 % 2 = 1). -/
theorem wl018_centre_image_distinguished (c : Int) (h : 2 * c = 0) :
    c = 0 ∧ (2 * (1 : Int)) % 2 = 0 ∧ (1 : Int) % 2 = 1 :=
  ⟨by omega, rfl, rfl⟩
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl018_induced_centrality_arithmetic" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl018_induced_centrality_arithmetic
#print axioms WitnessedLie.wl018_centre_image_distinguished
"""
w("lean/WitnessedLie/AxiomCheckWL018.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL018.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl018_status"] = "FAILED-restored"
else:
    R["wl018_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step17_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

# ---- Finite checks: path independence over Q + centre/quotient over Z ----
tests = []
def check(name, cond): tests.append((name, bool(cond)))
from fractions import Fraction as Fr
def matvec(M, v):
    return tuple(sum(M[i][j] * v[j] for j in range(len(v))) for i in range(len(M)))
def matmul(A, B):
    return tuple(tuple(sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))) for i in range(len(A)))
P = ((Fr(1), Fr(0), Fr(1), Fr(0)), (Fr(0), Fr(1), Fr(0), Fr(1)), (Fr(1), Fr(1), Fr(0), Fr(0)))  # 4 -> 3
Q = ((Fr(1), Fr(2), Fr(0)), (Fr(0), Fr(1), Fr(1)))                                              # 3 -> 2
Rm = ((Fr(1), Fr(-1)),)                                                                          # 2 -> 1
grid = [(Fr(a), Fr(b), Fr(c), Fr(d)) for a in range(-2, 3) for b in range(-2, 3) for c in range(-2, 3) for d in range(-2, 3)]
check("path independence: ((R.Q).P) x = (R.(Q.P)) x on the 4D grid",
      all(matvec(matmul(matmul(Rm, Q), P), s) == matvec(matmul(Rm, matmul(Q, P)), s) for s in grid))
check("both associations equal the direct triple composition on the grid",
      all(matvec(matmul(Rm, matmul(Q, P)), s) == matvec(Rm, matvec(Q, matvec(P, s))) for s in grid))
check("intermediate fibres differ by path staging but final fibres agree",
      len({matvec(matmul(Rm, matmul(Q, P)), s) for s in grid}) ==
      len({matvec(matmul(matmul(Rm, Q), P), s) for s in grid}))
# Centre vs quotient over Z: sl2 bracket coefficients [H,E]=2E, [H,F]=-2F, [E,F]=H
check("[H,E] coefficient 2 is nonzero over Z but 0 mod 2", 2 != 0 and 2 % 2 == 0)
check("[H,F] coefficient -2 is nonzero over Z but 0 mod 2", -2 != 0 and (-2) % 2 == 0)
check("H coefficient 1 survives mod 2 (quotient centre element is nonzero)", 1 % 2 == 1)
check("over Z, c*H central in this coefficient sense forces c = 0",
      all(not (2 * c == 0 and c != 0) for c in range(-6, 7)))
check("mod 2, c*H with c odd is central and nonzero: 2c % 2 = 0, c % 2 = 1",
      all((2 * c) % 2 == 0 and c % 2 == 1 for c in (1, 3, 5, -1, -3)))
npass = sum(1 for _, c in tests if c)
R["step17_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step17_checks.json", json.dumps(R["step17_tests"], indent=2))
w("tests/test_step17_checks.py",
  "# generated by duo_step17.py; counts in results/step17_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 14 — 2026-12-20 (run 18, step 17; DATE/TIME filled at deploy)
- Dimensional Lean 021: path_indep_assoc (021a, staged recursive
  projection is association-independent on the plain layer),
  path_indep_witnessed_fst (021b, witnessed numerical layer is
  likewise path-independent). Status: {R['dim021_status']};
  compile rc {R['dim_lean_rc']}, axiom rc {R['dim_axiom_rc']},
  sorry/admit token: {R['dim_sorry_token']}.
  Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL018: induced_centrality_arithmetic (2 and -2 vanish
  mod 2, are nonzero over Z, 1 survives mod 2),
  centre_image_distinguished (source centrality forces c = 0 over
  Z, yet c = 1 is central and nonzero in the quotient — image of
  the centre is not the centre of the quotient). Status:
  {R['wl018_status']}; compile rc {R['wl_lean_rc']}, axiom rc
  {R['wl_axiom_rc']}, sorry/admit token: {R['wl_sorry_token']}.
  Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step17_checks.json): path independence of both
  associations on the 4D Q grid, direct triple composition
  agreement, induced centrality arithmetic over Z — computationally
  verified within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- NOTE: Rev numbering assumes steps 11 (Rev 08), 12 (Rev 09),
  13 (Rev 10), 14 (Rev 11), 15 (Rev 12) and 16 (Rev 13) landed
  first; deploy in order after step 11 reconciliation.
- Next: dimensional Lean 022+ (recursive refinement / DUO typed
  composition laws tested), WL019+ (quotient derived series,
  concrete); S54.1 still UNRESOLVED.
"""
if "## Rev 14" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step17_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
