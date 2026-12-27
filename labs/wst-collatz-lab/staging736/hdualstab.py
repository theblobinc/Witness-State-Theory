import json
from fractions import Fraction
# HDUAL-STAB: odd n0<=1000001, k*>=10, STABILIZED at k* (n0 < 2^{A*+1}).
# R_g via r=(D-S)*P^{-1} mod 2D verified by word re-run; U_Q=S/(D-P) (rational).
# Overall + per-k* min R_g/U_Q and min margin with argmins; R_g<=U_Q count;
# R_g==n0 count; descent-at-crossing failures; expect total 33734 (=39517-5783).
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
count=0; verify_fail=0; descend_fail=0; cf_fail=0; rg_le_uq=0
min_margin=None; argmin_margin=None; min_ratio=None; argmin_ratio=None
exact_count=0; kdist={}
per_k={}
for n0 in range(3, 1000002, 2):
    k, word, A, S, nk = traj_word(n0)
    if k is None or k < 10: continue
    D = 1 << A
    if n0 >= 2*D: continue
    count += 1; kdist[k]=kdist.get(k,0)+1
    P = 3**k
    if (P*n0 + S) != nk * D: cf_fail += 1
    U = Fraction(S, D - P)
    r = ((D - S) * pow(P, -1, 2*D)) % (2*D)
    if r == 0: r = 2*D
    if word_of(r, k) != word: verify_fail += 1
    if not (n0 > U): descend_fail += 1
    le = 0
    if not (r > U): rg_le_uq += 1; le = 1
    margin = Fraction(r) - U; ratio = Fraction(r) / U
    if min_margin is None or margin < min_margin: min_margin=margin; argmin_margin=(n0,k,r)
    if min_ratio is None or ratio < min_ratio: min_ratio=ratio; argmin_ratio=(n0,k,r)
    if r == n0: exact_count += 1
    pk = per_k.setdefault(k, {"count":0,"rg_le":0,"exact":0,"min_ratio":None,"argmin_ratio":None,"min_margin":None,"argmin_margin":None})
    pk["count"]+=1; pk["rg_le"]+=le
    if r == n0: pk["exact"]+=1
    if pk["min_ratio"] is None or ratio < pk["min_ratio"]: pk["min_ratio"]=ratio; pk["argmin_ratio"]=(n0,r)
    if pk["min_margin"] is None or margin < pk["min_margin"]: pk["min_margin"]=margin; pk["argmin_margin"]=(n0,r)
per_k_out={}
for k in sorted(per_k):
    pk=per_k[k]
    per_k_out[str(k)]={"count":pk["count"],"rg_le_uq":pk["rg_le"],"rg_eq_n0":pk["exact"],
      "min_ratio":str(pk["min_ratio"]),"min_ratio_float":float(pk["min_ratio"]),"argmin_ratio_n0_Rg":pk["argmin_ratio"],
      "min_margin":str(pk["min_margin"]),"min_margin_float":float(pk["min_margin"]),"argmin_margin_n0_Rg":pk["argmin_margin"]}
print(json.dumps({"stab_count": count, "closed_form_failures": cf_fail,
  "Rg_word_verify_failures": verify_fail, "descent_at_crossing_failures": descend_fail,
  "Rg_le_UQ_count": rg_le_uq,
  "min_Rg_minus_UQ": str(min_margin) if min_margin is not None else None,
  "min_Rg_minus_UQ_float": float(min_margin) if min_margin is not None else None,
  "argmin_margin_n0_k_Rg": argmin_margin,
  "min_Rg_over_UQ": str(min_ratio) if min_ratio is not None else None,
  "min_Rg_over_UQ_float": float(min_ratio) if min_ratio is not None else None,
  "argmin_ratio_n0_k_Rg": argmin_ratio,
  "Rg_eq_n0_count": exact_count,
  "kstar_distribution": {str(k): v for k, v in sorted(kdist.items())},
  "per_kstar": per_k_out}))
