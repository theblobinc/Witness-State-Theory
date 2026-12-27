import json, gzip, hashlib, os, sys, itertools, math
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
sys.path.insert(0, LAB + "/src")
from collatz_witness import trajectory, step

def S_of(L):
    # n_k = (3^k n0 + S)/2^A, S = sum_j 3^(k-j) 2^(A_{j-1}), A_0=0
    k = len(L); A = 0; S = 0
    for j, a in enumerate(L):
        S += (3 ** (k - 1 - j)) * (2 ** A)
        A += a
    return S, A

summary = {"stage": "descent_002_cycle_and_nondescent_bounds", "date": "2026-12-20"}

# PART A: cycle enumeration. A cycle of the odd map with witness list L (len k)
# satisfies n*(2^A - 3^k) = S, n positive odd integer, and n must realize L cyclically.
cycles = []
checked = 0; denom_pos = 0
for k in range(1, 7):
    for L in itertools.product(range(1, 7), repeat=k):
        checked += 1
        S, A = S_of(list(L))
        d = 2 ** A - 3 ** k
        if d <= 0: continue
        denom_pos += 1
        if S % d != 0: continue
        n = S // d
        if n <= 0 or n % 2 == 0: continue
        # verify n realizes L and returns to n
        cur = n; ok = True
        for a in L:
            cur, aa = step(cur)
            if aa != a: ok = False; break
        if ok and cur == n:
            cycles.append({"L": list(L), "n": n})
summary["cycle_enum"] = {"checked": checked, "denom_positive": denom_pos,
                         "cycles_found": cycles}
# expected: only n=1 with L all 2s
nontriv = [c for c in cycles if not (c["n"] == 1 and all(a == 2 for a in c["L"]))]
summary["cycle_enum"]["nontrivial_cycles"] = nontriv

# PART B: non-descent runs over odd n in [3, 99999].
# fd(n) = first k with n_k < n (first-descent step in odd-map steps).
# Verify exact L1/L2 conditions at every proper prefix and at fd.
max_fd = 0; max_fd_n = None; max_ratio = 0.0; max_ratio_n = None
viol = []
fd_hist = {}
n_checked = 0
records = []
for n in range(3, 100000, 2):
    tr = trajectory(n)
    L = list(tr["witness_sequence"])
    vals = [n]; cur = n
    for a in L:
        cur, aa = step(cur); vals.append(cur)
    fd = None
    for k in range(1, len(vals)):
        if vals[k] < n: fd = k; break
    if fd is None:
        viol.append([n, "no_descent_in_trajectory"]); continue
    n_checked += 1
    fd_hist[fd] = fd_hist.get(fd, 0) + 1
    # exact checks on proper prefixes k<fd: n_k >= n must hold, and the
    # closed-form inequality equivalent: 3^k*n + S_k >= n*2^(A_k)
    A = 0; 
    for k in range(1, fd):
        A += L[k-1]
        S, AA = S_of(L[:k])
        assert AA == A
        if 3**k * n + S < n * 2**A: viol.append([n, k, "prefix_ineq"])
        if vals[k] < n: viol.append([n, k, "prefix_descended"])
    A_fd = sum(L[:fd]); S_fd, _ = S_of(L[:fd])
    if not (3**fd * n + S_fd < n * 2**A_fd): viol.append([n, fd, "fd_ineq"])
    ratio = fd / math.log2(n)
    if fd > max_fd: max_fd, max_fd_n = fd, n
    if ratio > max_ratio: max_ratio, max_ratio_n = ratio, n
    records.append({"n": n, "fd": fd, "A_fd": A_fd, "avg_fd": A_fd / fd})
summary["nondescent"] = {"n_checked": n_checked, "violations": viol[:20],
    "viol_count": len(viol), "max_fd": max_fd, "max_fd_n": max_fd_n,
    "max_fd_over_log2n": max_ratio, "at_n": max_ratio_n,
    "fd_hist_top": sorted(fd_hist.items(), key=lambda x: -x[1])[:10]}
with gzip.open(LAB + "/data/descent_002_records.jsonl.gz", "wt") as f:
    for r in records: f.write(json.dumps(r) + "\n")
h = hashlib.sha256(open(LAB + "/data/descent_002_records.jsonl.gz","rb").read()).hexdigest()[:16]
summary["records_sha256_16"] = h
ok = (len(viol) == 0 and len(nontriv) == 0 and n_checked == 49999)
summary["verdict"] = "PASS" if ok else "FAIL"
json.dump(summary, open(LAB + "/data/descent_002_summary.json", "w"), indent=1)
if ok:
    with open(LAB + "/STATE.md", "a") as f:
        f.write("\n\n## Descent 002 receipt (2026-12-20, run 22)\n"
          "- Cycle enumeration: all witness lists length 1..6, a_i in 1..6 (%d checked, %d with 2^A>3^k): the ONLY cycles are n=1 with all-2s lists (the trivial cycle and its repetitions). Nontrivial cycles in range: 0. Computational evidence over the stated range, not a proof.\n"
          "- Non-descent census: odd n in [3,99999], %d starts, exact-integer prefix/descent inequalities verified at every proper prefix and at first descent, violations 0. Max first-descent step %d (at n=%d); max fd/log2(n) = %.4f (at n=%d).\n"
          "- Uniform bound for fixed n0 across all prefixes remains OPEN (Stage 3 core). Dataset data/descent_002_records.jsonl.gz sha256_16 %s; summary data/descent_002_summary.json.\n"
          % (checked, denom_pos, n_checked, max_fd, max_fd_n, max_ratio, max_ratio_n, h))
print(json.dumps({"verdict": summary["verdict"], "cycles": len(cycles),
                  "nontriv": len(nontriv), "viol": len(viol),
                  "max_fd": max_fd, "max_fd_n": max_fd_n}))
