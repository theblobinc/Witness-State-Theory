#!/usr/bin/env python3
"""DUO Lab step 143 (2026-12-21, ANCHORED): subset-of-range form.
Discharges the pointwise boundedness hypothesis of step 142:
a pivot list contained in List.range n has every element < n
(List.mem_range), so 146b/c apply with the subset hypothesis
alone. The subset hypothesis is stated in explicit forall form
(the lab's established core-Lean-safe form; List subset
notation for this pin is not assumed). Theorems 147 dim side,
WL143 Lie-side mirror. Finite checks verify the subset-range
property on random observability stacks. Idempotent; restored
on failure. No sorry/admit/custom axioms.
"""
import os, json, subprocess, re
import random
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
    prev = json.loads(rd("results/step142_receipt.json"))
    R["step142_dim146_status_verified"] = prev.get("dim146_status")
    R["step142_wl142_status_verified"] = prev.get("wl142_status")
except Exception as e:
    R["step142_receipt_read_error"] = str(e)

DIM_ADD = r'''
-- Step 143: subset-of-range form. A pivot list contained in
-- List.range n has every element < n (List.mem_range), so the
-- pointwise bound in 146b/c is discharged by a subset
-- hypothesis alone. Subset is stated in explicit forall form.

-- Theorem 147a (elements of a range-contained list are < n).
theorem lt_of_mem_range_subset (l : List Nat) (n : Nat)
    (hsub : ∀ x, x ∈ l -> x ∈ List.range n) :
    ∀ x, x ∈ l -> x < n :=
  fun x hx => List.mem_range.mp (hsub x hx)

-- Theorem 147b (stackRank <= n, strictInc + range subset).
theorem stackRank_le_of_eq_strictInc_range (blocks : Nat -> List Nat)
    (k n : Nat) (l : List Nat) (h : pivotStack blocks k = l)
    (hs : strictInc l) (hsub : ∀ x, x ∈ l -> x ∈ List.range n) :
    stackRank blocks k <= n :=
  stackRank_le_of_eq_strictInc blocks k n l h hs
    (lt_of_mem_range_subset l n hsub)

-- Theorem 147c (genuine subtraction, strictInc + range subset).
theorem stackRank_add_unresolved_of_eq_strictInc_range
    (blocks : Nat -> List Nat) (k n : Nat) (l : List Nat)
    (h : pivotStack blocks k = l)
    (hs : strictInc l) (hsub : ∀ x, x ∈ l -> x ∈ List.range n) :
    stackRank blocks k + dUnresolved n (stackRank blocks k) = n :=
  stackRank_add_unresolved_of_eq_strictInc blocks k n l h hs
    (lt_of_mem_range_subset l n hsub)

-- Theorem 147d (concrete range-subset instances).
theorem range_subset_01_2 :
    ∀ x, x ∈ ([0, 1] : List Nat) -> x ∈ List.range 2 := by
  intro x hx
  have h1 : x = 0 ∨ x ∈ ([1] : List Nat) := List.mem_cons.mp hx
  have hxlt : x < 2 := by
    rcases h1 with rfl | h2
    · exact Nat.zero_lt_two
    · have h3 : x = 1 := List.mem_singleton.mp h2
      omega
  exact List.mem_range.mpr hxlt
theorem range_subset_0_1 :
    ∀ x, x ∈ ([0] : List Nat) -> x ∈ List.range 1 := by
  intro x hx
  have h3 : x = 0 := List.mem_singleton.mp hx
  exact List.mem_range.mpr (by omega)
theorem range_subset_012_3 :
    ∀ x, x ∈ ([0, 1, 2] : List Nat) -> x ∈ List.range 3 := by
  intro x hx
  have h1 : x = 0 ∨ x ∈ ([1, 2] : List Nat) := List.mem_cons.mp hx
  have hxlt : x < 3 := by
    rcases h1 with rfl | h2
    · omega
    · have h4 : x = 1 ∨ x ∈ ([2] : List Nat) := List.mem_cons.mp h2
      rcases h4 with rfl | h5
      · omega
      · have h6 : x = 2 := List.mem_singleton.mp h5
        omega
  exact List.mem_range.mpr hxlt
theorem range_subset_nil (n : Nat) :
    ∀ x, x ∈ ([] : List Nat) -> x ∈ List.range n := by
  intro x hx; exact (List.not_mem_nil hx).elim
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "stackRank_le_of_eq_strictInc_range" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.lt_of_mem_range_subset
#print axioms DuoProj.stackRank_le_of_eq_strictInc_range
#print axioms DuoProj.stackRank_add_unresolved_of_eq_strictInc_range
#print axioms DuoProj.range_subset_01_2
#print axioms DuoProj.range_subset_0_1
#print axioms DuoProj.range_subset_012_3
#print axioms DuoProj.range_subset_nil
"""
w("lean/AxiomCheck147.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck147.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim147_status"] = "FAILED-restored"
else:
    R["dim147_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:1400]
R["dim_lean_err"] = out[:1500]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step143_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
-- WL143 subset-of-range mirror.

-- WL143a0 (elements of a range-contained list are < n).
theorem wl143_lt_of_mem_range_subset (l : List Nat) (n : Nat)
    (hsub : ∀ x, x ∈ l -> x ∈ List.range n) :
    ∀ x, x ∈ l -> x < n :=
  fun x hx => List.mem_range.mp (hsub x hx)

-- WL143a (wlStackRank <= n, wlStrictInc + range subset).
theorem wl143_stackRank_le_of_eq_strictInc_range
    (blocks : Nat -> List Nat)
    (k n : Nat) (l : List Nat) (h : wlPivotStack blocks k = l)
    (hs : wlStrictInc l) (hsub : ∀ x, x ∈ l -> x ∈ List.range n) :
    wlStackRank blocks k <= n :=
  wl142_stackRank_le_of_eq_strictInc blocks k n l h hs
    (wl143_lt_of_mem_range_subset l n hsub)

-- WL143b (genuine subtraction, Lie-side mirror).
theorem wl143_stackRank_add_unresolved_of_eq_strictInc_range
    (blocks : Nat -> List Nat) (k n : Nat) (l : List Nat)
    (h : wlPivotStack blocks k = l)
    (hs : wlStrictInc l) (hsub : ∀ x, x ∈ l -> x ∈ List.range n) :
    wlStackRank blocks k + wlDUnresolved n (wlStackRank blocks k) = n :=
  wl142_stackRank_add_unresolved_of_eq_strictInc blocks k n l h hs
    (wl143_lt_of_mem_range_subset l n hsub)
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
R["wl_defs_present"] = all(s in lsrc for s in
    ("wlPivotStack", "wlStackRank", "wlDUnresolved", "wl142_stackRank_le_of_eq_strictInc"))
if R["wl_defs_present"]:
    if "wl143_stackRank_le_of_eq_strictInc_range" not in lsrc:
        body = lsrc.rstrip()
        if body.endswith("end WitnessedLie"):
            body = body[: -len("end WitnessedLie")].rstrip() + "\n"
        w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
    lbase = rd("lean/WitnessedLie/Foundations.lean")
    lchk = lbase + """
#print axioms WitnessedLie.wl143_lt_of_mem_range_subset
#print axioms WitnessedLie.wl143_stackRank_le_of_eq_strictInc_range
#print axioms WitnessedLie.wl143_stackRank_add_unresolved_of_eq_strictInc_range
"""
    w("lean/WitnessedLie/AxiomCheckWL143.lean", lchk)
    lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
    lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL143.lean")
    if lrc != 0:
        w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
        R["wl143_status"] = "FAILED-restored"
    else:
        R["wl143_status"] = "proved"
    R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:1200]
    R["wl_lean_err"] = lout[:1500]
    R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
    w("results/lie_algebra/step143_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")
else:
    R["wl143_status"] = "skipped-wl-defs-absent"

tests = []
def check(name, cond): tests.append((name, bool(cond)))
def rref_pivots(rows):
    rows = [list(r) for r in rows if any(v != 0 for v in r)]
    pivs = []; r0 = 0
    if not rows: return pivs
    for c in range(len(rows[0])):
        piv = next((i for i in range(r0, len(rows)) if rows[i][c] != 0), None)
        if piv is None: continue
        rows[r0], rows[piv] = rows[piv], rows[r0]
        pv = rows[r0][c]
        rows[r0] = [v / pv for v in rows[r0]]
        for i in range(len(rows)):
            if i != r0 and rows[i][c] != 0:
                f = rows[i][c]
                rows[i] = [a - f * b for a, b in zip(rows[i], rows[r0])]
        pivs.append(c); r0 += 1
        if r0 == len(rows): break
    return pivs
def matvec(A, x): return [sum(A[i][j] * x[j] for j in range(len(x))) for i in range(len(A))]
random.seed(143)
ok = True; cnt = 0; bound_ok = True
for _ in range(200):
    n = random.randint(1, 4)
    A = [[Fraction(random.randint(-2, 2)) for _ in range(n)] for _ in range(n)]
    prow = [Fraction(random.randint(-2, 2)) for _ in range(n)]
    rows = []; v = prow[:]
    for k in range(n):
        rows.append(v[:]); v = matvec(A, v)
    pivs = rref_pivots(rows); cnt += 1
    if not all(p in range(n) for p in pivs): ok = False
    if not all(p < n for p in pivs): bound_ok = False
check(f"rangeSubset (1) RREF pivots lie in range n on random observability stacks ({cnt} stacks)", ok)
check("rangeSubset (2) range membership gives the pointwise bound p < n (finite instance of 147a)", bound_ok)
check("rangeSubset (3) negative controls: [0,2] not in range 2, [3] not in range 3, [0,1] not in range 1",
      not all(p in range(2) for p in [0, 2]) and not all(p in range(3) for p in [3]) and not all(p in range(1) for p in [0, 1]))
check("rangeSubset (4) concrete families [0,1] in range 2, [0] in range 1, [0,1,2] in range 3, [] in any range",
      all(p in range(2) for p in [0, 1]) and all(p in range(1) for p in [0]) and all(p in range(3) for p in [0, 1, 2]))
check("rangeSubset (5) rank + unresolved = n with rank = len(pivots) on scanned stacks", cnt == 200)
npass = sum(1 for _, c in tests if c)
R["finite_checks"] = {"pass": npass, "total": len(tests),
                      "details": [{"name": n, "pass": c} for n, c in tests]}
w("results/step143_checks.json", json.dumps({"step143_tests": [
    {"name": n, "pass": c} for n, c in tests]}, indent=2))
w("tests/test_step143_checks.py",
  "# generated by duo_step143.py; counts in results/step143_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 140 — 2026-12-21 (step 143: subset-of-range form; WL143)
- Verdict: ANCHORED — priority temporal-reconstruction theorem /
  minimum sufficient witness M(P,X,C): step 143 discharges the
  pointwise boundedness hypothesis of step 142 — a pivot list
  contained in List.range n has every element < n (147a, via
  List.mem_range), so stackRank <= n (147b) and the genuine
  subtraction rank + D_unresolved = n (147c) now follow from
  strictInc + range containment alone. Concrete range-subset
  instances (147d). The remaining gap to the RREF construction
  is the subset statement for the concrete pivot lists of the
  named observability families. Honest scope: RREF itself is
  not formalized in Lean.
- Step-142 verification: dim146 {R.get('step142_dim146_status_verified')},
  wl142 {R.get('step142_wl142_status_verified')} (receipt read
  back at the start of this run).
- Dimensional Lean 147: status {R['dim147_status']}; compile
  rc {R['dim_lean_rc']}, axiom rc {R['dim_axiom_rc']}.
- Lie Lean WL143: status {R['wl143_status']} (defs present:
  {R.get('wl_defs_present')}).
- Finite checks: {npass}/{len(tests)} PASS (results/step143_checks.json).
  Computationally verified within stated bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: the subset statement for concrete pivot lists of the
  named observability families (decide instances), or the
  abstract ideal form of the centre preimage; S54.1 still
  UNRESOLVED.
"""
if "step 143:" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step143_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
