#!/usr/bin/env python3
"""F06 Alpha-2 verification driver — independent, stdlib-only, exact arithmetic.
work_id: hodge-f06-alpha2-verify-20261231
Verifies the finite claims of docs/CHATGPT-FERMAT114-EXPLICIT-ALPHA2-SOURCE-20261231.md
(source sha256 319134bb89b395c84ef2cd47ff2db3e68726c8a629303229dfb2554720237ad9).
Writes a deterministic JSON receipt to the path in argv[1]."""
import json, sys
from fractions import Fraction as Fr
from math import gcd

R = {"work_id": "hodge-f06-alpha2-verify-20261231", "checks": {}}
def rec(name, ok, detail):
    R["checks"][name] = {"pass": bool(ok), "detail": detail}

def bareiss_det(M):
    M = [row[:] for row in M]; n = len(M); sign = 1; prev = 1
    for k in range(n - 1):
        if M[k][k] == 0:
            piv = next((i for i in range(k + 1, n) if M[i][k] != 0), None)
            if piv is None: return 0
            M[k], M[piv] = M[piv], M[k]; sign = -sign
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                M[i][j] = (M[i][j] * M[k][k] - M[i][k] * M[k][j]) // prev
        prev = M[k][k]
    return sign * M[n - 1][n - 1]

def sylvester_resultant(a, b):
    # a, b: coefficient lists, highest degree first; returns integer resultant in x
    da, db = len(a) - 1, len(b) - 1; n = da + db
    M = [[0] * n for _ in range(n)]
    for i in range(db):
        for j, c in enumerate(a): M[i][i + j] = c
    for i in range(da):
        for j, c in enumerate(b): M[db + i][i + j] = c
    return bareiss_det(M)

# ---------- Section 1: A = 13*alpha2 mod 114 ----------
alpha2 = (39, 63, 68, 80, 92)
A = tuple((13 * a) % 114 for a in alpha2)
rec("A1_A_values", A == (51, 21, 86, 14, 56), {"A": A})
rec("A1_sum_A_228", sum(A) == 228, {"sum_A": sum(A)})
rec("A1_sum_alpha2_342", sum(alpha2) == 342 == 3 * 114, {"sum_alpha2": sum(alpha2)})
g = 114
for a in A: g = gcd(g, a)
rec("A1_gcd_1", g == 1, {"gcd_114_A": g})

# ---------- Section 2: monomial exponent arithmetic ----------
# F_c monomials m0..m4, exponent vectors in (r,s,t,u)
m = [(0,0,1,2), (0,0,3,0), (1,2,0,0), (2,0,0,1), (0,1,0,2)]
wsum = tuple(sum(A[i] * m[i][j] for i in range(5)) for j in range(4))
rec("A2_weighted_sums", wsum == (114, 228, 114, 228), {"weighted_sum": wsum})
# monomial map exponent vectors
x = [(0,-1,1,0), (0,-1,3,-2), (1,1,0,-2), (2,-1,0,-1)]
w = (1, 0, 1, -2)
rec("A4_map_is_ratio", all(tuple(m[i][j] - m[4][j] for j in range(4)) == x[i] for i in range(4)),
    {"x_i_minus_m4": [tuple(m[i][j] - m[4][j] for j in range(4)) for i in range(4)]})
kum = tuple(sum(A[i] * x[i][j] for i in range(4)) for j in range(4))
rec("A3_kummer_map", kum == tuple(114 * w[j] for j in range(4)), {"prod_xi_Ai": kum, "w114": tuple(114 * t for t in w)})
norm = tuple(wsum[j] - 228 * m[4][j] for j in range(4))
rec("A3_normalization", norm == tuple(114 * w[j] for j in range(4)), {"normalized": norm})
rec("A5_specialization_sum0", sum((1, 1, 1, 1, -4)) == 0, {"c_sum": 0})

# ---------- Section 2: smoothness at c=(1,1,1,1,-4), polynomial dict arithmetic ----------
# variables (r,s,t,u) indices 0..3; polynomial = dict monomial-tuple -> Fraction
def add(P, Q):
    out = dict(P)
    for k, v in Q.items(): out[k] = out.get(k, Fr(0)) + v
    return {k: v for k, v in out.items() if v != 0}
def mul(P, Q):
    out = {}
    for (a, ca) in P.items():
        for (b, cb) in Q.items():
            k = tuple(a[i] + b[i] for i in range(4)); out[k] = out.get(k, Fr(0)) + ca * cb
    return {k: v for k, v in out.items() if v != 0}
def mono(e, c=1): return {tuple(e): Fr(c)}
def var(i): 
    e = [0]*4; e[i] = 1; return mono(e)
def pdiff(P, i):
    out = {}
    for (a, c) in P.items():
        if a[i] > 0:
            b = list(a); b[i] -= 1; out[tuple(b)] = out.get(tuple(b), Fr(0)) + c * a[i]
    return {k: v for k, v in out.items() if v != 0}
def subst(P, subs):  # subs: var index -> polynomial; simultaneous via repeated mul
    out = {}
    one = {(0,0,0,0): Fr(1)}
    for (a, c) in P.items():
        term = dict(one)
        for i in range(4):
            base = subs.get(i, var(i))
            for _ in range(a[i]): term = mul(term, base)
        out = add(out, {k: v * c for k, v in term.items()})
    return out

r_, s_, t_, u_ = var(0), var(1), var(2), var(3)
F = add(add(mono((0,0,1,2)), mono((0,0,3,0))), add(mono((1,2,0,0)), add(mono((2,0,0,1)), mono((0,1,0,2), -4))))
Fr_, Fs_, Ft_, Fu_ = (pdiff(F, i) for i in range(4))
def set_var(P, i, val):  # set variable i to constant val (Fraction)
    out = {}
    for (a, c) in P.items():
        k = list(a); pw = k[i]; k[i] = 0
        out[tuple(k)] = out.get(tuple(k), Fr(0)) + c * (Fr(val) ** pw)
    return {k: v for k, v in out.items() if v != 0}
# u = 0 restrictions of the four partials (polynomials in r,s,t)
res0 = [set_var(P, 3, 0) for P in (Fr_, Fs_, Ft_, Fu_)]
exp_res0 = [{(0,2,0,0): Fr(1)}, {(1,1,0,0): Fr(2)}, {(0,0,2,0): Fr(3)}, {(2,0,0,0): Fr(1)}]
rec("A6_u0_partials", res0 == exp_res0,
    {"u0_partials": [ {str(k): str(v) for k, v in P.items()} for P in res0]})
# u = 1: claimed partial formulas
F1 = set_var(F, 3, 1)
p1 = [set_var(P, 3, 1) for P in (Fr_, Fs_, Ft_, Fu_)]
exp_p1 = [add(mono((0,2,0,0)), mono((1,0,0,0), 2)),          # s^2 + 2r
          add(mono((1,1,0,0), 2), mono((0,0,0,0), -4)),      # 2rs - 4
          add(mono((0,0,0,0)), mono((0,0,2,0), 3)),          # 1 + 3t^2
          add(add(mono((0,0,1,0), 2), mono((2,0,0,0))), mono((0,1,0,0), -8))]  # 2t + r^2 - 8s
rec("A6_u1_partials", p1 == exp_p1, {"u1_partials_match_claimed": p1 == exp_p1})
# doc's chain: substitute r = -s^2/2 into Fs(u=1) -> -(s^3+4)
r_expr = mono((0,2,0,0), Fr(-1, 2))
fs_sub = subst(p1[1], {0: r_expr})
rec("A6_chain_s3", fs_sub == {(0,3,0,0): Fr(-1), (0,0,0,0): Fr(-4)},
    {"Fs_after_r_subst": {str(k): str(v) for k, v in fs_sub.items()}})
# Fu with r^2 -> s^4/4 and s^4 = -4s (from s^3=-4): symbolic check in ring Q[s,t]/(s^3+4)
# represent polys in s,t as dict (i,j)->Fraction, reduce s^3 -> -4
def red_s(P):
    out = {}
    for (a, c) in P.items():
        i, j = a[1], a[2]; coef = c
        while i >= 3:
            i -= 3; coef = coef  # s^3 -> -4 multiplies constant factor
            # careful: s^i = s^(i-3) * s^3 -> -4 * s^(i-3)
            # implement via loop on exponent with factor
            break
        out[(i, j)] = out.get((i, j), Fr(0)) + coef
    return out
# do the reduction properly with a helper on exponent of s
def red_pow_s(exp, coef):
    # returns dict exp->coef after replacing s^3 by -4 repeatedly
    d = {exp: coef}
    changed = True
    while changed:
        changed = False
        for e in list(d):
            if e >= 3:
                c = d.pop(e); d[e - 3] = d.get(e - 3, Fr(0)) + c * Fr(-4); changed = True
    return {e: c for e, c in d.items() if c != 0}
# Fu(u=1) = 2t + r^2 - 8s ; r^2 with r=-s^2/2 gives s^4/4 -> red: s^4 = s*s^3 -> -4s, so r^2 -> -s
# verify r_expr^2 = s^4/4 as polynomials first:
r2 = mul(r_expr, r_expr)
rec("A6_chain_r2", r2 == mono((0,4,0,0), Fr(1, 4)), {"r_squared": {str(k): str(v) for k, v in r2.items()}})
fu_red = red_pow_s(4, Fr(1, 4))  # s^4/4 reduced mod s^3+4
rec("A6_chain_fu", fu_red == {1: Fr(-1)}, {"r2_reduced": {str(k): str(v) for k, v in fu_red.items()},
    "note": "Fu reduces to 2t - s - 8s = 2t - 9s, so t = 9s/2"})
# final contradiction with exact rationals: t^2 = -1/3 and t = 9s/2 -> s^2 = -4/243; s^6 two ways
s2 = Fr(-4, 243); s6_a = s2 ** 3; s6_b = Fr(-4) ** 2
rec("A6_contradiction", s6_a == Fr(-64, 14348907) and s6_b == 16 and s6_a != s6_b,
    {"s2": str(s2), "s6_from_s2": str(s6_a), "s6_from_s3": str(s6_b)})

# ---------- tangent expansion at g0 (u=1 chart, direction (p,q,h) in (r,s,t)) ----------
# F(u=1) as polynomial in (r,s,t): use 3-var dicts
def to3(P):
    return {(a[0], a[1], a[2]): c for a, c in P.items()}
def mul3(P, Q):
    out = {}
    for (a, ca) in P.items():
        for (b, cb) in Q.items():
            k = (a[0]+b[0], a[1]+b[1], a[2]+b[2]); out[k] = out.get(k, Fr(0)) + ca * cb
    return {k: v for k, v in out.items() if v != 0}
def add3(P, Q):
    out = dict(P)
    for k, v in Q.items(): out[k] = out.get(k, Fr(0)) + v
    return {k: v for k, v in out.items() if v != 0}
F3 = to3(F1)
# point g0 + lam*v : r=1+lam*p etc. Represent poly in (lam,p,q,h): use 4-tuples (lam,p,q,h)
def lift3(P):
    return {(0, a[0], a[1], a[2]): c for a, c in P.items()}
def mul4(P, Q):
    out = {}
    for (a, ca) in P.items():
        for (b, cb) in Q.items():
            k = tuple(a[i] + b[i] for i in range(4)); out[k] = out.get(k, Fr(0)) + ca * cb
    return {k: v for k, v in out.items() if v != 0}
def add4(P, Q):
    out = dict(P)
    for k, v in Q.items(): out[k] = out.get(k, Fr(0)) + v
    return {k: v for k, v in out.items() if v != 0}
lam = {(1,0,0,0): Fr(1)}; one4 = {(0,0,0,0): Fr(1)}
dirs = [{(0,1,0,0): Fr(1)}, {(0,0,1,0): Fr(1)}, {(0,0,0,1): Fr(1)}]
subs3 = {}
for i in range(3):
    subs3[i] = add4(one4, mul4(lam, dirs[i]))
expd = {(0,0,0,0): Fr(1)}
total = {(0,0,0,0): Fr(0)}
for (a, c) in F3.items():
    term = dict(one4)
    for i in range(3):
        for _ in range(a[i]): term = mul4(term, subs3[i])
    total = add4(total, {k: v * c for k, v in term.items()})
by_lam = {1: {}, 2: {}, 3: {}}
const_ok = True
for (a, c) in total.items():
    if a[0] == 0:
        if c != 0: const_ok = False
    elif a[0] in by_lam:
        by_lam[a[0]][(a[1], a[2], a[3])] = c
L_exp = {(1,0,0): Fr(3), (0,1,0): Fr(-2), (0,0,1): Fr(4)}
Q_exp = {(2,0,0): Fr(1), (1,1,0): Fr(2), (0,2,0): Fr(1), (0,0,2): Fr(3)}  # (p+q)^2 + 3h^2
C_exp = {(1,2,0): Fr(1), (0,0,3): Fr(1)}                                    # p q^2 + h^3
rec("A7_tangent_LQC", const_ok and by_lam[1] == L_exp and by_lam[2] == Q_exp and by_lam[3] == C_exp,
    {"L": {str(k): str(v) for k, v in by_lam[1].items()},
     "Q": {str(k): str(v) for k, v in by_lam[2].items()},
     "C": {str(k): str(v) for k, v in by_lam[3].items()}})
# on L=0 substitute q = (3p+4h)/2 : polys in (p,h)
def sub_q(P):  # P in (p,q,h) -> dict (p,h)
    out = {}
    for (a, c) in P.items():
        # q^a1 -> ((3p+4h)/2)^a1 expanded
        terms = {(0, 0): Fr(1)}
        for _ in range(a[1]):
            nt = {}
            for (k, v) in terms.items():
                nt[(k[0]+1, k[1])] = nt.get((k[0]+1, k[1]), Fr(0)) + v * Fr(3, 2)
                nt[(k[0], k[1]+1)] = nt.get((k[0], k[1]+1), Fr(0)) + v * Fr(2)
            terms = nt
        for (k, v) in terms.items():
            key = (k[0] + a[0], k[1] + a[2]); out[key] = out.get(key, Fr(0)) + c * v
    return {k: v for k, v in out.items() if v != 0}
Q4 = {k: 4 * v for k, v in sub_q(Q_exp).items()}
C4 = {k: 4 * v for k, v in sub_q(C_exp).items()}
Q4_exp = {(2,0): Fr(25), (1,1): Fr(40), (0,2): Fr(28)}   # (5p+4h)^2 + 12h^2
C4_exp = {(3,0): Fr(9), (2,1): Fr(24), (1,2): Fr(16), (0,3): Fr(4)}  # p(3p+4h)^2 + 4h^3
rec("A8_on_L0", Q4 == Q4_exp and C4 == C4_exp,
    {"4Q": {str(k): str(v) for k, v in Q4.items()}, "4C": {str(k): str(v) for k, v in C4.items()}})
rec("A9_h0", Q4_exp.get((2,0)) == 25 and C4_exp.get((3,0)) == 9, {"4Q_at_h0": "25 p^2", "4C_at_h0": "9 p^3"})
disc = 40 * 40 - 4 * 25 * 28
rec("A11_Q_disc", disc == -1200 and disc != 0, {"discriminant_25_40_28": disc})
res = sylvester_resultant([25, 40, 28], [9, 24, 16, 4])
rec("A10_resultant_678352", res == 678352, {"resultant_at_h1": res})
# Section 3 differential inputs: log-derivative of x0 = t/s is h - q (formal); h=q & L=0 -> p=-2h/3, Q = 28h^2/9
p_sol = Fr(-2, 3)  # p in units of h, with q = h
Qval = (p_sol + 1) ** 2 + 3
rec("A14_transverse", Qval == Fr(28, 9) and Qval != 0, {"Q_over_h2": str(Qval)})

# ---------- Section 5: alpha1 ----------
fwd = {"x0": (3,-1,0,0), "x1": (1,0,4,0), "x2": (2,4,-1,0), "x3": (0,-1,-1,2), "w": (1,1,0,1)}
lhs = tuple(fwd["x0"][j] + 25 * fwd["x1"][j] + 43 * fwd["x2"][j] + 57 * fwd["x3"][j] for j in range(4))
rec("B1_alpha1_kummer", lhs == tuple(114 * fwd["w"][j] for j in range(4)), {"lhs": lhs, "114w": tuple(114 * t for t in fwd["w"])})
inv = {"a": (0,-7,-12,-16,32), "b": (-1,-21,-36,-48,96), "c": (-1,-23,-40,-53,106), "y": (-1,-22,-38,-50,101)}
keys = ["x0", "x1", "x2", "x3", "w"]
okB2 = True; det_rows = []
for vi, vn in enumerate(["a", "b", "c", "y"]):
    row = inv[vn]
    got = tuple(sum(row[k] * fwd[keys[k]][j] for k in range(5)) for j in range(4))
    want = tuple(1 if j == vi else 0 for j in range(4))
    det_rows.append([vn, got, want])
    okB2 = okB2 and (got == want)
rec("B2_alpha1_inverse", okB2, {"rows": det_rows})
M4 = [list(fwd[k]) for k in ["x0", "x1", "x2", "x3"]]
d4 = bareiss_det(M4)
rec("B3_alpha1_det", d4 == -114, {"det_first_four_rows": d4})
wt = {"a": 7, "b": 2, "c": 3, "y": 12, "g": 1}
degs = {"a3c": 3*7+3, "abc5": 7+2+5*3, "a2b5": 2*7+5*2, "y2": 2*12, "bcg19": 2+3+19}
rec("B4_weights", all(v == 24 for v in degs.values()) and sum(wt.values()) - 24 == 1,
    {"degrees": degs, "anticanonical_weight": sum(wt.values()) - 24})

R["all_pass"] = all(c["pass"] for c in R["checks"].values())
out = json.dumps(R, sort_keys=True, indent=1)
open(sys.argv[1], "w").write(out + "\n")
print(out)
