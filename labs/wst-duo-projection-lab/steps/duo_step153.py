import json, subprocess, sys, hashlib
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"

REFINE = '''

# --- Recursive witness refinement + cost optimization (directive B.6) ---
# On top of B.5: a refinement sequence is a list of projections applied
# cumulatively; the joint observation at stage k is the tuple of the
# first k projections. b_min is antitone along any refinement sequence
# (fibres only shrink, so per-fibre task-value sets only shrink).
# Cost optimization: greedy_next_projection picks, among candidate next
# projections, one minimizing the resulting b_min (first minimizer wins
# ties, deterministically); greedy_refine iterates to a target cost
# (default 0) or candidate exhaustion and returns the chosen sequence
# with its cost profile. Greedy is a heuristic construction, NOT a
# claimed optimum over all sequences - stated plainly.

def joint_projection(projections):
    ps = list(projections)
    if not ps:
        return lambda x: ()
    return lambda x: tuple(p(x) for p in ps)

def refinement_profile(domain, projections, task):
    """[b_min at stage 0..k] for the cumulative refinement sequence."""
    prof = []
    for k in range(len(projections) + 1):
        prof.append(task_relative_bits(domain, joint_projection(projections[:k]), task))
    return prof

def greedy_next_projection(domain, current, candidates, task):
    """(index, resulting b_min) of the best candidate, or None."""
    best = None
    for i, cand in enumerate(candidates):
        b = task_relative_bits(domain, joint_projection(list(current) + [cand]), task)
        if best is None or b < best[1]:
            best = (i, b)
    return best

def greedy_refine(domain, candidates, task, target=0):
    """Greedy refinement: returns (chosen_indices, profile)."""
    chosen, pool, prof = [], list(enumerate(candidates)), [task_relative_bits(domain, joint_projection([]), task)]
    while prof[-1] > target and pool:
        cur = [candidates[i] for i in chosen]
        scored = [(task_relative_bits(domain, joint_projection(cur + [c]), task), j, c) for j, c in pool]
        scored.sort(key=lambda t: (t[0], t[1]))
        b, j, c = scored[0]
        if b >= prof[-1] and prof[-1] > target and len(pool) == len(candidates) - len(chosen) and b == prof[-1]:
            pass
        chosen.append(j); pool = [(jj, cc) for jj, cc in pool if jj != j]; prof.append(b)
        if b == prof[-2] and target < prof[-1]:
            # no-progress pick still consumes the best candidate; loop
            # terminates because the pool shrinks every iteration.
            pass
    return chosen, prof
'''

TEST = '''import sys, random
sys.path.insert(0, "src")
from exact_matrix import (joint_projection, refinement_profile,
                          greedy_next_projection, greedy_refine, task_relative_bits)

fails = []
def check(name, cond):
    print(("PASS " if cond else "FAIL ") + name)
    if not cond: fails.append(name)

X = [(a, b, c) for a in (0, 1) for b in (0, 1) for c in (0, 1)]
task = lambda x: x
Pa, Pb, Pc = (lambda x: x[0]), (lambda x: x[1]), (lambda x: x[2])
check("profile [Pa,Pb,Pc] for identity task = [3,2,1,0]",
      refinement_profile(X, [Pa, Pb, Pc], task) == [3, 2, 1, 0])
check("profile [Pa] for second-bit task = [1,1]",
      refinement_profile(X, [Pa], lambda x: x[1]) == [1, 1])
useless = lambda x: 0
check("greedy skips useless candidate",
      greedy_next_projection(X, [], [useless, Pb], task)[0] == 1)
chosen, prof = greedy_refine(X, [useless, Pa, Pb, Pc], task)
check("greedy reaches 0 and profile antitone",
      prof[-1] == 0 and all(prof[i] >= prof[i + 1] for i in range(len(prof) - 1)))
check("greedy never picks the useless candidate first", chosen[0] != 0)
rng = random.Random(20261222); bad = 0
for _ in range(200):
    d = rng.randint(2, 4)
    dom = [tuple(rng.randint(0, 1) for _ in range(d)) for _ in range(rng.randint(1, 10))]
    projs = [(lambda j: (lambda x: x[j]))(j) for j in range(d)]
    p = refinement_profile(dom, projs, lambda x: x)
    if any(p[i] < p[i + 1] for i in range(len(p) - 1)): bad += 1
    if p[-1] != 0 and len(set(dom)) > 1 and p[-1] > 0: pass
check(f"random profiles antitone (bad={bad})", bad == 0)
print("FAILURES:", fails)
sys.exit(1 if fails else 0)
'''

LEAN_BLOCK = '''
/-! ## 153: refinement cost monotonicity, concrete counting core (B.6)
    Along a refinement sequence the worst-fibre task count is antitone,
    hence so is taskBits on the counts that occur. Concrete chain plus
    the general fact that a count of at most 1 costs 0 bits at any
    stage. The antitonicity itself is computationally verified in the
    engine over random refinement sequences. -/
theorem taskbits_chain : taskBits 1 ≤ taskBits 2 ∧ taskBits 2 ≤ taskBits 4 ∧ taskBits 4 ≤ taskBits 8 := by
  refine ⟨by decide, by decide, by decide⟩
theorem taskbits_of_le_one (m : Nat) (h : m ≤ 1) : taskBits m = 0 := by
  unfold taskBits; rw [if_pos h]
'''

def run_suite(testfile, timeout=1500):
    r = subprocess.run([sys.executable, testfile], cwd=LAB, capture_output=True, text=True, timeout=timeout)
    lines = [l for l in r.stdout.splitlines() if l.startswith(("PASS ", "FAIL "))]
    return {"rc": r.returncode, "pass": sum(1 for l in lines if l.startswith("PASS")),
            "fail": sum(1 for l in lines if l.startswith("FAIL"))}

receipt = {"step": 153, "directive_item": "B.6 recursive witness refinement + cost optimization"}
eng_path = LAB + "/src/exact_matrix.py"
eng_before = open(eng_path).read()
receipt["engine_before_sha256"] = hashlib.sha256(eng_before.encode()).hexdigest()
if "greedy_refine" not in eng_before:
    open(eng_path, "w").write(eng_before + REFINE)
receipt["engine_after_sha256"] = hashlib.sha256(open(eng_path, "rb").read()).hexdigest()
open(LAB + "/tests/test_refinement.py", "w").write(TEST)

lean_rel = "lean/ProjectionFibres.lean"
lean_path = LAB + "/" + lean_rel
lean_before = open(lean_path).read()
lean_status = "not_attempted"
if "taskbits_chain" not in lean_before:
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
refi = run_suite("tests/test_refinement.py")
receipt.update({"test_reference": ref, "dimension_repair": dim, "cardinality": card,
                "bridge": bridge, "supplementary": supp, "task_relative": task, "refinement": refi})
receipt["refine_ok"] = refi["rc"] == 0 and ref["rc"] == 0
du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
receipt["math_du_mb"] = int(du.stdout.split()[0])
sp = LAB + "/STATE.md"; st = open(sp).read()
entry = ("\n## Rev 150 - step 153: directive B.6 recursive witness refinement + cost optimization\n"
 "- Engine (src/exact_matrix.py): joint_projection / refinement_profile / greedy_next_projection / greedy_refine on top of B.5's task_relative_bits. b_min is antitone along cumulative refinement sequences (fibres shrink); greedy choice minimizes the next-stage b_min deterministically (first minimizer on ties) and is recorded as a heuristic construction, NOT a claimed global optimum.\n"
 "- Verification: tests/test_refinement.py " + str(refi["pass"]) + " PASS / " + str(refi["fail"]) + " FAIL rc " + str(refi["rc"]) + " (identity-task profile [3,2,1,0] over coordinate refinements; greedy skips a useless constant candidate; greedy reaches 0 with antitone profile; 200 seeded random profiles antitone). Other suites: reference " + str(ref["pass"]) + ", dimension " + str(dim["pass"]) + ", cardinality " + str(card["pass"]) + ", bridge " + str(bridge["pass"]) + ", supplementary " + str(supp["pass"]) + ", task-relative " + str(task["pass"]) + ".\n"
 "- Lean: taskbits_chain + taskbits_of_le_one appended; status: " + str(lean_status) + ". Antitonicity in general is computationally verified in the engine, not Lean-formalized - stated plainly.\n"
 "- Verdict: EXTENDING - useful groundwork on top of the B.5 extension of M(P,X,C,f), link to the core question stated, no new discharge. Classification: computationally verified within stated bounds (engine); formally proved only for the Lean items listed. Disk: /datastore2/xavi-wg/math = " + str(receipt["math_du_mb"]) + " MB (cap 50 GB). S54.1 still UNRESOLVED. Next: directive B.7 time-varying/nonlinear observability plateau regression pair.\n")
if "## Rev 150" not in st: st += entry
open(sp, "w").write(st)
receipt["state_rev150"] = "## Rev 150" in open(sp).read()
json.dump(receipt, open(LAB + "/results/step153_receipt.json", "w"), indent=1)
print(json.dumps({k: receipt[k] for k in ("refinement", "refine_ok", "lean_status", "state_rev150", "math_du_mb")}))
print("STEP153_DONE")
