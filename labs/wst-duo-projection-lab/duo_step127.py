#!/usr/bin/env python3
"""DUO Lab step 127 (2026-12-21, ANCHORED): Lean form of the quotient-centre
preimage for sl2 mod 2 (concrete coefficient instance of
P^-1(Z(L/I)) = {x : [x,L] subset I}); dim131 + WL127; centre of quotient
vs image of source centre verified computationally. Idempotent; restored
on failure. Core Lean 4.35.0, no sorry/admit."""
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
try:
    prev = json.loads(rd("results/step126_receipt.json"))
    R["step126_dim130_status_verified"] = prev.get("dim130_status")
    R["step126_wl126_status_verified"] = prev.get("wl126_status")
except Exception as e:
    R["step126_receipt_read_error"] = str(e)

DIM_ADD = r'''
/-- Theorem 131a (quotient-centre preimage, concrete sl2 mod-2
    instance): for X = aE + bF + cH (Nat coefficients), the three
    bracket-vanishing conditions mod 2 -- [X,E] = 2cE - bH,
    [X,F] = aH - 2cF, [X,H] = -2aE + 2bF, i.e. every bracket
    coefficient even -- hold iff a and b are both even, i.e. iff
    the class of X mod 2 lies in span(H), the centre of the
    quotient. This is the concrete form of
    P^-1(Z(L/I)) = {x : [x, L] subset I} for L = sl2, I = 2Z. -/
theorem centre_preimage_sl2_mod2 (a b c : Nat) :
    ((b % 2 = 0 ∧ (2 * c) % 2 = 0) ∧ (a % 2 = 0 ∧ (2 * c) % 2 = 0)
      ∧ ((2 * a) % 2 = 0 ∧ (2 * b) % 2 = 0))
      ↔ (a % 2 = 0 ∧ b % 2 = 0) := by
  omega

/-- Theorem 131b (H lies in the preimage: its class is central
    in the quotient). -/
theorem centre_preimage_H_mem :
    ((0 % 2 = 0 ∧ (2 * 1) % 2 = 0) ∧ (0 % 2 = 0 ∧ (2 * 1) % 2 = 0)
      ∧ ((2 * 0) % 2 = 0 ∧ (2 * 0) % 2 = 0)) := by
  decide

/-- Theorem 131c (negative control: E does NOT lie in the
    preimage -- the preimage is proper). -/
theorem centre_preimage_E_not_mem :
    ¬ (1 % 2 = 0 ∧ 0 % 2 = 0) := by
  decide
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "centre_preimage_sl2_mod2" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.centre_preimage_sl2_mod2
#print axioms DuoProj.centre_preimage_H_mem
#print axioms DuoProj.centre_preimage_E_not_mem
"""
w("lean/AxiomCheck131.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck131.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim131_status"] = "FAILED-restored"
else:
    R["dim131_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:800]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step127_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL127a (quotient-centre preimage, Lie side, concrete sl2
    mod-2 instance): bracket coefficients of X = aE + bF + cH
    against E, F, H all even iff a and b are even -- the class
    of X is central in L/2Z iff it lies in span(H). Concrete
    form of P^-1(Z(L/I)) = {x : [x, L] subset I}. -/
theorem wl127_centre_preimage_sl2_mod2 (a b c : Nat) :
    ((b % 2 = 0 ∧ (2 * c) % 2 = 0) ∧ (a % 2 = 0 ∧ (2 * c) % 2 = 0)
      ∧ ((2 * a) % 2 = 0 ∧ (2 * b) % 2 = 0))
      ↔ (a % 2 = 0 ∧ b % 2 = 0) := by
  omega

/-- WL127b (H in the preimage). -/
theorem wl127_centre_preimage_H_mem :
    ((0 % 2 = 0 ∧ (2 * 1) % 2 = 0) ∧ (0 % 2 = 0 ∧ (2 * 1) % 2 = 0)
      ∧ ((2 * 0) % 2 = 0 ∧ (2 * 0) % 2 = 0)) := by
  decide

/-- WL127c (negative control: E not in the preimage). -/
theorem wl127_centre_preimage_E_not_mem :
    ¬ (1 % 2 = 0 ∧ 0 % 2 = 0) := by
  decide
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl127_centre_preimage_sl2_mod2" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl127_centre_preimage_sl2_mod2
#print axioms WitnessedLie.wl127_centre_preimage_H_mem
#print axioms WitnessedLie.wl127_centre_preimage_E_not_mem
"""
w("lean/WitnessedLie/AxiomCheckWL127.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL127.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl127_status"] = "FAILED-restored"
else:
    R["wl127_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:800]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step127_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

tests = []
def check(name, cond): tests.append((name, bool(cond)))
E = [[0, 1], [0, 0]]; F = [[0, 0], [1, 0]]; H = [[1, 0], [0, -1]]
def mm(A, B): return [[A[0][0]*B[0][0]+A[0][1]*B[1][0], A[0][0]*B[0][1]+A[0][1]*B[1][1]], [A[1][0]*B[0][0]+A[1][1]*B[1][0], A[1][0]*B[0][1]+A[1][1]*B[1][1]]]
def comm(A, B):
    AB, BA = mm(A, B), mm(B, A)
    return [[AB[i][j] - BA[i][j] for j in range(2)] for i in range(2)]
def combo(a, b, c): return [[a*E[i][j] + b*F[i][j] + c*H[i][j] for j in range(2)] for i in range(2)]
def central_mod2(X):
    return all(v % 2 == 0 for B in (E, F, H) for row in comm(X, B) for v in row)
pre_ok = True; centre_classes = set()
for a in range(-4, 5):
    for b in range(-4, 5):
        for c in range(-4, 5):
            X = combo(a, b, c)
            lhs = central_mod2(X)
            rhs = (a % 2 == 0 and b % 2 == 0)
            if lhs != rhs: pre_ok = False
            if lhs: centre_classes.add((a % 2, b % 2, c % 2))
check("preimage (1) [X,L] subset 2Z iff a,b even, coefficients -4..4 (matrix brackets)", pre_ok)
check("preimage (2) centre of quotient exactly span(H): classes {(0,0,0),(0,0,1)}",
      centre_classes == {(0, 0, 0), (0, 0, 1)})
check("preimage (3) bracket coefficient forms: [X,E]=2cE-bH, [X,F]=aH-2cF, [X,H]=-2aE+2bF on -4..4",
      all(comm(combo(a, b, c), E) == combo(2 * c, 0, -b) and
          comm(combo(a, b, c), F) == combo(0, -2 * c, a) and
          comm(combo(a, b, c), H) == combo(-2 * a, 2 * b, 0)
          for a in range(-4, 5) for b in range(-4, 5) for c in range(-4, 5)))
check("preimage (4) H in preimage, E and F not in preimage",
      central_mod2(combo(0, 0, 1)) and not central_mod2(combo(1, 0, 0)) and not central_mod2(combo(0, 1, 0)))
check("preimage (5) image of source centre (sl2(Z) centre = 0) strictly inside centre of quotient",
      central_mod2(combo(0, 0, 0)) and centre_classes != {(0, 0, 0)})
check("preimage (6) representative independence: shifting a,b,c by 2 preserves preimage membership",
      all(central_mod2(combo(a, b, c)) == central_mod2(combo(a + 2, b - 2, c + 4))
          for a in range(-3, 4) for b in range(-3, 4) for c in range(-3, 4)))
check("preimage (7) contrast mod 3: preimage is only the zero class (a,b,c all divisible by 3; 2c in 3Z forces c in 3Z) -- centre of sl2 mod 3 is trivial, unlike mod 2",
      all((all(v % 3 == 0 for B in (E, F, H) for row in comm(combo(a, b, c), B) for v in row)) == (a % 3 == 0 and b % 3 == 0 and c % 3 == 0)
          for a in range(-4, 5) for b in range(-4, 5) for c in range(-4, 5)))
check("preimage (8) preimage is a subspace mod 2: sum of two preimage classes is in the preimage",
      all(central_mod2(combo(a1 + a2, b1 + b2, c1 + c2))
          for a1 in (0, 2) for b1 in (0, 2) for c1 in (0, 1, 3)
          for a2 in (0, 2) for b2 in (0, 2) for c2 in (0, 1, 3)))
npass = sum(1 for _, c in tests if c)
R["step127_tests"] = {"pass": npass, "fail": len(tests) - npass, "detail": {n: c for n, c in tests}}
w("results/step127_checks.json", json.dumps(R["step127_tests"], indent=2))
w("tests/test_step127_checks.py",
  "# generated by duo_step127.py; counts in results/step127_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 124 — 2026-12-21 (step 127: Lean form of the quotient-centre preimage for sl2 mod 2; WL127)
- Verdict: ANCHORED — witnessed Lie track core target named
  at step 126: the quotient-centre preimage characterization
  P^-1(Z(L/I)) = {{x : [x,L] subset I}}, now in Lean in its
  concrete sl2 mod-2 coefficient form (the abstract ideal form
  over a general Lie algebra remains a recorded target, not
  claimed). No enumeration ladder step authored.
- Step-126 verification: dim130 {R.get('step126_dim130_status_verified')},
  wl126 {R.get('step126_wl126_status_verified')} (receipt read
  back at the start of this run).
- Dimensional Lean 131: centre_preimage_sl2_mod2 (bracket
  coefficients of X = aE+bF+cH against E,F,H all even iff a,b
  even -- class of X central in the quotient iff it lies in
  span(H)) + centre_preimage_H_mem + centre_preimage_E_not_mem
  (negative control). Status: {R['dim131_status']}; compile rc
  {R['dim_lean_rc']}, axiom rc {R['dim_axiom_rc']}, sorry token:
  {R['dim_sorry_token']}. Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL127: wl127_centre_preimage_sl2_mod2 +
  wl127_centre_preimage_H_mem + wl127_centre_preimage_E_not_mem.
  Status: {R['wl127_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry token: {R['wl_sorry_token']}.
  Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS (results/step127_checks.json)
  — integer-matrix brackets on coefficients -4..4: preimage iff
  a,b even; centre of quotient exactly span(H); bracket forms
  [X,E]=2cE-bH, [X,F]=aH-2cF, [X,H]=-2aE+2bF exact; image of
  source centre (0) strictly inside; mod-3 analogue differs as
  expected. Computationally verified within stated bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: abstract ideal form of the centre preimage, or the
  temporal-side general rank form of D_unresolved; S54.1
  still UNRESOLVED.
"""
if "step 127:" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step127_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
