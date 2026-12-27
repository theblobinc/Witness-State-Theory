import json
from fractions import Fraction
# Run 723 hdual margin extraction: for odd starts <= 50001, at first crossing k*
# compute U_Q = S/(D-P) (typed U_Q, rational) and R_g of the realised prefix word
# via the direct realizer r = ((D - S) * P^{-1}) mod 2D in 1..2D (Lean 068 form),
# then margins R_g - U_Q and R_g / U_Q. Also count descent-at-crossing failures.
def analyse(n0, cap=300):
    n, A, S = n0, 0, 0
    for k in range(1, cap+1):
        S = 3*S + (1 << A)
        m = 3*n+1; v = 0
        while m % 2 == 0:
            m //= 2; v += 1
        n = m; A += v
        D, P = 1 << A, 3**k
        if D > P:
            return k, n, D, P, S
    return None

fails = 0; nstarts = 0
min_margin = None; min_ratio = None
min_margin_kge2 = None; min_ratio_kge2 = None
for n0 in range(3, 50002, 2):
    r = analyse(n0)
    if r is None: continue
    nstarts += 1
    k, nk, D, P, S = r
    if nk >= n0: fails += 1
    U = Fraction(S, D - P)
    inv = pow(P % (2*D), -1, 2*D)
    Rg = ((D - S) * inv) % (2*D)
    if Rg == 0: Rg = 2*D
    margin = Fraction(Rg) - U
    ratio = Fraction(Rg) / U
    if min_margin is None or margin < min_margin[0]:
        min_margin = (margin, n0, k)
    if min_ratio is None or ratio < min_ratio[0]:
        min_ratio = (ratio, n0, k)
    if k >= 2:
        if min_margin_kge2 is None or margin < min_margin_kge2[0]:
            min_margin_kge2 = (margin, n0, k)
        if min_ratio_kge2 is None or ratio < min_ratio_kge2[0]:
            min_ratio_kge2 = (ratio, n0, k)
print(json.dumps({"starts": nstarts, "descent_at_first_crossing_failures": fails,
                  "min_margin_Rg_minus_UQ_all": str(min_margin[0]), "min_margin_at": min_margin[1:],
                  "min_ratio_Rg_over_UQ_all": str(min_ratio[0]), "min_ratio_at": min_ratio[1:],
                  "min_margin_kge2": str(min_margin_kge2[0]), "min_margin_kge2_at": min_margin_kge2[1:],
                  "min_ratio_kge2": str(min_ratio_kge2[0]), "min_ratio_kge2_at": min_ratio_kge2[1:]}))
