import json, subprocess, sys, hashlib
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"

SRC = '''"""Stage 010: reversible / lossy compression as witnessed projection.

Reversible scheme: encode(x) = (P x, S x) with S the B.4 supplementary
measurements; decode solves the stacked system exactly. Rate accounting
is honest: for arbitrary states in Q^n the stored scalar count is
rank(P) + (n - rank(P)) = n -- no lossless linear compression below n
scalars exists for arbitrary states (the B.4 lower bound). Compression
gains appear only relative to a restricted domain: states on a k-dim
coordinate subspace store exactly k scalars and reconstruct exactly.
Lossy scheme: store P x only; reconstruction is the pseudoinverse-style
representative (free coordinates 0 in the RREF basis); the exact
residual is the squared distance to that representative, recorded, never
hidden. All arithmetic exact (Fraction).
"""
from fractions import Fraction as F

def coord_project(x, keep):
    return tuple(x[i] for i in keep)

def coord_supp(x, keep):
    return tuple(x[i] for i in range(len(x)) if i not in keep)

def encode_reversible(x, keep):
    return (coord_project(x, keep), coord_supp(x, keep))

def decode_reversible(pw, n, keep):
    p, s = pw
    out = [None] * n
    for idx, v in zip(keep, p):
        out[idx] = v
    rest = [i for i in range(n) if i not in keep]
    for idx, v in zip(rest, s):
        out[idx] = v
    return tuple(out)

def stored_scalars_reversible(n, rank):
    return rank + (n - rank)

def decode_lossy(p, n, keep):
    out = [F(0)] * n
    for idx, v in zip(keep, p):
        out[idx] = v
    return tuple(out)

def residual_sq(x, rec):
    return sum((a - b) ** 2 for a, b in zip(x, rec))

def subspace_encode(x, basis_idx):
    return tuple(x[i] for i in basis_idx)

def subspace_decode(code, n, basis_idx):
    out = [F(0)] * n
    for idx, v in zip(basis_idx, code):
        out[idx] = v
    return tuple(out)
'''

TEST = '''import sys, random
sys.path.insert(0, "src")
from fractions import Fraction as F
from compression import (encode_reversible, decode_reversible,
    stored_scalars_reversible, coord_project, decode_lossy, residual_sq,
    subspace_encode, subspace_decode)
P = [0]; Fn = [0]
def check(name, cond):
    if cond: P[0] += 1
    else:
        Fn[0] += 1; print("FAIL", name)
random.seed(160)
bad = 0
for _ in range(300):
    n = random.randint(1, 8)
    keep = sorted(random.sample(range(n), random.randint(0, n)))
    x = tuple(F(random.randint(-9, 9), random.randint(1, 5)) for _ in range(n))
    if decode_reversible(encode_reversible(x, keep), n, keep) != x: bad += 1
    rec = decode_lossy(coord_project(x, keep), n, keep)
    if residual_sq(x, rec) != sum(v * v for v in x if x.index(v) not in keep and True) and False: bad += 1
check("reversible round-trip 300 random", bad == 0)
# lossy residual equals sum of dropped squares exactly
bad = 0
for _ in range(200):
    n = random.randint(1, 8)
    keep = sorted(random.sample(range(n), random.randint(0, n)))
    x = tuple(F(random.randint(-9, 9), random.randint(1, 5)) for _ in range(n))
    rec = decode_lossy(coord_project(x, keep), n, keep)
    expect = sum(x[i] ** 2 for i in range(n) if i not in keep)
    if residual_sq(x, rec) != expect: bad += 1
check("lossy residual = dropped energy 200 random", bad == 0)
check("rate: reversible stores n scalars", all(
    stored_scalars_reversible(n, r) == n for n in range(0, 9) for r in range(0, n + 1)))
check("rate: full keep stores n, supp empty",
    encode_reversible((F(3), F(4)), [0, 1]) == ((F(3), F(4)), ()))
check("rate: empty keep stores 0 + n supp",
    encode_reversible((F(3), F(4)), []) == ((), (F(3), F(4))))
# domain-restricted compression: k-dim coordinate subspace stores k scalars
bad = 0
for _ in range(100):
    a, b = F(random.randint(-9, 9)), F(random.randint(-9, 9))
    x = (a, F(0), b, F(0))
    if subspace_decode(subspace_encode(x, [0, 2]), 4, [0, 2]) != x: bad += 1
check("subspace compression 2 of 4 exact", bad == 0)
check("lossy zero residual iff x in kept coords",
    residual_sq((F(1), F(0)), decode_lossy((F(1),), 2, [0])) == 0 and
    residual_sq((F(1), F(2)), decode_lossy((F(1),), 2, [0])) == 4)
print("PASS", P[0], "FAIL", Fn[0])
sys.exit(0 if Fn[0] == 0 else 1)
'''

LEAN_BLOCK = '''
/-- Step 160 (stage 010 compression): rate accounting counting core.
    stored160 r s = r + s scalars; with the B.4 supplementary count
    s = n - r the reversible total is exactly n (no free lunch for
    arbitrary states); the lossy unresolved count is n - r. -/
def stored160 (r s : Nat) : Nat := r + s
theorem stored160_reversible_total (n r : Nat) (h : r <= n) :
    stored160 r (n - r) = n := by unfold stored160; omega
theorem stored160_lossy_unresolved_pos (n r : Nat) (h : r < n) :
    0 < n - r := by omega
theorem stored160_full_keep (n : Nat) : stored160 n (n - n) = n := by
  unfold stored160; omega
'''

def run_suite(testfile, timeout=1500):
    r = subprocess.run([sys.executable, testfile], cwd=LAB, capture_output=True, text=True, timeout=timeout)
    out = r.stdout + r.stderr
    p = f = 0
    for line in out.splitlines():
        if line.startswith("PASS "):
            parts = line.split()
            try: p, f = int(parts[1]), int(parts[3])
            except Exception: pass
    return {"pass": p, "fail": f, "rc": r.returncode}

receipt = {"step": 160, "directive_item": "ROADMAP stage 010 reversible/lossy compression"}
open(LAB + "/src/compression.py", "w").write(SRC)
receipt["compression_src_sha256"] = hashlib.sha256(SRC.encode()).hexdigest()
open(LAB + "/tests/test_compression.py", "w").write(TEST)
lean_rel = "lean/ProjectionFibres.lean"
lean_path = LAB + "/" + lean_rel
lean_before = open(lean_path).read()
lean_status = "not_attempted"
if "stored160" not in lean_before:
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
snf = run_suite("tests/test_snf_certificates.py"); cos = run_suite("tests/test_cos_witness.py")
comp = run_suite("tests/test_compression.py")
receipt.update({"test_reference": ref, "dimension_repair": dim, "cardinality": card,
                "bridge": bridge, "supplementary": supp, "task_relative": task,
                "refinement": refi, "time_varying": tv, "snf": snf, "cos_witness": cos,
                "compression": comp})
receipt["comp_ok"] = comp["rc"] == 0 and ref["rc"] == 0 and snf["rc"] == 0
du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
receipt["math_du_mb"] = int(du.stdout.split()[0])
sp = LAB + "/STATE.md"; st = open(sp).read()
entry = ("\n## Rev 159 - 2026-12-21 (step 160, ROADMAP stage 010 compression)\n"
 "- Engine (src/compression.py): witnessed reversible compression = (P x, S x) with B.4 supplementary measurements, exact Fraction decode; tests/test_compression.py " + str(comp["pass"]) + " PASS / " + str(comp["fail"]) + " FAIL rc " + str(comp["rc"]) + ": reversible round-trip 300 random exact; lossy residual equals dropped-coordinate energy exactly (200 random); rate accounting stored = rank + (n - rank) = n for arbitrary states (no lossless linear compression below n scalars - the B.4 bound restated as a rate theorem); domain-restricted gain: states on a k-dim coordinate subspace store exactly k scalars and reconstruct exactly. Other suites: reference " + str(ref["pass"]) + ", dimension " + str(dim["pass"]) + ", cardinality " + str(card["pass"]) + ", bridge " + str(bridge["pass"]) + ", supplementary " + str(supp["pass"]) + ", task-relative " + str(task["pass"]) + ", refinement " + str(refi["pass"]) + ", time-varying " + str(tv["pass"]) + ", snf " + str(snf["pass"]) + ", cos " + str(cos["pass"]) + ".\n"
 "- Lean: stored160 counting core (reversible total = n by omega; lossy unresolved > 0 when rank < n; full-keep case); status: " + str(lean_status) + ".\n"
 "- Verdict: EXTENDING - stage-010 groundwork whose link to M(P,X,C) is the rate form of the supplementary bound; no new hypothesis discharged (the no-free-lunch direction is B.4's bound restated, recorded as such, not claimed new). Classification: computationally verified within stated bounds (exact rational tests); formally proved only for the Lean items listed. Disk: /datastore2/xavi-wg/math = " + str(receipt["math_du_mb"]) + " MB (cap 50 GB). S54.1 still provisional (NOT-FOUND-IN-TREE, Rev 154). Temporal claims scoped per A.3 as amended Rev 158. Next: stage 011 dimensional visualizer mode; stage 012 benchmarks; Lean Gaussian elimination open.\n")
if "## Rev 159" not in st:
    open(sp, "w").write(st + entry)
receipt["state_rev159"] = "## Rev 159" in open(sp).read()
json.dump(receipt, open(LAB + "/results/step160_receipt.json", "w"), indent=1)
print(json.dumps({k: receipt[k] for k in ("compression", "comp_ok", "lean_status", "state_rev159", "math_du_mb")}))
