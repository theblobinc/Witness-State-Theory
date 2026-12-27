import json
from fractions import Fraction
# P2-STAB probe:
# (A) Range odd n0<=100001: 9-step non-crossing prefixes (2^{A_j} <= 3^j for all j<=9):
#     max n0 / 2^{A_9+1}, argmax, count with ratio>=1 (i.e. NOT stabilized at step 9),
#     min A_9 among non-crossing, and whether ratio>=1 cases all cross at k*>=10 with
#     later A growth restoring stabilization at k* (check n0 < 2^{A_{k*}+1} for all k*>=10).
# (B) Extended range odd n0<=1000001, k*>=10 only: stabilization at k* universal?
#     max n0 / 2^{A_{k*}+1} and argmax; failures counted.
def steps(n0, cap):
    n, A = n0, 0
    out = []
    for k in range(1, cap+1):
        m = 3*n+1; v = 0
        while m % 2 == 0:
            m //= 2; v += 1
        n = m; A += v; out.append((k, A, n))
        if (1 << A) > 3**k:
            return out, k
    return out, None

# (A)
nc_count = 0; ratio_ge1 = 0; maxr = None; minA9 = None
stab_at_kstar_fail = 0; kstar_ge10 = 0; maxr_kstar = None
for n0 in range(3, 100002, 2):
    out, k = steps(n0, 300)
    if k is None: continue
    if k >= 10:
        kstar_ge10 += 1
        A = out[k-1][1]
        r = Fraction(n0, 1 << (A+1))
        if not (n0 < (1 << (A+1))): stab_at_kstar_fail += 1
        if maxr_kstar is None or r > maxr_kstar[0]: maxr_kstar = (r, (n0, k))
        # 9-step prefix is non-crossing by definition of k>=10
        A9 = out[8][1]
        nc_count += 1
        if minA9 is None or A9 < minA9: minA9 = A9
        r9 = Fraction(n0, 1 << (A9+1))
        if r9 >= 1: ratio_ge1 += 1
        if maxr is None or r9 > maxr[0]: maxr = (r9, (n0, A9))
resA = {"range": "odd n0<=100001, k*>=10 classes", "count": kstar_ge10,
        "noncrossing9_count": nc_count, "min_A9_noncrossing": minA9,
        "ratio9_ge1_count": ratio_ge1,
        "max_ratio9": {"ratio": str(maxr[0]), "float": float(maxr[0]), "at_n0_A9": maxr[1]} if maxr else None,
        "stab_at_kstar_failures": stab_at_kstar_fail,
        "max_ratio_at_kstar": {"ratio": str(maxr_kstar[0]), "float": float(maxr_kstar[0]), "at_n0_k": maxr_kstar[1]} if maxr_kstar else None}
# (B)
failB = 0; cntB = 0; maxB = None; nocrossB = 0
for n0 in range(3, 1000002, 2):
    out, k = steps(n0, 300)
    if k is None:
        nocrossB += 1; continue
    if k < 10: continue
    cntB += 1
    A = out[k-1][1]
    if not (n0 < (1 << (A+1))): failB += 1
    r = Fraction(n0, 1 << (A+1))
    if maxB is None or r > maxB[0]: maxB = (r, (n0, k))
resB = {"range": "odd n0<=1000001, k*>=10 classes", "count": cntB, "no_crossing_within_cap": nocrossB,
        "stab_failures": failB,
        "max_ratio_at_kstar": {"ratio": str(maxB[0]), "float": float(maxB[0]), "at_n0_k": maxB[1]} if maxB else None}
print(json.dumps({"A": resA, "B": resB}))
