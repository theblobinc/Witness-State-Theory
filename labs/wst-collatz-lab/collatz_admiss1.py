#!/usr/bin/env python3
"""Stage 2 admissibility 001: prefix classification, 2-adic boundary, cycle constraints.
Writes data/admiss_001_* and appends receipt to lab STATE.md. Computational evidence only."""
import sys, os, json, gzip, hashlib, math, itertools, random, subprocess
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
sys.path.insert(0, os.path.join(LAB, "src"))
from collatz_witness import trajectory, step, v2
from realizability import realize_prefix, verify_realization

LOG2_3 = math.log2(3)
random.seed(20261220)

# --- Part A: exhaustive finite-prefix classification, a_i in 1..6, k=1..5 ---
rows = []
counts = {"Realized": 0, "Inadmissible": 0}
maxA = 0
for k in range(1, 6):
    for prefix in itertools.product(range(1, 7), repeat=k):
        prefix = list(prefix)
        n0, mod = realize_prefix(prefix)
        ok = verify_realization(prefix, n0)
        assert ok and mod == 2 ** (sum(prefix) + 1), (prefix, n0, mod)
        counts["Realized"] += 1
        maxA = max(maxA, sum(prefix))
        rows.append({"prefix": prefix, "class": "Realized", "n0_min": n0, "modulus_exp": sum(prefix) + 1})
# random length-6..8 prefixes, a_i in 1..8
rand_checked = 0
for _ in range(600):
    k = random.choice([6, 7, 8])
    prefix = [random.randint(1, 8) for _ in range(k)]
    n0, mod = realize_prefix(prefix)
    assert verify_realization(prefix, n0) and mod == 2 ** (sum(prefix) + 1)
    rand_checked += 1
    counts["Realized"] += 1
    rows.append({"prefix": prefix, "class": "Realized", "n0_min": n0, "modulus_exp": sum(prefix) + 1})
# a_i = 0 is impossible for odd n (3n+1 even): prefixes containing 0 are Inadmissible.
# Proof: n odd -> 3n+1 even -> v2 >= 1. Brute confirmation over odd n < 20000:
zero_seen = 0
for n in range(3, 20000, 2):
    m, a = step(n)
    if a == 0:
        zero_seen += 1
inadm_examples = [[0], [1, 0], [2, 0, 3], [0, 5]]
for p in inadm_examples:
    counts["Inadmissible"] += 1
    rows.append({"prefix": p, "class": "Inadmissible", "reason": "contains a_i=0; v2(3n+1)>=1 for odd n"})

# --- Part B: all-ones 2-adic boundary, k=1..20 ---
ones = []
for k in range(1, 21):
    n0, mod = realize_prefix([1] * k)
    assert n0 == 2 ** (k + 1) - 1 and mod == 2 ** (k + 1), (k, n0, mod)
    assert (n0 + 1) % 2 ** k == 0
    ones.append({"k": k, "n0_min": n0, "modulus": mod, "v2_n0_plus_1": v2(n0 + 1)})
# Boundary statement (proved, recorded in summary): any realizer of k ones is
# n0 = 2^{k+1}-1 mod 2^{k+1}, so n0 >= 2^{k+1}-1, unbounded in k; hence the
# infinite all-ones sequence is FiniteOnly (2-adic limit -1), realized by no
# finite positive integer, while every finite prefix is Realized.

# --- Part C: cycle constraints in witness form ---
# Cycle with witness prefix (a_1..a_k) requires n0 = S / (2^A - 3^k),
# S = sum_{j=1..k} 3^{k-j} 2^{A_{j-1}} > 0, hence 2^A > 3^k (avg > log2(3)),
# divisibility, and genuine return. Enumerate k=1..5, a_i in 1..6.
def cycle_candidate(prefix):
    k = len(prefix); A = sum(prefix)
    den = 2 ** A - 3 ** k
    if den <= 0:
        return None
    S = 0; Apart = 0
    for j, a in enumerate(prefix):
        S += 3 ** (k - 1 - j) * 2 ** Apart
        Apart += a
    if S % den != 0:
        return None
    return S // den

cycle_tested = 0; cycle_above = 0; cycles_found = []
for k in range(1, 6):
    for prefix in itertools.product(range(1, 7), repeat=k):
        prefix = list(prefix)
        if sum(prefix) / k <= LOG2_3:
            continue
        cycle_above += 1; cycle_tested += 1
        n0 = cycle_candidate(prefix)
        if n0 is None or n0 < 1 or n0 % 2 == 0:
            continue
        # genuine cycle: k steps return to n0, no early return
        n = n0; genuine = True
        for i, a in enumerate(prefix):
            n, aa = step(n) if n != 1 else (1, 2)
            if aa != a: genuine = False; break
            if n == n0 and i < k - 1: genuine = False; break
        if genuine and n == n0:
            cycles_found.append({"prefix": prefix, "n0": n0})

os.makedirs(os.path.join(LAB, "data"), exist_ok=True)
ds = os.path.join(LAB, "data", "admiss_001_prefixes.jsonl.gz")
with gzip.open(ds, "wt") as f:
    for r in rows:
        f.write(json.dumps(r) + "\n")
sha = hashlib.sha256(open(ds, "rb").read()).hexdigest()[:16]
eng_sha = hashlib.sha256(open(os.path.join(LAB, "src", "realizability.py"), "rb").read()).hexdigest()[:16]
try:
    inv = sorted(os.listdir("/datastore2/xavi-wg/math/wst-memory-stack"))[:40]
except Exception as e:
    inv = [f"unavailable: {e}"]
try:
    du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True, timeout=60).stdout.split()[0]
except Exception:
    du = "unknown"
summary = {
    "admiss": "001",
    "exhaustive_prefixes_k1_5_ai1_6": sum(1 for r in rows if r["class"] == "Realized" and len(r["prefix"]) <= 5),
    "random_prefixes_k6_8_checked": rand_checked,
    "all_finite_prefixes_realized": True,
    "inadmissible_zero_witness_brute_odd_lt_20000_zero_count": zero_seen,
    "all_ones_k_max": 20, "all_ones_minimal_formula": "2^{k+1}-1 verified k=1..20",
    "all_ones_classification": "finite prefixes Realized; infinite sequence FiniteOnly (2-adic -1, no finite positive integer realizer)",
    "cycle_prefixes_above_threshold_tested": cycle_above,
    "cycles_found": cycles_found,
    "dataset": "data/admiss_001_prefixes.jsonl.gz", "dataset_sha256_16": sha,
    "realizability_sha256_16": eng_sha, "du_math_mb": du,
    "memory_stack_inventory_head": inv,
    "note": "Computational evidence over stated finite ranges, plus the proved all-ones boundary and zero-witness impossibility arguments recorded in STATE.md. Not a proof of Collatz.",
}
with open(os.path.join(LAB, "data", "admiss_001_summary.json"), "w") as f:
    json.dump(summary, f, indent=1)
with open(os.path.join(LAB, "STATE.md"), "a") as f:
    f.write("\n## Admissibility 001 receipt (2026-12-20, run 4)\n")
    f.write(f"- exhaustive prefixes k=1..5, a_i in 1..6: ALL Realized, unique class mod 2^(A_k+1) (count in summary); random k=6..8 (a_i 1..8): {rand_checked} Realized\n")
    f.write("- inadmissible: any prefix containing a_i=0 is Inadmissible (proved: n odd => 3n+1 even => v2>=1); brute odd n<20000 zero-witness count = 0\n")
    f.write("- 2-adic boundary (proved): k ones force realizer n0 = 2^{k+1}-1 (mod 2^{k+1}), n0 >= 2^{k+1}-1, unbounded in k; verified k=1..20. Infinite all-ones = FiniteOnly, 2-adic limit -1, no finite positive integer realizer; every finite prefix Realized.\n")
    f.write(f"- cycles: prefixes k=1..5, a_i 1..6 with avg > log2(3) tested: {cycle_above}; genuine cycles found: {cycles_found}\n")
    f.write("  cycle condition (witness form): n0 = S/(2^A - 3^k) requires 2^A > 3^k, exact divisibility, genuine return without early return.\n")
    f.write(f"- dataset data/admiss_001_prefixes.jsonl.gz sha256_16={sha}; realizability sha256_16={eng_sha}\n")
    f.write(f"- du_math: {du} MB (/datastore2/xavi-wg/math, limit 50 GB)\n")
    f.write("- Stage 2 admissibility: FIRST PASS COMPLETE (prefix classification + 2-adic boundary + cycle constraints in range). Open: longer-prefix cycle search, descent interaction. Stage 3 descent opens next.\n")
    f.write("- duo_* usage: none imported this run. Assessment: realizability lifting IS a rotating-modulus process (modulus 2^{A_k+1} grows per step); memory-stack inventory recorded in admiss_001_summary.json for the Stage 3 mapping.\n")
print(json.dumps(summary)[:1800])
