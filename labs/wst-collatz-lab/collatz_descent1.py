#!/usr/bin/env python3
"""Stage 3 descent 001: descent threshold in witness form.
Lemmas (proved, exact-integer verified):
 L1: if 2^A <= 3^k for a prefix, every realizer has n_k > n0 (no descent at k).
 L2: if 2^A > 3^k, descent at k iff n0 > S/(2^A-3^k), S = sum_j 3^(k-j) 2^(A_{j-1}).
 Hence a non-descending realizer of a fixed above-threshold prefix is bounded
 (n0 <= floor(S/(2^A-3^k))) inside one residue class mod 2^(A+1): finitely many.
Writes data/descent_001_* and appends receipt to lab STATE.md. Computational
evidence over stated ranges plus the two lemmas; NOT a proof of Collatz."""
import sys, os, json, gzip, hashlib, math, itertools, subprocess
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
sys.path.insert(0, os.path.join(LAB, "src"))
from collatz_witness import trajectory, step
from realizability import realize_prefix, verify_realization
LOG2_3 = math.log2(3)

def S_of(prefix):
    S = 0; Ap = 0
    k = len(prefix)
    for j, a in enumerate(prefix):
        S += 3 ** (k - 1 - j) * 2 ** Ap
        Ap += a
    return S

def nk_of(prefix, n0):
    k = len(prefix); A = sum(prefix)
    num = 3 ** k * n0 + S_of(prefix)
    den = 2 ** A
    assert num % den == 0
    return num // den

# --- Part A: exhaustive prefix threshold equivalence, k=1..6, a_i in 1..6 ---
checked = 0; l1_checked = 0; finite_counts = []
for k in range(1, 7):
    for prefix in itertools.product(range(1, 7), repeat=k):
        prefix = list(prefix); A = sum(prefix); S = S_of(prefix)
        den = 2 ** A - 3 ** k
        r, mod = realize_prefix(prefix)
        assert verify_realization(prefix, r)
        for t in range(0, 4):
            n0 = r + t * mod
            nk = nk_of(prefix, n0)
            if den <= 0:
                assert nk > n0, (prefix, n0, nk); l1_checked += 1
            else:
                assert (nk < n0) == (n0 * den > S), (prefix, n0, nk)
            checked += 1
        if den > 0:
            T = S // den  # non-descending at k iff n0 <= T
            cnt = 0; n0 = r
            while n0 <= T:
                assert nk_of(prefix, n0) >= n0
                cnt += 1; n0 += mod
            n0b = r + cnt * mod
            if n0b <= T + mod:  # first realizer above T descends at k
                assert nk_of(prefix, n0b) < n0b
            finite_counts.append(cnt)

# --- Part B: first-descent verification, odd n0 in 3..49999 ---
n_checked = 0; max_ratio = 0.0; max_excess = 0.0; viol = 0; forced = 0
worst = None
for n0 in range(3, 50000, 2):
    traj = trajectory(n0)
    d = traj["first_descent_step"]; pref = list(traj["witness_sequence"])[:d]
    assert d is not None and len(pref) == d
    A = sum(pref); S = S_of(pref); den = 2 ** A - 3 ** d
    if not (den > 0 and n0 * den > S):
        viol += 1; continue
    ratio = S / (den * n0)
    if ratio > max_ratio: max_ratio = ratio; worst = n0
    ex = A / d - LOG2_3
    if ex > max_excess: max_excess = ex
    # every proper prefix with 2^A<=3^k is forced non-descending (L1 consistency)
    Ap = 0
    for j, a in enumerate(pref[:-1]):
        Ap += a
        if 2 ** Ap <= 3 ** (j + 1): forced += 1
    n_checked += 1
assert viol == 0, viol

os.makedirs(os.path.join(LAB, "data"), exist_ok=True)
summary = {
    "descent": "001",
    "lemma_L1": "2^A <= 3^k => n_k > n0 for every realizer (no descent at step k); descent requires avg A/k > log2(3)",
    "lemma_L2": "2^A > 3^k => descent at k iff n0 > S/(2^A-3^k); non-descending realizers of a fixed prefix are n0 <= floor(S/(2^A-3^k)) in one class mod 2^(A+1), hence finitely many, enumerated in Part A",
    "partA_prefix_realizer_checks": checked, "partA_L1_checks": l1_checked,
    "partA_above_threshold_prefixes": len(finite_counts),
    "partA_max_nondescending_realizers_one_prefix": max(finite_counts) if finite_counts else 0,
    "partB_odd_range": "3..49999", "partB_checked": n_checked, "partB_violations": viol,
    "partB_max_S_over_den_times_n0_at_descent": round(max_ratio, 6), "partB_worst_n0": worst,
    "partB_max_avg_excess_over_log2_3_at_descent": round(max_excess, 6),
    "partB_forced_nondescent_proper_prefixes": forced,
    "note": "L1/L2 are proved by the closed form (exact integer verification above). Part B is computational over 3..49999. Bounding k uniformly for fixed n0 across ALL prefixes remains open; not a proof of Collatz.",
}
ds = os.path.join(LAB, "data", "descent_001_summary.json")
with open(ds, "w") as f: json.dump(summary, f, indent=1)
eng = hashlib.sha256(open(os.path.join(LAB, "src", "collatz_witness.py"), "rb").read()).hexdigest()[:16]
try:
    du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True, timeout=60).stdout.split()[0]
except Exception: du = "unknown"
summary["engine_sha256_16"] = eng; summary["du_math_mb"] = du
with open(ds, "w") as f: json.dump(summary, f, indent=1)
with open(os.path.join(LAB, "STATE.md"), "a") as f:
    f.write("\n## Descent 001 receipt (2026-12-20, run 5)\n")
    f.write("- LEMMA L1 (proved, closed form): if 2^A <= 3^k then n_k > n0 for every realizer of the prefix; descent at step k requires average A/k > log2(3). Exact-integer checks: %d (L1 cases %d).\n" % (checked, l1_checked))
    f.write("- LEMMA L2 (proved, closed form): if 2^A > 3^k then descent at k iff n0 > S/(2^A-3^k). Non-descending realizers of a FIXED above-threshold prefix satisfy n0 <= floor(S/(2^A-3^k)) and lie in one residue class mod 2^(A+1): finitely many; enumerated exhaustively for k=1..6, a_i in 1..6 (above-threshold prefixes: %d; max non-descending realizers for one prefix: %d).\n" % (len(finite_counts), max(finite_counts) if finite_counts else 0))
    f.write("- Part B (computational, odd 3..49999): first-descent step satisfies L2 inequality for all %d checked, violations %d; max S/((2^A-3^k)*n0) at descent = %.6f (n0=%s); forced non-descent proper prefixes (L1) counted %d.\n" % (n_checked, viol, max_ratio, worst, forced))
    f.write("- OPEN (honest): L1+L2 bound k only per fixed prefix; a uniform bound on non-descending run length for fixed n0 across all prefixes is NOT proved and remains the Stage 3 core. Computational evidence only beyond the lemmas; not a proof of Collatz.\n")
    f.write("- dataset data/descent_001_summary.json; engine sha256_16=%s\n" % eng)
    f.write("- du_math: %s MB (/datastore2/xavi-wg/math, limit 50 GB)\n" % du)
    f.write("- Stage 3 descent: FIRST PASS COMPLETE (threshold lemmas + per-prefix finiteness). Next: Stage 4 Lean formalization of descent-equivalence + L1/L2 + all-ones impossibility; Stage 3 uniform-bound attack stays open in parallel.\n")
    f.write("- duo_* usage: none imported this run; threshold S/(2^A-3^k) is a relative-sequence quantity (duo relative sequence candidate mapping recorded for Stage 4 assessment).\n")
print(json.dumps(summary)[:1700])
