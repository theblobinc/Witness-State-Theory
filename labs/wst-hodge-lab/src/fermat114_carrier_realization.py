#!/usr/bin/env python3
# Carrier-route realization test at degree 114. work_id fermat114-carrier-realization-20261231.
# Stdlib-only exact arithmetic; model per src/fermat114_rank38_37.py; tests (a) aggregates,
# (b) r_k - beta in Lambda, (c) z_lambda components vs profile(c_O), (d) underdetermination.
import json, sys, os
from fractions import Fraction as F
from math import gcd, factorial
from itertools import combinations_with_replacement
from collections import defaultdict

M = 114
N = 56
U = tuple(u for u in range(1, M) if gcd(u, M) == 1)
H = tuple(u for u in U if 2 * u < M)

def profile(word):
    v = [0] * N
    for a in word:
        a %= M
        assert a != 0
        if 2 * a < M: v[a - 1] += 1
        elif 2 * a > M: v[M - a - 1] -= 1
    return tuple(v)

def dot(a, b): return sum(x * y for x, y in zip(a, b))

def rref(rows, ncols):
    A = [[F(x) for x in r] for r in rows]
    piv = []
    r = 0
    for c in range(ncols):
        p = next((i for i in range(r, len(A)) if A[i][c] != 0), None)
        if p is None: continue
        A[r], A[p] = A[p], A[r]
        pv = A[r][c]
        A[r] = [x / pv for x in A[r]]
        for i in range(len(A)):
            if i != r and A[i][c] != 0:
                f = A[i][c]
                A[i] = [x - f * y for x, y in zip(A[i], A[r])]
        piv.append(c); r += 1
        if r == len(A): break
    return A, piv

def nullspace(rows, ncols):
    A, piv = rref(rows, ncols)
    free = [c for c in range(ncols) if c not in piv]
    basis = []
    for f in free:
        v = [F(0)] * ncols; v[f] = F(1)
        for i, p in enumerate(piv): v[p] = -A[i][f]
        basis.append(v)
    return basis

def solve_lin(rows, rhs, ncols):
    """One rational solution of rows . x = rhs, or None."""
    aug = [list(map(F, rows[i])) + [F(rhs[i])] for i in range(len(rows))]
    A, piv = rref(aug, ncols + 1)
    for i, p in enumerate(piv):
        if p == ncols: return None
    x = [F(0)] * ncols
    for i, p in enumerate(piv): x[p] = A[i][ncols]
    return x

def rank(rows, ncols):
    return len(rref(rows, ncols)[1])

out = {"work_id": "fermat114-carrier-realization-20261231"}

# ---------- model: S, K, quadruple generators, lambda, z_lambda ----------
S = [[2 * (u * a % M) - M for a in range(1, N + 1)] for u in H]
K = nullspace(S, N)
out["dim_K"] = len(K)
BITS = (3 * (M - 1)).bit_length()
C = [sum((u * a % M) << (BITS * j) for j, u in enumerate(H)) for a in range(M)]
def word(a, b): return tuple(sorted(tuple(a) + tuple(M - x for x in b)))
G2 = defaultdict(list)
for h in combinations_with_replacement(range(1, M), 2):
    G2[sum(C[a] for a in h)].append(h)
base = {}
for pool in G2.values():
    for a in pool:
        v = profile(word(a, pool[0]))
        if any(v): base.setdefault(v, word(a, pool[0]))
A = list(base)
out["n_quadruple_generators"] = len(A)
ann = nullspace([list(a) for a in A], N)
lam = None
for v in ann:
    den = 1
    for x in v: den = den * x.denominator // gcd(den, x.denominator)
    iv = [int(x * den) for x in v]
    g = 0
    for x in iv: g = gcd(g, x)
    iv = [x // g for x in iv]
    if next(x for x in iv if x) < 0: iv = [-x for x in iv]
    if any(dot(iv, [F(x) for x in k]) != 0 for k in K):
        lam = iv; break
assert lam is not None
out["lambda_kills_all_quadruple_generators"] = all(dot(lam, a) == 0 for a in A)
lvec = [dot(lam, [F(x) for x in k]) for k in K]
Gram = [[dot([F(x) for x in K[i]], [F(x) for x in K[j]]) for j in range(len(K))] for i in range(len(K))]
coef = solve_lin(Gram, lvec, len(K))
zlam = [sum(coef[i] * K[i][j] for i in range(len(K))) for j in range(N)]
out["z_lambda_self_dot"] = str(dot(zlam, zlam))
out["lambda_of_z_lambda"] = str(dot([F(x) for x in lam], zlam))
assert dot(zlam, zlam) == F(40, 9)

def comp(v):  # z_lambda-component coefficient: (v.z_lam)/(z_lam.z_lam)
    return dot([F(x) for x in v], zlam) / F(40, 9)

# ---------- published carrier data ----------
CHI = [(5, 1, 108), (25, 57, 32), (39, 109, 80), (43, 82, 103)]
BETA_WORD = tuple(x for t in CHI for x in t)
RHO = (23, 41, 64, 66, 71, 77)
REPS = [(1, 7, 78, 79, 86, 91), (1, 13, 43, 72, 103, 110), (1, 13, 43, 80, 102, 103)]
WEIGHTS = [152, 228, 114, 57, 114, 114, 114, 342, 108]
MULTS = [21, 20, 24, 92, 57, 16, 19, 19, 19]
MULTIDEG = (19, 92, 40, 57)

agg = {}
agg["sum_m"] = sum(MULTS)
agg["sum_mW"] = sum(m * w for m, w in zip(MULTS, WEIGHTS))
agg["other_side"] = sum(d * sum(t) for d, t in zip(MULTIDEG, CHI))
agg["aggregate_identity_holds"] = agg["sum_mW"] == agg["other_side"] == 34770
agg["sum_m_gcd"] = sum(m * gcd(w, M) for m, w in zip(MULTS, WEIGHTS))
agg["bound_ND_minus_sumgcd"] = M * sum(MULTIDEG) - agg["sum_m_gcd"]
out["aggregate"] = agg

# ---------- standard elements and Lambda ----------
def admissible(l, a):
    g = gcd(a, M); e = M // g; i = a // g
    return e % l == 0 and i % l != 0 and e // l >= 3

def s_word(l, a):
    w = [(a + (M * j) // l) % M for j in range(l)] + [(-l * a) % M]
    return w

gens = []       # (l, a, vector)
for l in (2, 3, 19):
    for a in range(1, M):
        if admissible(l, a):
            gens.append((l, a, profile(s_word(l, a))))
out["n_generators_l_2_3_19"] = len(gens)
Gmat = [list(g[2]) for g in gens]
out["rank_Lambda"] = rank(Gmat, N)
out["syzygy_dimension_200_minus_rank"] = len(gens) - out["rank_Lambda"]

beta_v = profile(BETA_WORD)
rho_v = profile(RHO)
rep_v = [profile(r) for r in REPS]

def lattice_coeffs(v):
    """Solve x . Gmat = v over Q; return (x, is_integral)."""
    rows = [[Gmat[g][j] for g in range(len(gens))] for j in range(N)]
    x = solve_lin(rows, list(v), len(gens))
    if x is None: return None, False
    return x, all(t.denominator == 1 for t in x)

rel = {}
for name, v in [("rep0_minus_beta", [a - b for a, b in zip(rep_v[0], beta_v)]),
                ("rep1_minus_beta", [a - b for a, b in zip(rep_v[1], beta_v)]),
                ("rep2_minus_beta", [a - b for a, b in zip(rep_v[2], beta_v)])]:
    x, integral = lattice_coeffs(v)
    ok = False; nz = None
    if x is not None and integral:
        xi = [int(t) for t in x]
        chk = [sum(xi[g] * Gmat[g][j] for g in range(len(gens))) for j in range(N)]
        ok = chk == list(v); nz = sum(1 for t in xi if t)
    rel[name] = {"in_Lambda": bool(ok), "coeff_nonzero_terms_this_representation": nz,
                 "note": "representations are non-unique (syzygy dim recorded above)"}
out["relations"] = rel
# negative controls: beta itself and rep0 itself must NOT be in Lambda with integral coeffs
ctrl = {}
for name, v in [("beta_itself", beta_v), ("rep0_itself", rep_v[0])]:
    x, integral = lattice_coeffs(v)
    inL = False
    if x is not None and integral:
        xi = [int(t) for t in x]
        inL = [sum(xi[g] * Gmat[g][j] for g in range(len(gens))) for j in range(N)] == list(v)
    ctrl[name] = {"in_Lambda": inL}
out["negative_controls"] = ctrl

# ---------- (c) pairings and z_lambda components ----------
pair = {}
for name, v in [("beta", beta_v), ("rho", rho_v), ("rep0", rep_v[0]), ("rep1", rep_v[1]), ("rep2", rep_v[2])]:
    pair[name] = {"lambda": dot(lam, v), "dot_z_lambda": str(dot([F(x) for x in v], zlam)),
                  "z_lambda_component": str(comp(v)), "in_K": all(dot(s, v) == 0 for s in S)}
out["pairings"] = pair
# Theorem B in profile coordinates, adjudication's verbatim signs:
# +s2(1)+s2(25)+s2(39)+2s2(43)+s2(37)-s2(11)-s2(23)-s2(41)
#   +s3(4)-s3(8)+s3(10)+s3(14)-s3(26)+s3(32)+s19(2)
TB = [(2,1,1),(2,25,1),(2,39,1),(2,43,2),(2,37,1),(2,11,-1),(2,23,-1),(2,41,-1),
      (3,4,1),(3,8,-1),(3,10,1),(3,14,1),(3,26,-1),(3,32,1),(19,2,1)]
tb_vec = [0] * N
for l, a, sgn in TB:
    pv = profile(s_word(l, a))
    tb_vec = [t + sgn * p for t, p in zip(tb_vec, pv)]
out["theorem_B_profile_identity_holds"] = tb_vec == [a - b for a, b in zip(beta_v, rho_v)]
out["theorem_B_all_terms_admissible"] = all(admissible(l, a) for l, a, _ in TB)
# beta - rho in Lambda via the Theorem B combination itself (15 nonzero terms):
gen_index = {(l, a): i for i, (l, a, _) in enumerate(gens)}
tb_ok = True
for l, a, sgn in TB:
    if (l, a) not in gen_index: tb_ok = False
rel["beta_minus_rho"] = {"in_Lambda": bool(out["theorem_B_profile_identity_holds"] and tb_ok),
                         "coeff_nonzero_terms_this_representation": 15,
                         "note": "the published Theorem B combination itself, verified by exact multiplication in profile coordinates"}
out["relations"] = rel

# Pham comparison (field arithmetic in Q(zeta_114), power basis mod Phi_114)
# Phi_114(x) = x^36 + x^35 - ... computed as the 114th cyclotomic polynomial via mobius.
def mobius(n):
    f = {}
    d = 2
    while d * d <= n:
        while n % d == 0: f[d] = f.get(d, 0) + 1; n //= d
        d += 1
    if n > 1: f[n] = f.get(n, 0) + 1
    if any(v > 1 for v in f.values()): return 0
    return -1 if len(f) % 2 else 1
def polymul(a, b):
    r = [F(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            r[i + j] += x * y
    return r
def polydivmod(a, b):
    a = list(a)
    while len(a) >= len(b) and any(a):
        k = len(a) - len(b)
        c = a[-1] / b[-1]
        for j in range(len(b)): a[j + k] -= c * b[j]
        while a and a[-1] == 0: a.pop()
    return a
# build Phi_114 = prod_{d|114} (x^d - 1)^{mu(114/d)} via exact rational polys
def poly_mul(a, b): return polymul(a, b)
def poly_pow(a, e):
    r = [F(1)]
    for _ in range(e): r = poly_mul(r, a)
    return r
def poly_div_exact(a, b):
    q = polydivmod(list(a), list(b))
    # polydivmod returns remainder-form; redo proper long division returning quotient
    a = list(a); quo = [F(0)] * max(1, len(a) - len(b) + 1)
    while len(a) >= len(b) and any(a):
        k = len(a) - len(b); c = a[-1] / b[-1]
        quo[k] = c
        for j in range(len(b)): a[j + k] -= c * b[j]
        while a and a[-1] == 0: a.pop()
    assert not any(a)
    return quo
num = [F(1)]; den = [F(1)]
for d in range(1, M + 1):
    if M % d == 0:
        mu = mobius(M // d)
        xd = [F(-1)] + [F(0)] * (d - 1) + [F(1)]
        if mu == 1: num = poly_mul(num, xd)
        elif mu == -1: den = poly_mul(den, xd)
PHI = poly_div_exact(num, den)
assert len(PHI) == 37
def red(p):
    p = list(p)
    while len(p) >= 37:
        k = len(p) - 37; c = p[-1]
        for j in range(37): p[j + k] -= c * PHI[j]
        while p and p[-1] == 0: p.pop()
    return p + [F(0)] * (36 - len(p))
def zeta_pow(e):
    v = [F(0)] * 36; v[0] = F(1)
    for _ in range(e % M): v = red(polymul(v, [F(0), F(1)]))
    return v
gamma = [a - b for a, b in zip(zeta_pow(38), zeta_pow(76))]
pham = {}
pham["gamma_power_basis_nonzero"] = {str(i): str(x) for i, x in enumerate(gamma) if x}
pham["gamma_squared"] = str(red(polymul(gamma, gamma))[0]) if all(x == 0 for x in red(polymul(gamma, gamma))[1:]) else "not scalar"
cO_dot = [F(72) if i == 0 else (F(-144) if i == 19 else F(0)) for i in range(36)]  # Pham lane: 72 - 144 zeta^19
neg72gamma = [F(-72) * g for g in gamma]
pham["cO_dot_zlambda_equals_minus72gamma"] = (cO_dot == neg72gamma)
beta_dot = F(pair["beta"]["dot_z_lambda"])
summand = [F(36) * g * beta_dot for g in gamma]  # 36*gamma*(beta.z_lam)
total = [a + b for a, b in zip(cO_dot, summand)]
pham["cO_plus_36gamma_beta_functional_annihilates_z_lambda"] = all(x == 0 for x in total)
pham["ratio_functionals_mod_span"] = "-36*gamma (Phi_cO = -36 gamma * Phi_beta mod quadruple span)"
pham["z_lambda_component_beta"] = str(comp(beta_v))
pham["z_lambda_component_cO"] = "-81*gamma/5 (Pham lane, verified there)"
out["pham_comparison"] = pham

# ---------- (d) measured underdetermination of the point-level record ----------
prod_fact = 1
for m in MULTS: prod_fact *= factorial(m)
out["underdetermination"] = {
    "published_scalar_data_count": 9 + 9 + 4 + 1,
    "points": 287,
    "within_group_permutation_orbit_size_digits": len(str(prod_fact)),
    "within_group_permutation_orbit_size_log10": None,
    "note": "published aggregates are symmetric functions of the points within each group; "
            "the fibre of the aggregate map contains the full within-group permutation orbit "
            "of any configuration (size = product of m_g! , digit count recorded). Balance and "
            "freeness are properties of the per-factor decomposition at each point, of which "
            "the published record contains no per-point values at all.",
    "syzygy_dimension_for_character_relations": out["syzygy_dimension_200_minus_rank"],
}
import math as _m
out["underdetermination"]["within_group_permutation_orbit_size_log10"] = round(
    sum(_m.log10(factorial(m)) for m in MULTS), 2)

# optional: verify the share's recorded coefficient vectors if reachable
share_paths = ["/mnt/store/.xavi-nfs/xavi-recurrence-vm1-prepare-v1/fermat114-lattice-relation-20261230.json",
               "/srv/xavi-recurrence-vm1-prepare/fermat114-lattice-relation-20261230.json"]
share_info = {"found": False}
for p in share_paths:
    if os.path.exists(p):
        import hashlib
        h = hashlib.sha256(open(p, "rb").read()).hexdigest()
        share_info = {"found": True, "path": p, "sha256": h, "bytes": os.path.getsize(p)}
        break
out["share_lattice_relation_json"] = share_info

print(json.dumps(out, indent=1, sort_keys=True))
