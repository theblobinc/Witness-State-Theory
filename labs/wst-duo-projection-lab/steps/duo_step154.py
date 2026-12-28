import json, subprocess, sys, hashlib
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"

TV = '''

# --- Time-varying observability + numerical observability (directive B.7) ---
# LTI plateau vs time-varying caveat, PERMANENT REGRESSION PAIR:
# (i) LTI: if the observability row space is A-invariant, rank(O_k)
#     plateaus permanently - no later block adds a pivot.
# (ii) TV: a plateau at stage k can be followed by new information when
#     A_k / P_k vary. Witness: n=2, P=[1 0] constant, A_0=I (stage-1
#     block P A_0 = [1 0], no new pivot), A_1=swap (stage-2 block
#     P A_1 A_0 = [0 1], a new direction): rank profile [1, 1, 2].
# Numerical observability is kept SEPARATE from exact rank: singular
# values are floats at a DECLARED tolerance (charter declared-precision
# rule); effective dimension = # singular values > tol. A matrix can
# have exact rank 2 and effective dimension 1 at tol=1e-2.

def observability_tv(A_list, P_list):
    """Stack [P_0; P_1 A_0; P_2 A_1 A_0; ...] for x_{k+1}=A_k x_k,
    y_k = P_k x_k. len(P_list) stages; A_list needs len(P_list)-1
    entries (extra entries are ignored beyond the last stage)."""
    blocks, cur = [], None
    for k, P in enumerate(P_list):
        if cur is None:
            cur = Mat.eye(P.c)
        blocks.append(P @ cur)
        if k < len(A_list):
            cur = A_list[k] @ cur
    return stack(*blocks) if blocks else Mat.zero(0, P_list[0].c if P_list else 0)

def rank_profile_tv(A_list, P_list):
    """[rank of the TV stack truncated to stages 0..k] for each k."""
    return [observability_tv(A_list, P_list[:k + 1]).rank() for k in range(len(P_list))]

def rank_profile_lti(A, P, kmax):
    return [observability(A, P, k).rank() for k in range(1, kmax + 1)]

def _jacobi_eigenvalues_float(a):
    """Eigenvalues of a small symmetric float matrix (cyclic Jacobi)."""
    import math
    n = len(a); a = [row[:] for row in a]
    for _ in range(100):
        off = max((abs(a[p][q]) for p in range(n) for q in range(p + 1, n)), default=0.0)
        if off < 1e-14:
            break
        for p in range(n):
            for q in range(p + 1, n):
                if abs(a[p][q]) < 1e-15:
                    continue
                theta = 0.5 * math.atan2(2 * a[p][q], a[q][q] - a[p][p]) if a[p][p] != a[q][q] else math.pi / 4
                c, s = math.cos(theta), math.sin(theta)
                for k in range(n):
                    akp, akq = a[k][p], a[k][q]
                    a[k][p] = c * akp - s * akq; a[k][q] = s * akp + c * akq
                for k in range(n):
                    apk, aqk = a[p][k], a[q][k]
                    a[p][k] = c * apk - s * aqk; a[q][k] = s * apk + c * aqk
    return sorted((a[i][i] for i in range(n)), reverse=True)

def singular_values_float(M):
    """Float singular values via eigenvalues of M^T M (declared float path)."""
    import math
    G = M.T() @ M
    eigs = _jacobi_eigenvalues_float([[float(v) for v in row] for row in G.a])
    return [math.sqrt(max(e, 0.0)) for e in eigs]

def effective_dimension_float(M, tol):
    """# singular values strictly greater than the DECLARED tol."""
    return sum(1 for s in singular_values_float(M) if s > tol)

def gramian_condition_float(M):
    """sigma_max / sigma_min as a float; inf when sigma_min == 0."""
    sv = singular_values_float(M)
    if not sv or sv[-1] == 0.0:
        return float("inf")
    return sv[0] / sv[-1]
'''

TEST = '''import sys
sys.path.insert(0, "src")
from exact_matrix import (Mat, observability, observability_tv, rank_profile_tv,
                          rank_profile_lti, singular_values_float,
                          effective_dimension_float, gramian_condition_float)

fails = []
def check(name, cond):
    print(("PASS " if cond else "FAIL ") + name)
    if not cond: fails.append(name)

I2 = Mat.eye(2); swap = Mat([[0, 1], [1, 0]]); P = Mat([[1, 0]])
# (i) LTI plateau: A=I, row space span(e1) is A-invariant -> permanent plateau
check("LTI plateau profile (A=I,P=[1 0],k=1..5) = [1,1,1,1,1]",
      rank_profile_lti(I2, P, 5) == [1, 1, 1, 1, 1])
check("LTI plateau via TV wrapper agrees",
      rank_profile_tv([I2, I2, I2, I2], [P] * 5) == [1, 1, 1, 1, 1])
# (ii) TV caveat: plateau of length 1, then new information
check("TV regression profile [A0=I, A1=swap] = [1,1,2]",
      rank_profile_tv([I2, swap], [P, P, P]) == [1, 1, 2])
check("TV stack at full length has rank 2",
      observability_tv([I2, swap], [P, P, P]).rank() == 2)
check("TV with constant A=swap matches LTI observability ranks",
      rank_profile_tv([swap, swap, swap], [P] * 4) == rank_profile_lti(swap, P, 4))
# Numerical observability, separate from exact rank
M = Mat([[1, 0], [0, 1]])
check("identity singular values ~ [1,1]",
      all(abs(a - b) < 1e-9 for a, b in zip(singular_values_float(M), [1.0, 1.0])))
check("identity effective dimension at tol 1e-2 = 2", effective_dimension_float(M, 0.01) == 2)
check("identity condition ~ 1", abs(gramian_condition_float(M) - 1.0) < 1e-9)
W = Mat([[100, 0], [0, 1]])
check("diag(100,1): exact rank 2 but effective dim at tol 2.0 is 1",
      W.rank() == 2 and effective_dimension_float(W, 2.0) == 1)
check("diag(100,1) condition ~ 100", abs(gramian_condition_float(W) - 100.0) < 1e-6)
Z = Mat([[1, 0], [0, 0]])
check("rank-1: effective dim at tol 1e-2 = 1, condition inf",
      effective_dimension_float(Z, 0.01) == 1 and gramian_condition_float(Z) == float("inf"))
print("FAILURES:", fails)
sys.exit(1 if fails else 0)
'''

LEAN_BLOCK = '''
/-! ## 154: plateau vs time-varying rise, concrete counting core (B.7)
    Self-contained Nat models of the two regression profiles: the LTI
    profile is constant after stage 1; the TV profile plateaus at
    stages 1-2 and rises at stage 3. The engine verifies both profiles
    on explicit matrices; the general A-invariance plateau argument is
    analytically established (row-space invariance), not Lean-formalized
    here - stated plainly. -/
def ltiProfile154 : Nat -> Nat
  | 0 => 0
  | _ + 1 => 1
def tvProfile154 : Nat -> Nat
  | 0 => 0
  | 1 => 1
  | 2 => 1
  | _ + 3 => 2
theorem lti_plateau_154 : ltiProfile154 1 = 1 ∧ ltiProfile154 5 = 1 := by decide
theorem tv_rise_after_plateau_154 :
    tvProfile154 1 = 1 ∧ tvProfile154 2 = 1 ∧ tvProfile154 3 = 2 := by decide
'''

def run_suite(testfile, timeout=1500):
    r = subprocess.run([sys.executable, testfile], cwd=LAB, capture_output=True, text=True, timeout=timeout)
    lines = [l for l in r.stdout.splitlines() if l.startswith(("PASS ", "FAIL "))]
    return {"rc": r.returncode, "pass": sum(1 for l in lines if l.startswith("PASS")),
            "fail": sum(1 for l in lines if l.startswith("FAIL"))}

receipt = {"step": 154, "directive_item": "B.7 time-varying/nonlinear observability plateau regression pair + numerical observability"}
eng_path = LAB + "/src/exact_matrix.py"
eng_before = open(eng_path).read()
receipt["engine_before_sha256"] = hashlib.sha256(eng_before.encode()).hexdigest()
if "observability_tv" not in eng_before:
    open(eng_path, "w").write(eng_before + TV)
receipt["engine_after_sha256"] = hashlib.sha256(open(eng_path, "rb").read()).hexdigest()
open(LAB + "/tests/test_time_varying.py", "w").write(TEST)

lean_rel = "lean/ProjectionFibres.lean"
lean_path = LAB + "/" + lean_rel
lean_before = open(lean_path).read()
lean_status = "not_attempted"
if "tv_rise_after_plateau_154" not in lean_before:
    open(lean_path, "w").write(lean_before + LEAN_BLOCK)
    c = subprocess.run([LEAN, lean_rel], cwd=LAB, capture_output=True, text=True, timeout=1200)
    if c.returncode != 0:
        open(lean_path, "w").write(lean_before)
        lean_status = "failed_restored: " + (c.stderr or c.stdout)[-300:]
    else:
        lean_status = "compiled_rc0"
receipt["lean_status"] = lean_status

ref = run_suite("tests/test_reference.py"); dim = run_suite("tests/test_dimension_repair.py")
card = run_suite("tests/test_cardinality_semantics.py"); bridge = run_suite("tests/test_rref_rank_bridge.py")
supp = run_suite("tests/test_supplementary_construction.py"); task = run_suite("tests/test_task_relative.py")
refi = run_suite("tests/test_refinement.py"); tv = run_suite("tests/test_time_varying.py")
receipt.update({"test_reference": ref, "dimension_repair": dim, "cardinality": card,
                "bridge": bridge, "supplementary": supp, "task_relative": task, "refinement": refi,
                "time_varying": tv})
receipt["tv_ok"] = tv["rc"] == 0 and ref["rc"] == 0
du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
receipt["math_du_mb"] = int(du.stdout.split()[0])
sp = LAB + "/STATE.md"; st = open(sp).read()
entry = ("\n## Rev 151 - step 154: directive B.7 time-varying observability plateau regression pair + numerical observability\n"
 "- Engine (src/exact_matrix.py): observability_tv / rank_profile_tv / rank_profile_lti; singular_values_float / effective_dimension_float / gramian_condition_float (float path only, declared tolerance, kept separate from exact rank).\n"
 "- PERMANENT REGRESSION PAIR: (i) LTI A=I, P=[1 0]: rank profile [1,1,1,1,1] - A-invariant row space, permanent plateau; (ii) TV A_0=I, A_1=swap, P constant: profile [1,1,2] - a plateau followed by new information. Both asserted in tests/test_time_varying.py.\n"
 "- Verification: tests/test_time_varying.py " + str(tv["pass"]) + " PASS / " + str(tv["fail"]) + " FAIL rc " + str(tv["rc"]) + ". Other suites: reference " + str(ref["pass"]) + ", dimension " + str(dim["pass"]) + ", cardinality " + str(card["pass"]) + ", bridge " + str(bridge["pass"]) + ", supplementary " + str(supp["pass"]) + ", task-relative " + str(task["pass"]) + ", refinement " + str(refi["pass"]) + ".\n"
 "- Lean: lti_plateau_154 + tv_rise_after_plateau_154 (concrete counting core, decide); status: " + str(lean_status) + ". The general invariance argument is analytically established, not Lean-formalized - stated plainly.\n"
 "- Verdict: EXTENDING - the plateau pair is a named regression closing the B.7 observability caveat, link to the priority temporal-reconstruction theorem stated, no new discharge. Classification: computationally verified within stated bounds (engine); formally proved only for the Lean items listed. Disk: /datastore2/xavi-wg/math = " + str(receipt["math_du_mb"]) + " MB (cap 50 GB). S54.1 still UNRESOLVED. Next: directive B.8 Lie-track Smith-normal-form exceptional-prime certificates.\n")
if "## Rev 151" not in st: st += entry
open(sp, "w").write(st)
receipt["state_rev151"] = "## Rev 151" in open(sp).read()
json.dump(receipt, open(LAB + "/results/step154_receipt.json", "w"), indent=1)
print(json.dumps({k: receipt[k] for k in ("time_varying", "tv_ok", "lean_status", "state_rev151", "math_du_mb")}))
print("STEP154_DONE")
