import json
from fractions import Fraction
# HDUAL-WIDE: margin dependence on k* over ALL separated classes (odd n0<=100001,
# first D>P crossing). Per k*-bucket: count, min R_g-U_Q (typed U_Q rational),
# argmin, min ratio, exact-branch (R_g==n0) count. Global mins + failures.
def traj_word(n0, cap=300):
    n, A, S, word = n0, 0, 0, []
    for k in range(1, cap+1):
        S = 3*S + (1 << A)
        m = 3*n+1; v = 0
        while m % 2 == 0:
            m //= 2; v += 1
        n = m; A += v; word.append(v)
        if (1 << A) > 3**k:
            return k, word, A, S, n
    return None, word, A, S, n
def word_of(n0, k):
    n, w = n0, []
    for _ in range(k):
        m = 3*n+1; v = 0
        while m % 2 == 0:
            m //= 2; v += 1
        n = m; w.append(v)
    return w
def bucket(k):
    if k < 10: return "01-09"
    if k < 20: return "10-19"
    if k < 30: return "20-29"
    if k < 50: return "30-49"
    return "50+"
B = {}
fails = {"cf":0,"verify":0,"descend":0,"nocross":0}
gmin_m = None; garg_m = None; gmin_r = None; garg_r = None; total=0
for n0 in range(3, 100002, 2):
    k, word, A, S, nk = traj_word(n0)
    if k is None:
        fails["nocross"] += 1; continue
    total += 1
    P = 3**k; D = 1 << A
    if (P*n0 + S) != nk * D: fails["cf"] += 1
    U = Fraction(S, D - P)
    r = ((D - S) * pow(P, -1, 2*D)) % (2*D)
    if r == 0: r = 2*D
    if word_of(r, k) != word: fails["verify"] += 1
    if not (n0 > U): fails["descend"] += 1
    margin = Fraction(r) - U; ratio = Fraction(r) / U
    b = B.setdefault(bucket(k), {"count":0,"exact":0,"min_margin":None,"argmin_margin":None,"min_ratio":None,"argmin_ratio":None})
    b["count"] += 1
    if r == n0: b["exact"] += 1
    if b["min_margin"] is None or margin < b["min_margin"]:
        b["min_margin"] = margin; b["argmin_margin"] = (n0,k)
    if b["min_ratio"] is None or ratio < b["min_ratio"]:
        b["min_ratio"] = ratio; b["argmin_ratio"] = (n0,k)
    if gmin_m is None or margin < gmin_m: gmin_m = margin; garg_m = (n0,k)
    if gmin_r is None or ratio < gmin_r: gmin_r = ratio; garg_r = (n0,k)
out = {"total_classes": total, "failures": fails,
       "global_min_margin": str(gmin_m), "global_min_margin_float": float(gmin_m), "argmin_margin": garg_m,
       "global_min_ratio": str(gmin_r), "global_min_ratio_float": float(gmin_r), "argmin_ratio": garg_r,
       "buckets": {}}
for name, b in sorted(B.items()):
    out["buckets"][name] = {"count": b["count"], "exact_Rg_eq_n0": b["exact"],
        "min_margin": str(b["min_margin"]), "min_margin_float": float(b["min_margin"]), "argmin_margin": b["argmin_margin"],
        "min_ratio": str(b["min_ratio"]), "min_ratio_float": float(b["min_ratio"]), "argmin_ratio": b["argmin_ratio"]}
print(json.dumps(out))
