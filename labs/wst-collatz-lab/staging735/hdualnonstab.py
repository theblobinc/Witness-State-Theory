import json
from fractions import Fraction
# HDUAL-NONSTAB: classes odd n0<=1000001, k*>=10, NON-stabilized at k* (n0 >= 2^{A*+1}).
# For each: R_g via r=(D-S)*P^{-1} mod 2D verified by word re-run; U_Q=S/(D-P);
# report count (expect 5783 per run734), R_g>U_Q failures, min margin/ratio + argmins,
# R_g==n0 count, R_g/n0 max + argmax, descent failures, verify failures, k* distribution.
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
exact_count=0; max_rg_over_n0=None; argmax_rgon=None; kdist={}
for n0 in range(3, 1000002, 2):
    k, word, A, S, nk = traj_word(n0)
    if k is None or k < 10: continue
    D = 1 << A
    if n0 < 2*D: continue
    count += 1; kdist[k]=kdist.get(k,0)+1
    P = 3**k
    if (P*n0 + S) != nk * D: cf_fail += 1
    U = Fraction(S, D - P)
    r = ((D - S) * pow(P, -1, 2*D)) % (2*D)
    if r == 0: r = 2*D
    if word_of(r, k) != word: verify_fail += 1
    if not (n0 > U): descend_fail += 1
    if not (r > U): rg_le_uq += 1
    margin = Fraction(r) - U; ratio = Fraction(r) / U
    if min_margin is None or margin < min_margin: min_margin=margin; argmin_margin=(n0,k,r)
    if min_ratio is None or ratio < min_ratio: min_ratio=ratio; argmin_ratio=(n0,k,r)
    if r == n0: exact_count += 1
    ron = Fraction(r, n0)
    if max_rg_over_n0 is None or ron > max_rg_over_n0: max_rg_over_n0=ron; argmax_rgon=(n0,k,r)
print(json.dumps({"nonstab_count": count, "closed_form_failures": cf_fail,
  "Rg_word_verify_failures": verify_fail, "descent_at_crossing_failures": descend_fail,
  "Rg_le_UQ_count": rg_le_uq,
  "min_Rg_minus_UQ": str(min_margin) if min_margin is not None else None,
  "min_Rg_minus_UQ_float": float(min_margin) if min_margin is not None else None,
  "argmin_margin_n0_k_Rg": argmin_margin,
  "min_Rg_over_UQ": str(min_ratio) if min_ratio is not None else None,
  "min_Rg_over_UQ_float": float(min_ratio) if min_ratio is not None else None,
  "argmin_ratio_n0_k_Rg": argmin_ratio,
  "exact_branch_Rg_eq_n0_count": exact_count,
  "max_Rg_over_n0": str(max_rg_over_n0) if max_rg_over_n0 is not None else None,
  "max_Rg_over_n0_float": float(max_rg_over_n0) if max_rg_over_n0 is not None else None,
  "argmax_Rg_over_n0_n0_k_Rg": argmax_rgon,
  "kstar_distribution": {str(k): v for k, v in sorted(kdist.items())}}))
