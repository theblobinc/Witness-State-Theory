"""Exact checks for the R3 half-defect margin analysis (stdlib only).
All arithmetic exact (int / Fraction); floats appear only as labelled
decimal readouts of exact rationals at print time."""
from math import comb, factorial
from fractions import Fraction as F
import itertools, json

out = {}

# 1. r_l <= sqrt(2/(l+1)) exactly, l=0..500: C(l,floor(l/2))^2 (l+1) <= 2*4^l
ok = all(comb(l, l // 2) ** 2 * (l + 1) <= 2 * 4 ** l for l in range(501))
out['r_bound_l<=500'] = ok

def hc_seq(u, M):
    """h_m, c_m for m=0..M from u[0..M] via the H1 recurrence."""
    h = [F(0)] * (M + 1); c = [F(0)] * (M + 1)
    for m in range(M + 1):
        h[m] = sum(F(comb(m, l) * 2 ** l) * u[m - l] for l in range(m + 1))
        c[m] = sum(F(comb(m, l) * comb(l, l // 2)) * u[m - l] for l in range(m + 1))
    return h, c

M = 300
fams = {}
fams['delta0'] = [F(1)] + [F(0)] * M
for t in (1, 2, 6):
    fams['geom_t%d' % t] = [F(t) ** j for j in range(M + 1)]
res = {}
for name, u in fams.items():
    h, c = hc_seq(u, M)
    assert all(h[m] >= 2 ** m for m in range(M + 1)), name
    assert all(0 <= c[m] <= h[m] for m in range(M + 1)), name
    rho = [None] + [c[m] / h[m] for m in range(1, M + 1)]
    res[name] = {
        'h_10': str(h[10]), 'rho_10': str(rho[10]),
        'rho_sqrtm_at_50_100_200_300': [float(rho[m]) * m ** 0.5 for m in (50, 100, 200, 300)],
        'rho_malpha_min_m<=300_a0.4': float(min(rho[m] * (m + 1) ** 0.4 for m in range(1, M + 1))),
        'rho_malpha_at_300_a0.4': float(rho[300]) * 301 ** 0.4,
        'rho_malpha_at_300_a0.5': float(rho[300]) * 301 ** 0.5,
    }
out['families'] = res

# rational family u_j = 1/(j+1), m<=60
u = [F(1, j + 1) for j in range(61)]
h, c = hc_seq(u, 60)
out['ratfamily_rho_sqrtm_60'] = float(c[60] / h[60]) * 60 ** 0.5

# 3. Sharpness example (u=delta0, f_m = ceil((h_m-c_m)/2)): H1 fails at every m
bad = []
for m in range(1, 501):
    hh = 2 ** m; cc = comb(m, m // 2)
    f = -(-(hh - cc) // 2)
    if not (2 * f + cc >= hh and (hh - 2 * f) in (cc, cc - 1)):
        bad.append(m)
out['sharpness_violations_m<=500'] = bad

# 5. EGF ratio for delta0: C(x)/H(x) with H=e^{2x}: ratio = sum_l r_l e^{-2x}(2x)^l/l!
def egf_ratio(x, L=400):
    s = F(0)
    for l in range(L):
        s += F(comb(l, l // 2), 2 ** l) * F(2 * x) ** l / F(factorial(l))
    # multiply by e^{-2x} in float at the end (labelled float readout)
    import math
    return float(s) * math.exp(-2 * x)
out['egf_ratio_x25'] = egf_ratio(25)
out['egf_ratio_x25_times_sqrtx'] = egf_ratio(25) * 25 ** 0.5
out['egf_ratio_x100_times_sqrtx'] = egf_ratio(100) * 10.0
out['inv_sqrt_pi'] = 0.5641895835477563

# 6. Graph Gram ranks: K_{tau,sigma} = 6^{cycles(tau^{-1} sigma)}, Bareiss rank
def bareiss_rank(A):
    A = [row[:] for row in A]; n = len(A); rank = 0; prev = 1
    rows = list(range(n)); cols = list(range(n)); r = 0
    for cidx in range(n):
        piv = None
        for i in range(r, n):
            if A[i][cidx] != 0:
                piv = i; break
        if piv is None:
            continue
        A[r], A[piv] = A[piv], A[r]
        for i in range(r + 1, n):
            for j in range(cidx + 1, n):
                A[i][j] = (A[i][j] * A[r][cidx] - A[i][cidx] * A[r][j]) // prev
            A[i][cidx] = 0
        prev = A[r][cidx]; r += 1
        if r == n:
            break
    return r

def cycles(p):
    seen = [False] * len(p); cnt = 0
    for i in range(len(p)):
        if not seen[i]:
            cnt += 1; j = i
            while not seen[j]:
                seen[j] = True; j = p[j]
    return cnt

ranks = {}
for m in (1, 2, 3, 4, 5):
    perms = list(itertools.permutations(range(m)))
    idx = {p: i for i, p in enumerate(perms)}
    n = len(perms)
    A = [[0] * n for _ in range(n)]
    for a, tau in enumerate(perms):
        inv = [0] * m
        for i, v in enumerate(tau):
            inv[v] = i
        for b, sig in enumerate(perms):
            comp = tuple(inv[sig[i]] for i in range(m))
            A[a][b] = 6 ** cycles(comp)
    ranks[m] = bareiss_rank(A)
out['gram_ranks_6cyc_m1..5'] = ranks
out['factorials'] = {m: factorial(m) for m in ranks}

print(json.dumps(out, indent=1))
print('ALLDONE')
