import json
from fractions import Fraction
# Run 724 two-regime split on the hdual margin dataset (odd starts <=50001):
# regime by relative gap g=(D-P)/P at first crossing k*: SMALL g<1/20, MID 1/20<=g<1/4, LARGE g>=1/4.
# Per regime (k*>=2 only for margins): count, min R_g-U_Q (U_Q rational), min R_g/U_Q, min R_g/D.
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
regimes = {"SMALL": [], "MID": [], "LARGE": []}
bottom = []
fails = 0; nstarts = 0
for n0 in range(3, 50002, 2):
    r = analyse(n0)
    if r is None: continue
    nstarts += 1
    k, nk, D, P, S = r
    if nk >= n0: fails += 1
    if k < 2: continue
    U = Fraction(S, D - P)
    inv = pow(P % (2*D), -1, 2*D)
    Rg = ((D - S) * inv) % (2*D)
    if Rg == 0: Rg = 2*D
    g = Fraction(D - P, P)
    margin = Fraction(Rg) - U; ratio = Fraction(Rg) / U; rgd = Fraction(Rg, D)
    name = "SMALL" if g < Fraction(1, 20) else ("MID" if g < Fraction(1, 4) else "LARGE")
    regimes[name].append((margin, ratio, rgd, n0, k))
    bottom.append((rgd, n0, k, str(g)))
out = {"starts": nstarts, "descent_at_first_crossing_failures": fails, "regimes": {}}
for name, rows in regimes.items():
    if not rows:
        out["regimes"][name] = {"count": 0}; continue
    mm = min(rows, key=lambda x: x[0]); mr = min(rows, key=lambda x: x[1]); md = min(rows, key=lambda x: x[2])
    out["regimes"][name] = {"count": len(rows),
        "min_margin": str(mm[0]), "min_margin_at": [mm[3], mm[4]],
        "min_ratio": str(mr[1]), "min_ratio_at": [mr[3], mr[4]],
        "min_Rg_over_D": str(md[2]), "min_Rg_over_D_at": [md[3], md[4]]}
bottom.sort()
out["bottom5_by_Rg_over_D"] = [[str(b[0]), b[1], b[2], b[3]] for b in bottom[:5]]
print(json.dumps(out))
