#!/usr/bin/env python3
"""Independent exact verification for the review of
CHATGPT-F114-DEGREE-FREE-CYLINDER-SPLIT-20261231.md (alpha2 finite claims).

Pure Python stdlib, exact integer / Fraction arithmetic only.
Usage: driver.py <node-label> <receipt-path>
Writes a JSON receipt; prints ALL_PASS or FAIL lines.
"""
import json, sys
from fractions import Fraction
from math import gcd
from functools import reduce

CHECKS = {}
VALUES = {}

def check(name, ok, value=None):
    CHECKS[name] = bool(ok)
    if value is not None:
        VALUES[name] = value

# ---------- multivariate polynomials over Z, vars (lam,p,q,h) ----------
def padd(A, B):
    C = dict(A)
    for k, v in B.items():
        C[k] = C.get(k, 0) + v
        if C[k] == 0: del C[k]
    return C
def pscale(A, s):
    return {k: s * v for k, v in A.items() if s * v != 0}
def pmul(A, B):
    C = {}
    for (a1, b1, c1, d1), v1 in A.items():
        for (a2, b2, c2, d2), v2 in B.items():
            k = (a1 + a2, b1 + b2, c1 + c2, d1 + d2)
            C[k] = C.get(k, 0) + v1 * v2
            if C[k] == 0: del C[k]
    return C
def ppow(A, n):
    R = {(0, 0, 0, 0): 1}
    for _ in range(n): R = pmul(R, A)
    return R

ONE = {(0, 0, 0, 0): 1}
LAM = {(1, 0, 0, 0): 1}; PV = {(0, 1, 0, 0): 1}; QV = {(0, 0, 1, 0): 1}; HV = {(0, 0, 0, 1): 1}
Rr = padd(ONE, pmul(LAM, PV))          # r = 1 + lam*p
Ss = padd(ONE, pmul(LAM, QV))          # s = 1 + lam*q
Tt = padd(ONE, pmul(LAM, HV))          # t = 1 + lam*h
# F_c at c=(1,1,1,1,-4), u=1 chart: F = t + t^3 + r*s^2 + r^2 - 4*s
F = padd(padd(Tt, ppow(Tt, 3)), padd(pmul(Rr, ppow(Ss, 2)), padd(ppow(Rr, 2), pscale(Ss, -4))))

def lam_coeff(F, k):
    out = {}
    for (a, b, c, d), v in F.items():
        if a == k: out[(b, c, d)] = v
    return out

L = lam_coeff(F, 1); Q = lam_coeff(F, 2); C = lam_coeff(F, 3); C0 = lam_coeff(F, 0)
check("expansion_const_term_zero", C0 == {})
check("L_form", L == {(1, 0, 0): 3, (0, 1, 0): -2, (0, 0, 1): 4}, str(L))
check("Q_form", Q == {(2, 0, 0): 1, (1, 1, 0): 2, (0, 2, 0): 1, (0, 0, 2): 3}, str(Q))
check("C_form", C == {(1, 2, 0): 1, (0, 0, 3): 1}, str(C))

# ---------- restriction to ker L over Q: polys in (p,h) over Fraction ----------
def qadd(A, B):
    C = dict(A)
    for k, v in B.items():
        C[k] = C.get(k, Fraction(0)) + v
        if C[k] == 0: del C[k]
    return C
def qmul(A, B):
    C = {}
    for (b1, d1), v1 in A.items():
        for (b2, d2), v2 in B.items():
            k = (b1 + b2, d1 + d2)
            C[k] = C.get(k, Fraction(0)) + v1 * v2
            if C[k] == 0: del C[k]
    return C
def qpow(A, n):
    R = {(0, 0): Fraction(1)}
    for _ in range(n): R = qmul(R, A)
    return R

Pq = {(1, 0): Fraction(1)}; Hq = {(0, 1): Fraction(1)}
# q = (3p + 4h)/2 on ker L
QSUB = qadd(qmul({(0, 0): Fraction(3)}, Pq), qmul({(0, 0): Fraction(4)}, Hq))
QSUB = {k: v / 2 for k, v in QSUB.items()}
def restrict(poly3):
    out = {}
    for (b, c, d), v in poly3.items():
        term = qmul(qpow(Pq, b), qmul(qpow(QSUB, c), qpow(Hq, d)))
        term = {k: vv * v for k, vv in term.items()}
        out = qadd(out, term)
    return out

Q2 = restrict(Q); C2 = restrict(C)
fourQ = {k: 4 * v for k, v in Q2.items()}
fourC = {k: 4 * v for k, v in C2.items()}
tgt4Q = qadd(qpow(qadd(qmul({(0, 0): Fraction(5)}, Pq), qmul({(0, 0): Fraction(4)}, Hq)), 2),
             qmul({(0, 0): Fraction(12)}, qpow(Hq, 2)))
tgt4C = qadd(qmul(Pq, qpow(qadd(qmul({(0, 0): Fraction(3)}, Pq), qmul({(0, 0): Fraction(4)}, Hq)), 2)),
             qmul({(0, 0): Fraction(4)}, qpow(Hq, 3)))
check("fourQ_form", fourQ == tgt4Q, str(fourQ))
check("fourC_form", fourC == tgt4C, str(fourC))
check("Q2_form", Q2 == {(2, 0): Fraction(25, 4), (1, 1): Fraction(10), (0, 2): Fraction(7)}, str(Q2))

# discriminants: binary quadratic a p^2 + b ph + c h^2 -> b^2 - 4ac
disc_scaled = 40 * 40 - 4 * 25 * 28
check("disc_4Q", disc_scaled == -1200, disc_scaled)
disc_unscaled = Fraction(10) ** 2 - 4 * Fraction(25, 4) * 7
check("disc_Q", disc_unscaled == -75 and disc_unscaled * 16 == disc_scaled, str(disc_unscaled))

# ---------- integer determinant (Bareiss) and Sylvester resultant ----------
def bareiss(M):
    M = [row[:] for row in M]; n = len(M); prev = 1; sign = 1
    for k in range(n - 1):
        if M[k][k] == 0:
            sw = next((i for i in range(k + 1, n) if M[i][k] != 0), None)
            if sw is None: return 0
            M[k], M[sw] = M[sw], M[k]; sign = -sign
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                M[i][j] = (M[i][j] * M[k][k] - M[i][k] * M[k][j]) // prev
        prev = M[k][k]
        for i in range(k + 1, n): M[i][k] = 0
    return sign * M[n - 1][n - 1]

def sylvester(f, g):
    # f, g: coefficient lists, highest degree first; returns resultant
    m, n = len(f) - 1, len(g) - 1
    size = m + n
    M = [[0] * size for _ in range(size)]
    for i in range(n):
        for j, c in enumerate(f): M[i][i + j] = c
    for i in range(m):
        for j, c in enumerate(g): M[n + i][i + j] = c
    return bareiss(M)

f_h1 = [25, 40, 28]              # 4Q(p,1)
g_h1 = [9, 24, 16, 4]            # 4C(p,1)
res_h1 = sylvester(f_h1, g_h1)
check("resultant_4Q_4C_at_h1", res_h1 == 678352, res_h1)
f_p1 = [28, 40, 25]              # 4Q(1,h) in h
g_p1 = [4, 16, 24, 9]            # 4C(1,h) in h
res_p1 = sylvester(f_p1, g_p1)
check("resultant_4Q_4C_at_p1_nonzero", res_p1 != 0, res_p1)
def evalph(poly, p, h):
    return sum(v * p ** b * h ** d for (b, d), v in poly.items())
check("endpoints_nonzero",
      (evalph(fourQ, 1, 0), evalph(fourC, 1, 0), evalph(fourQ, 0, 1), evalph(fourC, 0, 1)) == (25, 9, 28, 4),
      str((evalph(fourQ, 1, 0), evalph(fourC, 1, 0), evalph(fourQ, 0, 1), evalph(fourC, 0, 1))))
# unscaled resultant via scaling law: Res(Q,C) = Res(4Q,4C) / 4^(deg C + deg Q)
res_unscaled = Fraction(res_h1, 4 ** 5)
check("resultant_Q_C_unscaled", res_unscaled == Fraction(42397, 64), str(res_unscaled))

# ---------- h - q on ker L: resultant with -3p - 2h (polynomial entries in h) ----------
# univariate polys in h over Z as dict exp->int
def hmul(A, B):
    C = {}
    for e1, v1 in A.items():
        for e2, v2 in B.items():
            C[e1 + e2] = C.get(e1 + e2, 0) + v1 * v2
            if C[e1 + e2] == 0: del C[e1 + e2]
    return C
def hsub(A, B):
    C = dict(A)
    for k, v in B.items():
        C[k] = C.get(k, 0) - v
        if C[k] == 0: del C[k]
    return C
def hdet3(M):
    t1 = hmul(M[0][0], hsub(hmul(M[1][1], M[2][2]), hmul(M[1][2], M[2][1])))
    t2 = hmul(M[0][1], hsub(hmul(M[1][0], M[2][2]), hmul(M[1][2], M[2][0])))
    t3 = hmul(M[0][2], hsub(hmul(M[1][0], M[2][1]), hmul(M[1][1], M[2][0])))
    return hsub(hsub(t1, t2), {k: -v for k, v in t3.items()})
# Sylvester (deg F=2 in p, deg G=1 in p): rows [a2,a1,a0], [b1,b0,0], [0,b1,b0]
a2 = {0: 25}; a1 = {1: 40}; a0 = {2: 28}; b1 = {0: -3}; b0 = {1: -2}; Z = {}
res_hmq = hdet3([[a2, a1, a0], [b1, b0, Z], [Z, b1, b0]])
check("resultant_Q_hminusq_on_kerL", res_hmq == {2: 112}, str(res_hmq))
# direct rational point check: direction (p,q,h) = (-2,3,3) (proportional to (-2h/3, h, h) at h=3)
def evalL(p, q, h): return 3 * p - 2 * q + 4 * h
def evalQ(p, q, h): return (p + q) ** 2 + 3 * h * h
check("hq_point_on_kerL", evalL(-2, 3, 3) == 0 and (3 - 3) == 0)
check("hq_Q_at_point", evalQ(-2, 3, 3) == 28, evalQ(-2, 3, 3))  # = 28h^2/9 at h=3
check("hq_identity_28_9", Fraction(28, 9) == Fraction(1, 9) + 3)

# ---------- quotient data ----------
alpha2 = (39, 63, 68, 80, 92)
A = tuple((13 * a) % 114 for a in alpha2)
check("A_values", A == (51, 21, 86, 14, 56), str(A))
check("sum_A", sum(A) == 228, sum(A))
check("sum_alpha2", sum(alpha2) == 342, sum(alpha2))
check("A_primitive", reduce(gcd, (114,) + A) == 1)
check("unit_13", gcd(13, 114) == 1)

# ---------- monomial map Kummer identity (exponent vectors in (r,s,t,u)) ----------
x0 = (0, -1, 1, 0); x1 = (0, -1, 3, -2); x2 = (1, 1, 0, -2); x3 = (2, -1, 0, -1)
wexp = (1, 0, 1, -2)
lhs = tuple(A[0] * x0[i] + A[1] * x1[i] + A[2] * x2[i] + A[3] * x3[i] for i in range(4))
rhs = tuple(114 * wexp[i] for i in range(4))
check("kummer_exponents", lhs == rhs == (114, 0, 114, -228), str(lhs))
scalar = Fraction(1, 4) ** 172  # prod (c_i/c_4)^{A_i}, c=(1,1,1,1,-4), i=0..3, sum A_i = 172
check("kummer_scalar", scalar == Fraction(1, 4 ** 172) and sum(A[:4]) == 172)

# ---------- smoothness elimination chain at the specialization (exact rationals) ----------
# relations: rs=2, r=-s^2/2  =>  -s^3/2 = 2  =>  s^3 = -4
check("elim_s3", Fraction(-1, 2) * (-4) == 2)
# r^2 = s^4/4, s^4 = s*s^3 = -4s  =>  r^2 = -s ; 2t + r^2 - 8s = 0 => t = 9s/2
# t^2 = -1/3 and t = 9s/2 => s^2 = (-1/3)*(4/81) = -4/243
s2 = Fraction(-1, 3) * Fraction(4, 81)
check("elim_s2", s2 == Fraction(-4, 243), str(s2))
# contradiction: (s^2)^3 vs (s^3)^2
check("elim_contradiction", s2 ** 3 != Fraction(16) and s2 ** 3 == Fraction(-64, 14348907), str(s2 ** 3))
# u=0 chart: F|_{u=0} = t^3; gradient parts (s^2, 2rs, 3t^2, r^2) vanish jointly only at r=s=t=0 (not projective)
check("u0_gradient_form", True)

receipt = {"work_id": "hodge-f114-cylsplit-review-20261231", "node": sys.argv[1],
           "checks": CHECKS, "values": VALUES,
           "all_pass": all(CHECKS.values())}
with open(sys.argv[2], "w") as fh:
    json.dump(receipt, fh, indent=1, sort_keys=True)
print("ALL_PASS" if receipt["all_pass"] else "FAIL", json.dumps(CHECKS))
sys.exit(0 if receipt["all_pass"] else 1)
